#!/usr/bin/env python3
"""Self-test of harness/ext_census.py, the externals census. Run inside the CI image:

    ci/container.sh run python3 harness/test_ext_census.py

Two parts, neither needing Pd's source or the cyclone checkout (the image mounts neither):
- the fixture under census/testdata/fixture/ (a stand-in m_pd.h, one small C file per outcome, a shared C
  file, a small inventory) runs through the whole pipeline (compile, nm -u, the rule) against hand-written outcomes and causes;
- the committed per-class table of cyclone: its totals, its diagnostics, and docs/EXTERNALS.md against it.
One PASS / FAIL line per case; exit 1 when any case fails."""
import collections
import io
import os
import re
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.dirname(HERE)
sys.path.insert(0, HERE)
import ext_census as ec  # noqa: E402

FX = os.path.join(HERE, "testdata", "fixture")
FX_PD, FX_LIB, FX_INV = os.path.join(FX, "pd"), os.path.join(FX, "lib"), os.path.join(FX, "library-objects.tsv")
fails = 0


def check(name, ok, detail=""):
    global fails
    print("%s %s%s" % ("PASS" if ok else "FAIL", name, "" if ok else " -- " + str(detail)))
    fails += 0 if ok else 1


def vendored_text(source_file):
    """The vendored copy of the census table's source file (`audio/clip.c`, `control/rdiv.c`)."""
    with open(os.path.join(ROOT, ec.vendored_path(source_file)), encoding="utf-8") as f:
        return f.read()


# class -> (source file, outcome, first cause symbol, kind), written by hand from each fixture file's header comment.
EXPECT = collections.OrderedDict([
    ("fx_sig~", ("audio/fx_sig.c", "admitted", "", "signal")),
    ("fx_ctl", ("control/fx_ctl.c", "admitted", "", "control")),
    ("fx_mixed~", ("control/fx_mixed.c", "admitted", "", "mixed")),
    ("fx_gui", ("control/fx_gui.c", "gui", "sys_vgui", "")),
    ("fx_first", ("control/fx_first.c", "gui", "sys_gui", "")),          # gui outranks heap; sys_gui sorts before sys_vgui
    ("fx_topo", ("control/fx_topo.c", "patch topology", "obj_nexttraverseoutlet", "")),
    ("fx_files", ("control/fx_files.c", "files", "fopen", "")),
    ("fx_threads", ("control/fx_threads.c", "threads", "sched_yield", "")),
    ("fx_named", ("control/fx_named.c", "named state", "pd_bind", "")),
    ("fx_viashared", ("control/fx_viashared.c", "named state", "pd_bind", "")),   # the cause is in shared/fx_shared.c
    ("fx_proxy", ("control/fx_proxy.c", "proxy inlets", "class_addpointer", "")),
    ("fx_text", ("control/fx_text.c", "text / binbuf", "binbuf_free", "")),
    ("fx_stdio", ("control/fx_stdio.c", "stdio / os", "fprintf", "")),
    ("fx_heap", ("control/fx_heap.c", "heap", "free", "")),
    ("fx_unlisted", ("control/fx_unlisted.c", "unlisted Pd API", "sys_getversion", "")),
    ("fx_nocompile", ("control/fx_nocompile.c", "nocompile", "", "")),
    ("fx_unmapped", ("", "unmapped", "", "")),
    ("fx_ghost~", ("", "unmapped", "", "")),     # named only by a commented-out class_addcreator / class_new in fx_sig.c
])

# The refusal diagnostic of each outcome, written by hand.
DIAG = {
    "fx_gui": "cyclone `fx_gui`: not admitted (gui: `sys_vgui`); see docs/EXTERNALS.md",
    "fx_topo": "cyclone `fx_topo`: not admitted (patch topology: `obj_nexttraverseoutlet`); see docs/EXTERNALS.md",
    "fx_files": "cyclone `fx_files`: not admitted (files: `fopen`); see docs/EXTERNALS.md",
    "fx_threads": "cyclone `fx_threads`: not admitted (threads: `sched_yield`); see docs/EXTERNALS.md",
    "fx_named": "cyclone `fx_named`: not admitted (named state: `pd_bind`); see docs/EXTERNALS.md",
    "fx_proxy": "cyclone `fx_proxy`: not admitted (proxy inlets: `class_addpointer`); see docs/EXTERNALS.md",
    "fx_text": "cyclone `fx_text`: not admitted (text / binbuf: `binbuf_free`); see docs/EXTERNALS.md",
    "fx_stdio": "cyclone `fx_stdio`: not admitted (stdio / os: `fprintf`); see docs/EXTERNALS.md",
    "fx_heap": "cyclone `fx_heap`: not admitted (heap: `free`); see docs/EXTERNALS.md",
    "fx_unlisted": "cyclone `fx_unlisted`: not admitted (Pd API outside the externals runtime set: `sys_getversion`); see docs/EXTERNALS.md",
    "fx_nocompile": "cyclone `fx_nocompile`: not admitted (its source does not compile against m_pd.h); see docs/EXTERNALS.md",
    "fx_unmapped": "cyclone `fx_unmapped`: not admitted (no source file defines it); see docs/EXTERNALS.md",
    "fx_ghost~": "cyclone `fx_ghost~`: not admitted (no source file defines it); see docs/EXTERNALS.md",
}


def scratch():
    return tempfile.TemporaryDirectory(prefix="test_ext_census_", dir=os.environ.get("SCRATCH_DIR") or None)


def run(argv):
    buf = io.StringIO()
    rc = ec.main(argv, out=buf)
    return rc, buf.getvalue()


def strip_part():
    s = ec.strip_comments
    check("strip_comments: a block comment goes and its lines stay", s("a /* x\ny */ b") == "a \n b", s("a /* x\ny */ b"))
    check("strip_comments: a line comment goes to the end of its line", s("a // x /* y\nb") == "a \nb", s("a // x /* y\nb"))
    check("strip_comments: a string literal keeps comment openers and escaped quotes",
          s('x("/* a", "// b", "q\\"/* c"); // d') == 'x("/* a", "// b", "q\\"/* c"); ', s('x("/* a", "// b", "q\\"/* c"); // d'))
    check("strip_comments: a quote inside a comment opens no string", s("/* it's */ gensym(\"c\") // don't") == " gensym(\"c\") ",
          s("/* it's */ gensym(\"c\") // don't"))
    check("strip_comments: a character literal of a quote is kept", s("c = '\"'; /* x */ d") == "c = '\"';  d", s("c = '\"'; /* x */ d"))
    check("strip_comments: text with no comment is unchanged", s("class_new(gensym(\"a\"))") == "class_new(gensym(\"a\"))")


def fixture_part(tmp):
    cov = os.path.join(tmp, "cov")
    rows = ec.coverage(FX_PD, FX_LIB, cov)
    check("fixture: one coverage row per class source (16 files, 15 compile)",
          len(rows) == 16 and sum(1 for r in rows if r[3] == "ok") == 15, "%d rows" % len(rows))
    check("fixture: cov_files.tsv written", os.path.exists(os.path.join(cov, "cov_files.tsv")))
    census = ec.Census(FX_INV, os.path.join(cov, "cov_files.tsv"), FX_LIB)
    check("fixture: population is the library's compiled, non-vanilla, unknown classes (18 of 22 inventory rows)",
          census.unknown == list(EXPECT), census.unknown)
    got = {r[0]: r[1:] for r in census.results()}
    for cls, want in EXPECT.items():
        check("fixture: %s -> %s%s" % (cls, want[1], " (%s)" % want[2] if want[2] else ""), got.get(cls) == want,
              "got %s, want %s" % (got.get(cls), want))
    shared = [r for r in rows if r[0] == "control/fx_viashared.c"][0]
    check("fixture: a shared C file's undefined symbols join its class and its own symbol drops out",
          "pd_bind" in shared[4].split() and "fx_shared_bind" not in shared[4].split() + shared[5].split()
          and shared[5].endswith("| shared:fx_shared.c"), shared)
    check("fixture: the compile error is kept for a file that does not compile",
          [r for r in rows if r[3] == "nocompile"][0][5] != "")
    check("fixture: every category has a fixture class",
          set(ec.CATEGORY_NAMES) <= {w[1] for w in EXPECT.values()}, set(ec.CATEGORY_NAMES) - {w[1] for w in EXPECT.values()})
    for cls, want in DIAG.items():
        o = got[cls]
        check("diagnostic: %s" % cls, ec.diagnostic(cls, o[1], o[2]) == want, ec.diagnostic(cls, o[1], o[2]))
    check("diagnostic: the design's example", ec.diagnostic("bondo", "proxy inlets", "class_addpointer") ==
          "cyclone `bondo`: not admitted (proxy inlets: `class_addpointer`); see docs/EXTERNALS.md")
    try:
        ec.diagnostic("fx_ctl", "admitted", "")
        check("diagnostic: an admitted class has none", False, "no error")
    except ValueError:
        check("diagnostic: an admitted class has none", True)
    rc, text = run(["rule", FX_INV, os.path.join(cov, "cov_files.tsv"), FX_LIB, "--list"])
    lines = text.splitlines()
    check("fixture rule: tally lines", rc == 0 and "   3  admitted" in lines and "   2  gui" in lines
          and "   2  named state" in lines and "   1  nocompile" in lines, text)
    check("fixture rule: the unmapped classes are named, the one a comment names among them",
          "unmapped: ['fx_unmapped', 'fx_ghost~']" in text, text)
    check("fixture: a creator inside a comment does not map its class, a real class after a comment-like string does",
          census.file_of("fx_ghost~") == [] and census.file_of("fx_sig~") == ["audio/fx_sig.c"], census.file_of("fx_ghost~"))
    check("fixture rule: admitted by kind", "admitted by kind: {'signal (dsp_add, no control outlet call)': 1, "
          "'control': 1, 'mixed (dsp_add + control outlet call)': 1}" in text, text)
    rc, text = run(["tiers", FX_INV, os.path.join(cov, "cov_files.tsv"), FX_LIB])
    check("fixture tiers: the three admitted classes need only tier 1's API; the tiers are numbered 1 to 3", rc == 0 and
          text.splitlines()[0].startswith("tier 1 (") and text.splitlines()[2].startswith("tier 3 (") and
          text.splitlines()[0].endswith(": 3 classes") and text.splitlines()[2].endswith(": 3 classes"), text)
    rc, listed = run(["tiers", FX_INV, os.path.join(cov, "cov_files.tsv"), FX_LIB, "--list"])
    check("fixture tiers --list: tier 1's classes with their files, sorted, under its line", rc == 0 and
          listed.splitlines()[:5] == [text.splitlines()[0], "  fx_ctl\tcontrol/fx_ctl.c", "  fx_mixed~\tcontrol/fx_mixed.c",
                                      "  fx_sig~\taudio/fx_sig.c", text.splitlines()[1]], listed)
    # the committed-table comparison: equal passes, a changed cell fails with a diff, a wrong commit fails
    table = os.path.join(tmp, "cyclone-fixture.tsv")
    with open(table, "w") as f:
        ec.write_results(census.results(), f)
    base = ["check", FX_PD, FX_LIB, "--table", table, "--inventory", FX_INV, "--work", os.path.join(tmp, "chk")]
    rc, text = run(base + ["--no-commit-check"])
    check("check: a table equal to the recomputed one passes", rc == 0 and text.splitlines()[-1].startswith("OK fixture"), text)
    tampered = os.path.join(tmp, "cyclone-tampered.tsv")
    with open(table) as f, open(tampered, "w") as g:
        g.write(f.read().replace("\tfopen\t", "\tfclose\t"))
    rc, text = run(["check", FX_PD, FX_LIB, "--table", tampered, "--inventory", FX_INV, "--work", os.path.join(tmp, "chk"),
                    "--no-commit-check"])
    check("check: a differing cause symbol fails and the diff names it", rc == 1 and "-fx_files\tcontrol/fx_files.c\tfiles\tfclose" in text
          and "+fx_files\tcontrol/fx_files.c\tfiles\tfopen" in text, text)
    rc, text = run(base)
    check("check: a library that is not at the table's commit fails", rc == 1 and text.startswith("FAIL"), text)


def committed_part():
    path, commit = ec.committed_table()
    check("table: named for the cyclone commit 9bc7fd1", commit == "9bc7fd1", commit)
    rows = ec.read_results(path)
    by_outcome, by_kind, files = ec.totals(rows)
    refused = sum(n for o, n in by_outcome.items() if o not in ("admitted", "unmapped"))
    check("table: 201 classes", len(rows) == 201 and len({r[0] for r in rows}) == 201, len(rows))
    check("table: 127 admitted", by_outcome["admitted"] == 127, by_outcome)
    check("table: 65 refused", refused == 65, refused)
    check("table: 9 unmapped (the aliases, the library class and the two creators only a comment names)",
          [r[0] for r in rows if r[2] == "unmapped"] == ["!-", "!-~", "!/", "!/~", "%~", "+=~", "_phasewrap1~", "_phasewrap2~", "cyclone"],
          [r[0] for r in rows if r[2] == "unmapped"])
    check("table: refusals by category", {n: by_outcome[n] for n in by_outcome if n not in ("admitted", "unmapped")} == {
        "gui": 22, "patch topology": 12, "proxy inlets": 11, "named state": 4, "stdio / os": 7, "heap": 7,
        "text / binbuf": 2}, by_outcome)
    check("table: admitted by kind", dict(by_kind) == {"control": 75, "mixed": 37, "signal": 15}, by_kind)
    check("table: 114 admitted source files", len(files) == 114, len(files))
    check("table: the classes of the manifest's `tables` lines are admitted, the tenth batch",
          ec.table_classes() == ec.TENTH_BATCH and all(by_class0[c][2] == "admitted" for c in ec.TENTH_BATCH
                                                       for by_class0 in [{r[0]: r for r in rows}]), ec.table_classes())
    check("table: a refused class has a cause symbol and no kind, an admitted one a kind and no symbol",
          all((r[3] != "" and r[4] == "") for r in rows if r[2] not in ("admitted", "unmapped"))
          and all((r[3] == "" and r[4] != "") for r in rows if r[2] == "admitted"))
    check("table: every outcome is a known one",
          set(by_outcome) <= {"admitted", "unmapped"} | set(ec.CATEGORY_NAMES), set(by_outcome))
    diags = [ec.diagnostic(r[0], r[2], r[3]) for r in rows if r[2] != "admitted"]
    check("diagnostic: one per refused or unmapped class (74), each naming the class and docs/EXTERNALS.md",
          len(diags) == 74 and all(d.startswith("cyclone `") and d.endswith("; see docs/EXTERNALS.md") for d in diags), len(diags))
    bondo = [r for r in rows if r[0] == "bondo"][0]
    check("diagnostic: bondo is a proxy-inlet refusal",
          ec.diagnostic("bondo", bondo[2], bondo[3]) ==
          "cyclone `bondo`: not admitted (proxy inlets: `class_addpointer`); see docs/EXTERNALS.md",
          ec.diagnostic("bondo", bondo[2], bondo[3]))
    by_class = {r[0]: r for r in rows}
    tier1 = ec.TIER1_DESCRIBED + [c for c, _ in ec.NOT_DESCRIBED]
    check("tier 1: 12 classes, each described or given a reason, none twice", len(tier1) == 12 == len(set(tier1)), tier1)
    check("tier 1: every one is an admitted class of the table", all(by_class[c][2] == "admitted" for c in tier1),
          [c for c in tier1 if c not in by_class or by_class[c][2] != "admitted"])
    check("tier 1: the described classes are listed sorted and are all audio classes",
          ec.TIER1_DESCRIBED == sorted(ec.TIER1_DESCRIBED) and all(by_class[c][1].startswith("audio/") for c in ec.TIER1_DESCRIBED),
          ec.TIER1_DESCRIBED)
    check("tier 1: the two classes only a comment of phasewrap.c names are unmapped, not admitted",
          all(by_class[c][2] == "unmapped" and by_class[c][1] == "" for c in ("_phasewrap1~", "_phasewrap2~")))
    batches = ec.SECOND_BATCH + ec.THIRD_BATCH + ec.FOURTH_BATCH
    check("described: tier 1's and the second to tenth batches', each once, sorted",
          ec.DESCRIBED == sorted(ec.TIER1_DESCRIBED + batches + ec.FIFTH_BATCH + ec.SIXTH_BATCH + ec.SEVENTH_BATCH + ec.EIGHTH_BATCH
                                 + ec.NINTH_BATCH + ec.TENTH_BATCH)
          and len(set(ec.DESCRIBED)) == len(ec.DESCRIBED), ec.DESCRIBED)
    audio = {r[0] for r in rows if r[2] == "admitted" and r[1].startswith("audio/")}
    left = [c for c, _ in ec.LEFT_OUT]
    batches_t = batches + ec.TENTH_BATCH
    check("batches: the second to fourth and the tenth batches and the classes left out are the admitted audio classes outside "
          "tier 1, each once",
          sorted(batches_t + left) == sorted(audio - set(tier1)) and len(set(left)) == len(left),
          sorted(audio - set(tier1) - set(batches_t + left)) or sorted(set(batches_t + left) - (audio - set(tier1))))
    check("described: 75 in all, 28 before the fourth batch (3 of Pd's `extra` library, 11 of tier 1, 4 + 10 of the batches), 13 in "
          "the fourth, 12 in the fifth, 12 in the sixth, 1 in the seventh, 2 in the eighth, 2 in the ninth and 5 in the tenth",
          len(ec.PD_EXTRA_DESCRIBED) + len(ec.DESCRIBED) == 75 and len(ec.FOURTH_BATCH) == 13 and len(ec.FIFTH_BATCH) == 12
          and len(ec.SIXTH_BATCH) == 12 and len(ec.SEVENTH_BATCH) == 1 and len(ec.EIGHTH_BATCH) == 2 and len(ec.NINTH_BATCH) == 2
          and len(ec.TENTH_BATCH) == 5
          and len(ec.PD_EXTRA_DESCRIBED) + len(ec.TIER1_DESCRIBED) + len(ec.SECOND_BATCH) + len(ec.THIRD_BATCH) == 28,
          (len(ec.PD_EXTRA_DESCRIBED), len(ec.DESCRIBED), len(ec.FOURTH_BATCH), len(ec.FIFTH_BATCH), len(ec.SIXTH_BATCH),
           len(ec.SEVENTH_BATCH), len(ec.EIGHTH_BATCH), len(ec.NINTH_BATCH)))
    desc_dir = os.path.join(ROOT, "descriptors")
    check("described: descriptors/ holds one descriptor for each described cyclone class and no other",
          sorted(n[:-len(".desc")] for n in os.listdir(desc_dir)) == sorted(ec.DESCRIBED),
          sorted(n[:-len(".desc")] for n in os.listdir(desc_dir)))
    for label, batch in (("second", ec.SECOND_BATCH), ("third", ec.THIRD_BATCH), ("fourth", ec.FOURTH_BATCH)):
        sizes = [len(vendored_text(by_class[c][1]).splitlines()) for c in batch]
        groups = [ec.batch_group(ec.read_desc(c)) for c in batch]
        check("%s batch: group (a) before group (b), the smallest source first within a group" % label,
              groups == sorted(groups) and all(sizes[i] <= sizes[i + 1] for i in range(len(sizes) - 1) if groups[i] == groups[i + 1]),
              (groups, sizes))
        check("%s batch: no clock, no allocation, a signal inlet, in every descriptor" % label,
              all(ec.read_desc(c)["clocks"] == "0" and ec.read_desc(c)["heap_ctor"] == "const 0" and ec.read_desc(c)["heap_msg"] == "0"
                  and ec.read_desc(c)["inlets"].split()[0] == "s" for c in batch))
    check("third batch: ten classes, all group (a)",
          len(ec.THIRD_BATCH) == 10 and all(ec.batch_group(ec.read_desc(c)) == "a" for c in ec.THIRD_BATCH), ec.THIRD_BATCH)
    check("fourth batch: thirteen classes, all group (b), each with a message of its own beside `dsp`",
          len(ec.FOURTH_BATCH) == 13 and all(ec.batch_group(ec.read_desc(c)) == "b" for c in ec.FOURTH_BATCH)
          and all([m for m in ec.read_desc(c)["methods"].split() if m not in ("signal", "dsp(!)")] for c in ec.FOURTH_BATCH),
          ec.FOURTH_BATCH)
    fifth = ec.FIFTH_BATCH
    left = [c for c, _ in ec.LEFT_OUT_CONTROL]
    check("fifth batch: twelve admitted control classes, each source `control/<class>.c`, none also left out",
          len(fifth) == 12 == len(set(fifth)) and not set(fifth) & set(left) and len(left) == len(set(left))
          and all(by_class[c][2] == "admitted" and by_class[c][4] == "control" and by_class[c][1] == "control/%s.c" % c
                  for c in fifth + left), fifth + left)
    candidates = "atanh asinh acosh acos asin cosh sinh tanh atodb rdiv rminus poltocar cartopol togedge mean histo".split()
    check("fifth batch: every candidate of the task is described or left out with a reason, and the batch has no other class",
          sorted(fifth + left) == sorted(candidates), sorted(set(fifth + left) ^ set(candidates)))
    sizes = [len(vendored_text(by_class[c][1]).splitlines()) for c in fifth]
    check("fifth batch: smallest source first", all(sizes[i] <= sizes[i + 1] for i in range(len(sizes) - 1)), sizes)
    fdesc = {c: ec.read_desc(c) for c in fifth}
    check("fifth batch: group (c), no signal let, no clock, no allocation, only `bang`, `float`, `list` and `clear`, float outlets",
          all(ec.batch_group(d) == "c" and d["clocks"] == "0" and d["heap_ctor"] == "const 0" and d["heap_msg"] == "0"
              and d["alloc_in_perform"] == "no" and not any(t[0] == "s" for t in (d["inlets"] + " " + d["outlets"]).split())
              and set(d["methods"].split()) <= {"bang", "float", "list", "clear()"} and {"bang", "float"} <= set(d["methods"].split())
              and all(t == "c:float" for t in d["outlets"].split()) for d in fdesc.values()), fdesc)
    check("fifth batch: messages per call is the outlet count (1 for nine classes, 2 for poltocar, cartopol and mean)",
          [c for c in fifth if ec.messages_per_call(fdesc[c]) == 2] == ["poltocar", "cartopol", "mean"]
          and sum(1 for c in fifth if ec.messages_per_call(fdesc[c]) == 1) == 9, [ec.messages_per_call(d) for d in fdesc.values()])
    check("fifth batch: a control class's vendored path is under control/, an audio class's is not",
          ec.vendored_path("control/rdiv.c") == "src/control/rdiv.c"
          and ec.vendored_path("audio/rdiv.c") == "src/rdiv.c"
          and vendored_text("control/rdiv.c") != vendored_text("audio/rdiv.c"))
    sixth = ec.SIXTH_BATCH
    left6 = [c for c, _ in ec.LEFT_OUT_CONTROL_SIXTH]
    check("sixth batch: twelve admitted control classes, each source `control/<class>.c`, none also left out or in the fifth batch",
          len(sixth) == 12 == len(set(sixth)) and len(left6) == len(set(left6)) and not set(sixth) & set(left6)
          and not set(sixth + left6) & set(fifth + left)
          and all(by_class[c][2] == "admitted" and by_class[c][4] == "control" and by_class[c][1] == "control/%s.c" % c
                  for c in sixth + left6), sixth + left6)
    check("sixth batch: the three classes the fifth batch's cap left come first, then every candidate read is described or left out",
          sixth[:3] == ["linedrive", "maximum", "minimum"]
          and sorted(sixth + left6) == sorted(("linedrive maximum minimum split xbendout xbendout2 xnoteout peak trough accum flush "
                                               "midiflush next bangbang offer dbtoa xbendin anal xbendin2 xnotein").split()),
          sorted(sixth + left6))
    sizes = [len(vendored_text(by_class[c][1]).splitlines()) for c in sixth[3:]]
    check("sixth batch: after the first three, smallest source (in lines) first",
          all(sizes[i] <= sizes[i + 1] for i in range(len(sizes) - 1)), sizes)
    sdesc = {c: ec.read_desc(c) for c in sixth}
    allowed = {"bang", "float", "list", "clear()", "ft1(f)", "ft2(f)", "set(f)"}
    check("sixth batch: group (c), no signal let, no clock, no allocation, constant heap, float outlets (`linedrive`'s a list of "
          "two floats, `c:list2`: the token carries the length), no symbol or `anything` method",
          all(ec.batch_group(d) == "c" and d["clocks"] == "0" and d["heap_ctor"] == "const 0" and d["heap_msg"] == "0"
              and d["alloc_in_perform"] == "no" and d["variadic"] == "none"
              and not any(t[0] == "s" for t in (d["inlets"] + " " + d["outlets"]).split())
              and set(d["methods"].split()) <= allowed and "float" in d["methods"].split()
              and all(t == ("c:list2" if c == "linedrive" else "c:float") for t in d["outlets"].split())
              for c, d in sdesc.items()), sdesc)
    banned = re.compile(r"\b(clock_\w+|getbytes|resizebytes|malloc|binbuf_\w+|class_addanything|class_addsymbol|t_getbytes)\b")
    check("sixth batch: no vendored source calls a clock, an allocator or `binbuf`, and none adds a symbol or `anything` method",
          not [c for c in sixth if banned.search(ec.strip_comments(vendored_text(by_class[c][1])))], sixth)
    check("sixth batch: messages per call from the `sends` lines (the outlet count, three for `xbendout`, `xbendout2` and `xnoteout`, "
          "which send three from one outlet, and no bound for `flush` and `midiflush`, whose `bang` sends per note held)",
          {c: ec.messages_per_call(d) for c, d in sdesc.items()} == {
              "linedrive": 1, "maximum": 2, "minimum": 2, "split": 2, "xbendout": 3, "xbendout2": 3, "xnoteout": 3, "peak": 3,
              "trough": 3, "accum": 1, "flush": None, "midiflush": None}, {c: ec.messages_per_call(d) for c, d in sdesc.items()})
    check("sends: the table is read from the descriptors' `sends` lines, not kept by hand (a method's outlets added, the largest "
          "over the methods, `unbounded` giving no bound)",
          not hasattr(ec, "MESSAGES_PER_CALL")
          and ec.parse_sends("bang=0:1,1:2 float=none clear=none") == {"bang": {0: 1, 1: 2}, "float": {}, "clear": {}}
          and ec.parse_sends("bang=0:unbounded,1:1") == {"bang": {0: None, 1: 1}} and ec.parse_sends("(none)") == {}
          and ec.messages_per_call({"class": "x", "sends": "bang=0:1,1:2 float=0:2"}) == 3
          and ec.messages_per_call({"class": "x", "sends": "bang=0:1 float=0:unbounded"}) is None
          and ec.messages_per_call({"class": "x", "sends": "(none)"}) == 0
          and [ec.messages_cell({"class": "x", "sends": s}) for s in ("bang=0:1", "bang=0:2", "bang=0:unbounded")]
          == ["1", "up to 2", "unbounded"], None)
    check("sixth batch: the let kinds of the lets the classes with inlet-made selectors have (`accum`'s `ft1` and `ft2`, `peak`'s and "
          "`trough`'s `ft1`)",
          sdesc["accum"]["inlets"] == "c c:ft1 c:ft2" and sdesc["peak"]["inlets"] == "c c:ft1" == sdesc["trough"]["inlets"]
          and {"ft1(f)", "ft2(f)", "set(f)"} <= set(sdesc["accum"]["methods"].split()), sdesc["accum"])
    eighth = ec.EIGHTH_BATCH
    left8 = [c for c, _ in ec.LEFT_OUT_CONTROL_EIGHTH]
    earlier = set(fifth + left + sixth + left6 + ec.SEVENTH_BATCH)
    check("eighth batch: the described classes and the left-out ones are admitted control classes, each once, none in an earlier "
          "batch or list, and each described class's source is `control/<class>.c`",
          len(eighth) == 2 == len(set(eighth)) and len(left8) == len(set(left8)) and not set(eighth) & set(left8)
          and not set(eighth + left8) & earlier
          and all(by_class[c][2] == "admitted" and by_class[c][4] == "control" for c in eighth + left8)
          and all(by_class[c][1] == "control/%s.c" % c for c in eighth), eighth + left8)
    check("eighth batch: the classes read, smallest source (in lines) first as the sources were read, and no other",
          eighth == ["listfunnel", "midiformat"]
          and left8 == ("iter spray decode spell uzi Clip bucket cycle unjoin borax thresh fromsymbol round midiparse past "
                        "match prepend pong funnel substitute counter").split(), left8)
    ninth = ec.NINTH_BATCH
    check("ninth batch: `onebang` and `pak`, admitted control classes in no earlier batch or left-out list, each from "
          "`control/<class>.c`",
          ninth == ["onebang", "pak"] and not set(ninth) & (earlier | set(eighth + left8))
          and all(by_class[c][2] == "admitted" and by_class[c][4] == "control" and by_class[c][1] == "control/%s.c" % c
                  for c in ninth), ninth)
    ndesc = {c: ec.read_desc(c) for c in ninth}
    check("ninth batch: group (c), the proxy inlets the sources make (`onebang`'s right one, both of `pak`'s), one message "
          "per call, and `pak`'s inlets one per creation argument (two with none: a `variadic table`)",
          all(ec.batch_group(d) == "c" and d["clocks"] == "0" for d in ndesc.values())
          and ndesc["onebang"]["variadic"] == "none"
          and ndesc["pak"]["variadic"] == "table [-] in c c out c:list2 ; [1 2] in c c out c:list2 ; [1 2 3] in c c c out c:list"
          and ndesc["onebang"]["inlets"] == "c c" and ndesc["onebang"]["outlets"] == "c:bang c:bang"
          and ndesc["onebang"]["proxy_inlets"] == "1=onebang_proxy:anything"
          and ndesc["pak"]["inlets"] == "c c" and ndesc["pak"]["outlets"] == "c:list2" and ndesc["pak"]["methods"] == "(none)"
          and ndesc["pak"]["proxy_inlets"].split() == ["%d=pak-inlet:bang,float,symbol,list,anything,set(g)" % k for k in (0, 1)]
          and all(ec.messages_per_call(d) == 1 for d in ndesc.values()), ndesc)
    # every admitted control source file has a class that is described or in a left-out list (the files not read before the eighth
    # batch included): the capitalised aliases (`Decode`, `Uzi`, `Bucket`, `Borax`, `Histo`) and the proxy classes of a file share it
    control_files = {r[1] for r in rows if r[2] == "admitted" and r[1].startswith("control/")}
    listed = [c for c in ec.DESCRIBED if by_class[c][1].startswith("control/")] + [
        c for c, _ in ec.LEFT_OUT_CONTROL + ec.LEFT_OUT_CONTROL_SIXTH + ec.LEFT_OUT_CONTROL_EIGHTH]
    check("eighth batch: every admitted control source file has a described class or a class in a left-out list (all are read)",
          control_files == {by_class[c][1] for c in listed} and len(listed) == len(set(listed)),
          sorted(control_files ^ {by_class[c][1] for c in listed}))
    edesc = {c: ec.read_desc(c) for c in eighth}
    check("eighth batch: group (c), no signal let, no clock, no allocation, a constant shape and heap, no variadic, and the let "
          "kinds and sends lines the sources give",
          all(ec.batch_group(d) == "c" and d["clocks"] == "0" and d["heap_ctor"] == "const 0" and d["heap_msg"] == "0"
              and d["alloc_in_perform"] == "no" and d["variadic"] == "none" for d in edesc.values())
          and edesc["listfunnel"]["inlets"] == "c" and edesc["listfunnel"]["outlets"] == "c:list2"
          and edesc["listfunnel"]["sends"] == "float=0:1 symbol=0:1 list=0:unbounded anything=0:unbounded offset=none"
          and edesc["midiformat"]["inlets"] == "c c:lst1 c:lst2 c:ft3 c:ft4 c:ft5 c:float"
          and edesc["midiformat"]["outlets"] == "c:float"
          and edesc["midiformat"]["sends"] == "list=0:3 lst1=0:3 lst2=0:3 ft3=0:2 ft4=0:2 ft5=0:3 hires=none", edesc)
    check("eighth batch: messages per call (`listfunnel`'s `list` and `anything` send one list per atom: no bound; `midiformat` three)",
          ec.messages_per_call(edesc["listfunnel"]) is None and ec.messages_per_call(edesc["midiformat"]) == 3
          and ec.messages_cell(edesc["listfunnel"]) == "unbounded" and ec.messages_cell(edesc["midiformat"]) == "up to 3",
          {c: ec.messages_per_call(d) for c, d in edesc.items()})
    check("inlet_pd_float: every third- and fourth-batch class calls `pd_float` on an inlet it made; no earlier described cyclone class does",
          all(ec.inlet_pd_float(vendored_text(by_class[c][1])) for c in ec.THIRD_BATCH + ec.FOURTH_BATCH)
          and not any(ec.inlet_pd_float(vendored_text(by_class[c][1])) for c in ec.TIER1_DESCRIBED + ec.SECOND_BATCH))
    check("inlet_pd_float: the call on the new inlet itself (`round~`) counts; a `pd_float` on a cast of anything else does not",
          ec.inlet_pd_float("pd_float((t_pd *)inlet_new(&x->o, &x->o.ob_pd, &s_signal, &s_signal), f);")
          and ec.inlet_pd_float("pd_float( (t_pd *) signalinlet_new(&x->o, 0), f);")
          and not ec.inlet_pd_float("/* pd_float((t_pd *)inlet_new(&x->o, &x->o.ob_pd, &s_signal, &s_signal), f); */")
          and not ec.inlet_pd_float("pd_float((t_pd *)floatinlet_new(&x->o, &x->f), f);"))
    check("inlet_pd_float: the member must be made with inlet_new; comments and other pd_float calls do not count",
          ec.inlet_pd_float("x->a = inlet_new(&x->o, &x->o.ob_pd, &s_signal, &s_signal);\n pd_float((t_pd *)x->a, 1);")
          and ec.inlet_pd_float("x->a = signalinlet_new(&x->o, 0);\n pd_float( (t_pd *) x->a, f);")
          and not ec.inlet_pd_float("x->a = inlet_new(&x->o, &x->o.ob_pd, &s_signal, &s_signal);\n/* pd_float((t_pd *)x->a, 1); */")
          and not ec.inlet_pd_float("pd_float((t_pd *)x->a, 1);")
          and not ec.inlet_pd_float("x->a = inlet_new(&x->o, &x->o.ob_pd, &s_signal, &s_signal);\n pd_float((t_pd *)x->b, 1);")
          and not ec.inlet_pd_float("x->a = inlet_new(&x->o, &x->o.ob_pd, &s_signal, &s_signal);\n outlet_float(x->a, 1);"))
    check("batch_group: all-signal lets with only dsp is (a); a control let or message makes it (b)",
          ec.batch_group({"inlets": "s s", "outlets": "s", "methods": "signal dsp(!)", "clocks": "0"}) == "a"
          and ec.batch_group({"inlets": "s c:ft1", "outlets": "s", "methods": "signal dsp(!) ft1(f)", "clocks": "0"}) == "b"
          and ec.batch_group({"inlets": "s", "outlets": "s", "methods": "float signal dsp(!)", "clocks": "0"}) == "b"
          and ec.batch_group({"inlets": "s", "outlets": "s c:float", "methods": "signal dsp(!)", "clocks": "0"}) == "b")
    check("batch_group: a class with no signal let is (c), whatever its methods",
          ec.batch_group({"inlets": "c c:float", "outlets": "c:float", "methods": "bang float", "clocks": "0"}) == "c"
          and ec.batch_group({"inlets": "c", "outlets": "c:float c:float", "methods": "bang float list clear()", "clocks": "0"}) == "c"
          and ec.batch_group(ec.read_desc("choice")) == "c")
    inv = ec.read_inventory(ec.INVENTORY)
    check("inventory: 232 compiled non-vanilla cyclone classes, 201 unknown",
          len(inv) == 232 and sum(1 for _, s in inv if s == "unknown") == 201, collections.Counter(s for _, s in inv))
    with open(ec.INVENTORY) as f:
        lines = f.read().splitlines()
    check("inventory: the header and the 240 cyclone rows only",
          lines[0].startswith("library\t") and len(lines) == 241 and all(ln.startswith("cyclone\t") for ln in lines[1:]), len(lines))


def doc_part(tmp):
    rc, text = run(["doc", "--check"])
    check("doc: docs/EXTERNALS.md is current with the committed table", rc == 0, text)
    rc, generated = run(["doc"])
    with open(ec.DOC, encoding="utf-8") as f:
        have = f.read()
    check("doc: `doc` prints exactly the committed file", rc == 0 and generated == have)
    stale = os.path.join(tmp, "EXTERNALS.md")
    with open(stale, "w", encoding="utf-8") as f:
        f.write(have.replace("127", "125", 1))
    rc, text = run(["doc", "--check", "-o", stale])
    check("doc: --check fails on a file that differs", rc == 1 and text.startswith("FAIL"), text)
    rc, text = run(["doc", "--check", "-o", os.path.join(tmp, "missing.md")])
    check("doc: --check fails on a missing file", rc == 1, text)
    names = [r for r in ec.read_results(ec.committed_table()[0]) if r[2] not in ("admitted",)]
    check("doc: every refused and unmapped class has its diagnostic in the document",
          all(ec.diagnostic(r[0], r[2], r[3]).replace("|", "\\|") in have for r in names),
          [r[0] for r in names if ec.diagnostic(r[0], r[2], r[3]).replace("|", "\\|") not in have][:3])
    for needle in ("pd-cyclone/LICENSE.txt", "9bc7fd1", "No compiler file reads", "ext_census.py coverage", "improved BSD"):
        check("doc: mentions %s" % needle, needle in have)
    check("doc: it no longer says the repository vendors no cyclone source", "vendors no cyclone source" not in have)
    described = have.split("## Described classes")[1].split("## Admitted classes by kind")[0]
    files = dict((r[0], r[1]) for r in ec.read_results(ec.committed_table()[0]))
    check("doc: each tier-1 described class is listed with its vendored file",
          all("| `%s` | `%s` | `src/%s` |" % (c, files[c], os.path.basename(files[c])) in described
              for c in ec.TIER1_DESCRIBED))
    check("doc: each second-batch class is listed with its source file, its lets, its group and its vendored file",
          all(("| `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (%s) | `src/%s` |" % (
              c, files[c], d["inlets"], d["outlets"], d["size"], d["heap_ctor"], ec.batch_group(d), os.path.basename(files[c])))
              in described for c in ec.SECOND_BATCH for d in [ec.read_desc(c)]))
    check("doc: each third-batch class is listed with its lets, group, `pd_float` on its inlet (yes), `inlet_scalars` and vendored file",
          all(("| `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (%s) | yes | `%s` | `src/%s` |" % (
              c, files[c], d["inlets"], d["outlets"], d["size"], d["heap_ctor"], ec.batch_group(d), d["inlet_scalars"],
              os.path.basename(files[c])))
              in described for c in ec.THIRD_BATCH for d in [ec.read_desc(c)]))
    check("doc: each fourth-batch class is listed with its lets, group, `pd_float` on its inlet (yes), `inlet_scalars` and vendored file",
          all(("| `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (b) | yes | `%s` | `src/%s` |" % (
              c, files[c], d["inlets"], d["outlets"], d["size"], d["heap_ctor"], d["inlet_scalars"], os.path.basename(files[c])))
              in described for c in ec.FOURTH_BATCH for d in [ec.read_desc(c)])
          and "### Fourth batch" in described)
    every = ec.PD_EXTRA_DESCRIBED + ec.DESCRIBED
    groups = collections.Counter(ec.batch_group(ec.read_desc(c)) for c in every)
    check("doc: it states the described count (75 = 53 + 12 + 1 + 2 + 2 + 5) and the count per group, computed from the "
          "descriptors",
          "\n75 classes are described: 3 from Pd's `extra` library (`bob~`, `choice` and `lrshift~`) and 72 from cyclone (11 in tier 1, "
          "4 in the second batch, 10 in the third, 13 in the fourth, 12 in the fifth, 12 in the sixth, 1 in the seventh, 2 in "
          "the eighth, 2 in the ninth and 5 in the tenth)." in described
          and "group (a) %d, group (b) %d, group (c) %d." % (groups["a"], groups["b"], groups["c"]) in described
          and groups["a"] + groups["b"] + groups["c"] == 75 and (groups["a"], groups["b"], groups["c"]) == (15, 30, 30),
          (groups, described.split("classes are described")[0][-4:]))
    check("doc: each fifth-batch class is listed with its lets, methods, creation, size rule, group, messages per call and vendored file",
          all(("| `%s` | `%s` | `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (c) | %s | `src/control/%s` |" % (
              c, files[c], d["inlets"], d["outlets"], d["methods"], d["creation"], d["size"], d["heap_ctor"],
              "1" if len(d["outlets"].split()) == 1 else "up to %d" % len(d["outlets"].split()), os.path.basename(files[c])))
              in described for c in ec.FIFTH_BATCH for d in [ec.read_desc(c)])
          and "### Fifth batch" in described)
    check("doc: each control class left out of the fifth batch is listed with its reason",
          all("| `%s` | `%s` | %s |" % (c, files[c], why.replace("|", "\\|")) in described for c, why in ec.LEFT_OUT_CONTROL)
          and "Control classes considered for the fifth batch and left out:" in described)
    check("doc: each sixth-batch class is listed with its lets, methods, creation, size rule, group, messages per call and vendored file",
          all(("| `%s` | `%s` | `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (c) | %s | `src/control/%s` |" % (
              c, files[c], d["inlets"], d["outlets"], d["methods"], d["creation"], d["size"], d["heap_ctor"],
              ec.messages_cell(d), os.path.basename(files[c])))
              in described for c in ec.SIXTH_BATCH for d in [ec.read_desc(c)])
          and "### Sixth batch" in described)
    check("doc: a sixth-batch class that sends more than one message per call says so in its row (`unbounded` for `flush` and "
          "`midiflush`, and for the eighth batch's `listfunnel`)",
          all(("| (c) | %s |" % cell) in described for cell in ("up to 2", "up to 3"))
          and described.count("(c) | unbounded |") == 3 and "`unbounded`: `flush` and `midiflush` (a `bang` flushes" in described)
    check("doc: each control class left out of the sixth batch is listed with its reason",
          all("| `%s` | `%s` | %s |" % (c, files[c], why.replace("|", "\\|")) in described for c, why in ec.LEFT_OUT_CONTROL_SIXTH)
          and "Control classes considered for the sixth batch and left out:" in described)
    check("doc: the fourth batch says whether its classes are lowered, from PD_LOWERED_EXTERNALS",
          ("None of the fourth batch is lowered yet." in described) == (not [c for c in ec.lowered_classes() if c in ec.FOURTH_BATCH]))
    audio = ["onepole~", "lores~", "reson~", "phaseshift~", "deltaclip~", "round~", "cross~", "triangle~", "svf~", "scale~",
             "trapezoid~", "overdrive~"]
    fourth_low = [c for c in ec.lowered_classes() if c in ec.FOURTH_BATCH]
    check("doc: the fourth batch lists the twelve audio classes that lower, and no other",
          "Of the fourth batch, %s lower in libpd and pdlang mode." % ec.name_list(fourth_low) in described
          and sorted(fourth_low) == sorted(audio), fourth_low)
    lowered = ec.lowered_classes()
    units, controls = ec.lowered_unit_classes(), ec.lowered_control_classes()
    check("doc: the sentence of lowered classes names every class of PD_LOWERED_EXTERNALS, in its order, and no other",
          ec.name_list(units) + " lower in libpd and pdlang mode as signal units" in described and len(units) == len(set(units)),
          units)
    check("doc: the sentence of lowered classes names every class of PD_LOWERED_CONTROL_EXTERNALS, in its order, and no other",
          "and " + ec.name_list(controls) + " lower as control classes the run-time queue calls" in described
          and len(controls) == len(set(controls)), controls)
    check("lowered: the lowered classes are the units then the control ones, each once, 38 + 23",
          lowered == units + controls and len(lowered) == len(set(lowered)) == 61 and len(controls) == 23, lowered)
    check("eighth batch: `listfunnel` lowers, its names sent on as constants, and the doc says how; `midiformat` does not",
          [c for c in lowered if c in ec.EIGHTH_BATCH] == ["listfunnel"]
          and ec.read_desc("listfunnel")["symatoms"] == "symbol=0 list=* anything=*"
          and ec.read_desc("listfunnel")["outshapes"] == "0=list:f2,list:f1+s1"
          and "Of the eighth batch, `listfunnel` lowers in libpd and pdlang mode" + ec.LISTFUNNEL_LOWERED + "." in described,
          [c for c in lowered if c in ec.EIGHTH_BATCH])
    tenth = ec.TENTH_BATCH
    check("tenth batch: the table readers, each with its `tables creation` line, all lowered, `index~`'s refused inlets "
          "and their reason in the doc",
          all(ec.read_desc(c).get("tables") == "creation" for c in tenth)
          and [c for c in lowered if c in tenth] == ["index~", "lookup~", "buffir~", "wave~", "cycle~"]
          and "### Tenth batch" in described and ec.md(ec.INDEX_WHY) in described,
          [c for c in lowered if c in tenth])
    seventh = ec.SEVENTH_BATCH
    check("doc: the seventh batch is `scale`, an admitted control class whose source is `control/scale.c`, apart from the audio "
          "`scale~` of the fourth batch, and the doc lists it with its lets, methods, creation, size rule, group and messages per call",
          seventh == ["scale"] and files["scale"] == "control/scale.c" and files["scale~"] == "audio/scale.c"
          and "scale~" in ec.FOURTH_BATCH and "scale" not in ec.SIXTH_BATCH + ec.FIFTH_BATCH + [c for c, _ in ec.LEFT_OUT_CONTROL]
          and "### Seventh batch" in described
          and all(("| `%s` | `%s` | `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (c) | %s | `src/control/%s` |" % (
              c, files[c], d["inlets"], d["outlets"], d["methods"], d["creation"], d["size"], d["heap_ctor"],
              ec.messages_cell(d), os.path.basename(files[c]))) in described for c in seventh for d in [ec.read_desc(c)]),
          [files["scale"], files["scale~"]])
    check("seventh batch: `scale` is a control class with six control inlets, one `c:list1` outlet, a 16-byte message heap and the "
          "`classic` method, and it lowers in libpd and pdlang mode",
          ec.read_desc("scale")["inlets"] == "c c:float c:float c:float c:float c:float"
          and ec.read_desc("scale")["outlets"] == "c:list1" and ec.read_desc("scale")["heap_msg"] == "16"
          and ec.read_desc("scale")["methods"] == "bang list classic(F)" and ec.messages_per_call(ec.read_desc("scale")) == 1
          and "scale" in lowered and "`scale` lowers in libpd and pdlang mode." in described
          and "`scale` is not lowered yet." not in described, ec.read_desc("scale"))
    check("doc: each eighth-batch class is listed with its lets, methods, creation, size rule, group, messages per call and vendored "
          "file, and each control class left out of the eighth batch with its reason",
          "### Eighth batch" in described
          and all(("| `%s` | `%s` | `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (c) | %s | `src/control/%s` |" % (
              c, files[c], d["inlets"], d["outlets"], d["methods"], d["creation"], d["size"], d["heap_ctor"],
              ec.messages_cell(d), os.path.basename(files[c]))) in described for c in ec.EIGHTH_BATCH for d in [ec.read_desc(c)])
          and all("| `%s` | `%s` | %s |" % (c, files[c], why.replace("|", "\\|")) in described for c, why in ec.LEFT_OUT_CONTROL_EIGHTH)
          and "Control classes considered for the eighth batch and left out:" in described
          and ("None of the eighth batch is lowered yet." in described) == (not [c for c in lowered if c in ec.EIGHTH_BATCH]),
          [c for c in lowered if c in ec.EIGHTH_BATCH])
    check("doc: each ninth-batch class is listed with its lets, methods, creation, size rule, group, messages per call and vendored "
          "file; both lower, `onebang`'s right inlet refused, and neither is a left-out class any more",
          "### Ninth batch" in described
          and all(("| `%s` | `%s` | `%s` | `%s` | `%s` | `%s` | size %s, heap_ctor %s | (c) | %s | `src/control/%s` |" % (
              c, files[c], d["inlets"], d["outlets"], d["methods"], d["creation"], d["size"], d["heap_ctor"],
              ec.messages_cell(d), os.path.basename(files[c]))) in described for c in ec.NINTH_BATCH for d in [ec.read_desc(c)])
          and all(c in lowered for c in ec.NINTH_BATCH)
          and "Both lower in libpd and pdlang mode, but for `onebang`'s right inlet." in described
          and "`symatoms symbol=0 anything=0`" in described
          and not any(("| `%s` | `control/%s.c` | it makes inlets" % (c, c)) in described for c in ec.NINTH_BATCH),
          [c for c in lowered if c in ec.NINTH_BATCH])
    fifth_low = [c for c in lowered if c in ec.FIFTH_BATCH]
    check("doc: the fifth batch lists the twelve control classes that lower (all of it), and no other",
          "Of the fifth batch, %s lower in libpd and pdlang mode." % ec.name_list(fifth_low) in described
          and sorted(fifth_low) == sorted(["acos", "asin", "acosh", "asinh", "atanh", "cosh", "sinh", "rdiv", "rminus", "mean",
                                           "poltocar", "cartopol"]), fifth_low)
    sixth_low = [c for c in lowered if c in ec.SIXTH_BATCH]
    check("doc: the sixth batch lists the seven control classes that lower (`accum`, `peak`, `trough`, `split`, `maximum`, "
          "`minimum`, `linedrive`), and no other",
          "Of the sixth batch, %s lower in libpd and pdlang mode." % ec.name_list(sixth_low) in described
          and "None of the sixth batch is lowered yet." not in described
          and sorted(sixth_low) == sorted(["accum", "peak", "trough", "split", "maximum", "minimum", "linedrive"]),
          sixth_low)
    check("lowered: every lowered class is described, and a third-batch class that calls `pd_float` on an inlet records a scalar",
          all(os.path.exists(os.path.join(ROOT, "descriptors", c + ".desc")) for c in lowered)
          and all(("inlet_scalars" in ec.read_desc(c)) == ec.inlet_pd_float(vendored_text(files[c])) for c in ec.DESCRIBED),
          [c for c in ec.DESCRIBED if ("inlet_scalars" in ec.read_desc(c)) != ec.inlet_pd_float(vendored_text(files[c]))])
    check("doc: it says which earlier described classes call `pd_float` on an inlet (none)",
          "Of the described classes of tier 1 and the second batch, none call `pd_float` on an inlet." in described)
    check("doc: each class left out of the second to fourth batches is listed with its reason, and no class of a batch is",
          not any("| `%s` | `%s` | it " % (c, files[c]) in described for c in ec.SECOND_BATCH + ec.THIRD_BATCH + ec.FOURTH_BATCH)
          and "Considered and left out of the second to fourth batches:" in described)
    check("doc: each class left out of the second to fourth batches is listed with its reason (cause symbol or behaviour)",
          all("| `%s` | `%s` | %s |" % (c, files[c], why.replace("|", "\\|")) in described for c, why in ec.LEFT_OUT))
    check("doc: the first tier is named tier 1 and never `first tier` or tier 0",
          "Tier 1 is" in have and "### Tier 1" in have and "tier 0" not in have and "first tier" not in have.lower())
    check("doc: each class without a descriptor is listed with its reason",
          all("| `%s` |" % c in described and why.replace("|", "\\|") in described for c, why in ec.NOT_DESCRIBED))
    r = subprocess.run([sys.executable, "-I", os.path.join(HERE, "ext_census.py"), "doc", "--check"],
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT, universal_newlines=True)
    check("cli: `python3 -I harness/ext_census.py doc --check` exits 0", r.returncode == 0, r.stdout)
    r = subprocess.run([sys.executable, "-I", os.path.join(HERE, "ext_census.py"), "doc", "--check", "-o", stale],
                       stdout=subprocess.PIPE, stderr=subprocess.STDOUT, universal_newlines=True)
    check("cli: a stale document exits 1", r.returncode == 1, r.returncode)
    with open(os.path.join(tmp, "full.tsv"), "w") as f:
        f.write("library\tobject\n" + "cyclone\ta\n" + "else\tb\n" + "cyclone\tc\n")
    rc, text = run(["inventory", os.path.join(tmp, "full.tsv")])
    check("inventory: keeps the header and the library's rows", rc == 0 and text == "library\tobject\ncyclone\ta\ncyclone\tc\n", text)


def main():
    with scratch() as tmp:
        strip_part()
        fixture_part(tmp)
        committed_part()
        doc_part(tmp)
    print("ext_census self-test: %d case(s) failed" % fails)
    return 1 if fails else 0


if __name__ == "__main__":
    sys.exit(main())
