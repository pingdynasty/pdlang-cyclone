#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""gen_suite.py [--check | --self-test]: the repository's test patches as a family of pdlang's compliance suite
(pdlang's tests/README.md, "Running another repository's rows"), written from tests/pd/, tests/signal/, tests/lib/
and manifest.txt into tests/suite/. A row is named by its patch's file name; three kinds of patch:

- tests/pd/<row>/<row>.pd, with its host events tests/pd/<row>/<row>.events.txt when it has any, and the
  abstractions it loads beside it (every other `.pd` of the folder, whose boxes count as the row's);
- tests/signal/<row>.pd, each the classes' signal lets wired from ordinary sources into a dac~, and messages into
  them: a float is an inlet's constant signal (a main inlet that a `signal` method declares has none: there a float is
  Pd's `no method for 'float'` post), another message into the main inlet a method call (a patch whose name
  holds `_refused_` sends a message pdlang does not lower into a class's inlet);
- tests/lib/<row>.pd, a patch the suite also builds linked with the classes' library alone (below).

What it writes:

- tests/suite/cases/cyclone.mk: for each row `<row>`, the rows `<row>-libpd` and `<row>-pdlang`, checks `exact` and
  `trace` against the golden of the linked-C oracle, golden/libpd-c/<row>.out: the row's `ORACLE_C.<row>` argument
  names the setup and source of each manifest class the row creates (an `#X obj` box whose class is the manifest's
  class name), so vanilla Pd renders the golden with the real external, and its `EXT_PATH.<row>` argument names
  descriptors/, the classes' descriptors pdlang builds it with. The family's `ORACLE_INC.cyclone` argument is the
  manifest's include folders. A row whose classes call a function of a manifest `shared` source (one its header,
  `<stem>.h` beside it, declares: cybuf.c's `cybuf_init`, ...) has the argument `ORACLE_SHARED.<row>` naming those
  sources, linked beside the classes in the oracle and in pdlang's build. A row that creates no manifest class has
  neither argument and is judged against
  libpd's own golden, golden/libpd/<row>.out. A `_refused_` row has `EXT_PATH` only and the check `refused` with the refusal's text, no golden. A tests/lib row has
  `EXT_LIB.<row> := 1`: its `-pdlang` row also derives `-extlib` (natively, linked with a library of its `ORACLE_C`
  classes alone; a patch object built with `-fextrt=external` also links pdlang's externals runtime,
  libpdlang_extrt.a), `-extlib-wasm32` (the same on wasm32, bit for bit the native render) and
  `-extlib-thumbv7em` (linked for the Cortex-M4, its header naming each class as loaded from --ext-path).
- tests/suite/patches/cyclone/<row>.pd: a relative link to the row's patch, which stays where it is (and one to each
  of its abstractions, under its own name, which must be unique in the folder), and, for a
  tests/pd row with events, <row>.events, its host events (plibpd's `send <name> 0 [<value>]` lines between
  `process 512` blocks) in the suite's form (pdlang's tests/events.h): `<frame> float <name> <value>` or
  `<frame> bang <name>`, the frame 512 times the blocks before it.
- tests/suite/deviations.tsv: a `refused` line for each row of a `_refused_` patch; every other check is exact.

Every class the manifest gives the kind `signal`, `mixed` or `control` (a class pdlang lowers) must be created by at
least one row that is not a `_refused_` one; the script stops naming each class no row creates. `--self-test` checks
that rule without writing: leaving out the rows that are the only ones to create a class makes it name that class.

The paths in the arguments are relative to this repository's root, the run's ROOT_DIR. Run from the repository's root;
--check writes nothing and exits 1 when a file differs from what it would write (or one is missing or extra), naming
each.
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
FAMILY = "cyclone"
SUITE = os.path.join("tests", "suite")
CASES = os.path.join(SUITE, "cases", FAMILY + ".mk")
PATCHES = os.path.join(SUITE, "patches", FAMILY)
DEVIATIONS = os.path.join(SUITE, "deviations.tsv")
PD_ROWS = os.path.join("tests", "pd")
SIGNAL_ROWS = os.path.join("tests", "signal")
LIB_ROWS = os.path.join("tests", "lib")
DESCRIPTORS = "descriptors"
HOST = 512
OBJ = re.compile(r"^#X obj -?[0-9]+ -?[0-9]+ ([^ ;]+)", re.M)
# the kinds of class pdlang lowers (manifest.txt: `described` classes are described only)
LOWERED = ("signal", "mixed", "control")
# a `_refused_` patch's refusal: the words every pdlang refusal of a message into a C external ends with (a symbol
# argument, a message that is not a float into a signal inlet past the first, ...); a method call into a class's main
# inlet is lowered
REFUSED = "_refused_"
REFUSAL = "is not lowered in libpd / pdlang mode"
REASON = ("a message that is not a float into the class's inlet is a call of its method, which pdlang does not lower for a C "
          "external")
# the `_refused_` rows whose refusal is the box's own, not a message's: words of their refusal (no backquote: the shell
# reads the check's argument in double quotes) and the reason
OWN_REFUSALS = {
    "p363b_pak_refused_three_args": (
        "table): a C external with lets other than its",
        "the creation arguments give the class other lets than its descriptor's `inlets` / `outlets` lines (a row of its "
        "`variadic` table), which pdlang does not lower"),
    "p363c_pak_refused_one_arg": (
        "creation arguments (1) are not covered by the descriptor of",
        "no row of the class's `variadic` table takes the creation arguments, which pdlang does not lower"),
    "p382l_wave_refused_outs": (
        "table): a C external with lets other than its",
        "a `wave~` whose third float asks for two channels makes a signal outlet per channel, lets other than its "
        "descriptor's `inlets` / `outlets` lines (a row of its `variadic` table), which pdlang does not lower"),
    "p382m_lookup_refused_noname": (
        "which no table of the patch is",
        "a `lookup~` naming a table the patch has none of: Pd looks it up by name at run time, and pdlang reads only a "
        "table of the patch it names at creation (the descriptor's `tables` line)"),
    "p382o_lookup_refused_set": (
        "names its table at run time, which is not built",
        "a `set` message into a `lookup~`: it names another table at run time, and pdlang binds the table the class "
        "names at creation"),
    "p382n_index_refused_channel": (
        "may name its table at run time, which is not built",
        "a float into the right inlet of an `index~` picks the channel of its table, another table `<k-1>-<name>` at "
        "run time, and pdlang binds the table the class names at creation"),
    "p382q_index_refused_set": (
        "the float method of a C external is not lowered yet",
        "a message into the main inlet of an `index~`, which has a float method: pdlang lowers only the signal path of "
        "a C external's main inlet"),
    "p384c_onebang_refused_runsym": (
        "into this object is not lowered by the run-time queue",
        "a `symbol $1` message whose `$1` a `makefilename` gives at run time, into `onebang`: pdlang passes a C "
        "external's method only a constant name (the descriptor's `symatoms` line), and the queue refuses a run-time "
        "symbol into the box first"),
    "p386f_listfunnel_refused_runsym": (
        "into this object is not lowered by the run-time queue",
        "a `symbol $1` message whose `$1` a `makefilename` gives at run time, into `listfunnel`: pdlang sends on only "
        "the names the box is given as constants (the descriptor's `symatoms` and `outshapes` lines), and the queue "
        "refuses a run-time symbol into the box first"),
    "p386g_listfunnel_refused_names": (
        "for which an outlet would need more than 64 arms, is not lowered in libpd / pdlang mode",
        "a list of 64 distinct names into `listfunnel`: pdlang builds one arm of the outlet per name it may send on, "
        "and refuses an outlet of more than 64 (here 65, with the all-float list's)"),
}
# a function a shared source's header declares: `<type> [*]<name>(...);` at the start of a line, no `static`
PROTO = re.compile(r"^(?!static\b)[A-Za-z_][\w \t*]*?\b([A-Za-z_]\w*)\s*\([^;{]*\)\s*;", re.M)
COMMENT = re.compile(r"//[^\n]*|/\*.*?\*/", re.S)


def manifest():
    """-> ([(class, setup, source, kind)] in the file's order, [include folder], [shared source])."""
    classes, incs, shared = [], [], []
    for line in open(os.path.join(HERE, "manifest.txt")):
        if line.lstrip().startswith("#") or not line.strip():
            continue
        if "|" in line:
            f = [c.strip() for c in line.split("|")]
            classes.append((f[0], f[1], f[2], f[5]))
        elif line.split()[0] == "include":
            incs.append(line.split()[1])
        elif line.split()[0] == "shared":
            shared.append(line.split()[1])
    return classes, incs, shared


def shared_callers(shared):
    """-> {shared source: re of a call of a function it defines}: the functions its header (`<stem>.h` beside it)
    declares."""
    out = {}
    for s in shared:
        names = PROTO.findall(open(os.path.join(HERE, os.path.splitext(s)[0] + ".h")).read())
        out[s] = re.compile(r"\b(?:%s)\s*\(" % "|".join(sorted(set(names))))
    return out


def events(path):
    """plibpd's event list -> the suite's .events text; a line in another form is an error."""
    out, blk = [], 0
    for n, line in enumerate(open(path), 1):
        t = line.split()
        if not t or t[0].startswith("#"):
            continue
        if t == ["process", str(HOST)]:
            blk += 1
        elif t[0] == "send" and len(t) == 3 and t[2] == "0":
            out.append(f"{blk * HOST} bang {t[1]}")
        elif t[0] == "send" and len(t) == 4 and t[2] == "0":
            out.append(f"{blk * HOST} float {t[1]} {t[3]}")
        else:
            sys.exit(f"gen_suite: {path}:{n}: not `process {HOST}` nor `send <name> 0 [<value>]`: {line.rstrip()!r}")
    return "\n".join(out) + "\n" if out else ""


def rows():
    """-> [(row, kind, patch path relative to the root)], sorted by row: kind `pd`, `signal` or `lib`."""
    found = []
    pd_dir = os.path.join(HERE, PD_ROWS)
    found += [(d, "pd", os.path.join(PD_ROWS, d, d + ".pd")) for d in os.listdir(pd_dir)
              if os.path.isfile(os.path.join(pd_dir, d, d + ".pd"))]
    for kind, folder in (("signal", SIGNAL_ROWS), ("lib", LIB_ROWS)):
        found += [(f[:-3], kind, os.path.join(folder, f)) for f in os.listdir(os.path.join(HERE, folder))
                  if f.endswith(".pd")]
    names = [r for r, _, _ in found]
    twice = sorted({r for r in names if names.count(r) > 1})
    if twice:
        sys.exit(f"gen_suite: rows of one name in two folders: {', '.join(twice)}")
    return sorted(found)


def abstractions(kind, path):
    """The abstractions of a tests/pd row: every other `.pd` of its folder (Pd and pdlang look for an abstraction in
    the patch's own folder), sorted; none for the other kinds."""
    if kind != "pd":
        return []
    d = os.path.dirname(path)
    own = os.path.basename(path)
    return sorted(os.path.join(d, f) for f in os.listdir(os.path.join(HERE, d)) if f.endswith(".pd") and f != own)


def row_text(kind, path):
    """The text of a row's patch and of its abstractions, whose boxes the row creates too."""
    return "".join(open(os.path.join(HERE, p)).read() for p in [path] + abstractions(kind, path))


def uncovered(found, classes):
    """The lowered manifest classes no row of `found` creates, a `_refused_` row aside."""
    used = set()
    for row, kind, path in found:
        if REFUSED not in row:
            used |= set(OBJ.findall(row_text(kind, path)))
    return [c for c, _, _, kind in classes if kind in LOWERED and c not in used]


def generate():
    """-> {path: content} of the text files, {path: target} of the links."""
    classes, incs, shared = manifest()
    calls = shared_callers(shared)
    found = rows()
    missing = uncovered(found, classes)
    if missing:
        sys.exit(f"gen_suite: no row creates the lowered class(es) {', '.join(missing)}")
    files, links = {}, {}
    mk = [
        "# The repository's test patches (tests/pd, tests/signal, tests/lib) as a family of pdlang's compliance suite,",
        "# written by scripts/gen_suite.py from them and manifest.txt (do not edit; run the script again). `make suite`",
        "# runs them (README.md).",
        "",
        f"ORACLE_INC.{FAMILY} := {' '.join(incs)}",
    ]
    dev = ["# The deviations of the cyclone family (pdlang's tests/deviations.tsv has the format), written by "
           "scripts/gen_suite.py: the `_refused_` rows; every other check is exact."]
    for row, kind, path in found:
        used = set(OBJ.findall(row_text(kind, path)))
        items = [f"{setup}={src}" for name, setup, src, _ in classes if name in used]
        # a call left in a comment is none (cycle.c keeps its cybuf calls commented out)
        srcs = [COMMENT.sub("", open(os.path.join(HERE, src)).read()) for name, _, src, _ in classes if name in used]
        needs = [s for s in shared if any(calls[s].search(t) for t in srcs)]
        mk.append("")
        if REFUSED in row:
            mk.append(f"EXT_PATH.{row} := {DESCRIPTORS}")
            mk.append(f"{row}-libpd {row}-pdlang:")
            text, reason = OWN_REFUSALS.get(row, (REFUSAL, REASON))
            mk.append(f"\trefused $@ $^ \"{text}\"")
            for mode in ("libpd", "pdlang"):
                dev.append(f"{row}-{mode}\trefused\t{reason}\tpdlang docs/DESIGN-externals.md")
        else:
            if items:
                mk.append(f"EXT_PATH.{row} := {DESCRIPTORS}")
                mk.append(f"ORACLE_C.{row} := {' '.join(items)}")
            if needs:
                mk.append(f"ORACLE_SHARED.{row} := {' '.join(needs)}")
            if kind == "lib":
                mk.append(f"EXT_LIB.{row} := 1")
            mk.append(f"{row}-libpd {row}-pdlang: golden/libpd{'-c' if items else ''}/{row}.out")
            mk.append("\texact $@ $^")
            mk.append("\ttrace $@ $^")
        links[os.path.join(PATCHES, row + ".pd")] = os.path.relpath(path, PATCHES)
        for a in abstractions(kind, path):
            link = os.path.join(PATCHES, os.path.basename(a))
            if link in links:
                sys.exit(f"gen_suite: {a}: an abstraction of this name is already linked into {PATCHES}")
            links[link] = os.path.relpath(a, PATCHES)
        ev = os.path.join(HERE, os.path.dirname(path), row + ".events.txt")
        if kind == "pd" and os.path.isfile(ev):
            text = events(ev)
            if text:
                files[os.path.join(PATCHES, row + ".events")] = text
    files[CASES] = "\n".join(mk) + "\n"
    files[DEVIATIONS] = "\n".join(dev) + "\n"
    return files, links


def self_test():
    """The coverage rule: with every row it names nothing; without the rows that alone create a class, it names that
    class. Exit 1 on a failure."""
    classes, _, _ = manifest()
    found = rows()
    if uncovered(found, classes):
        sys.exit(f"gen_suite self-test: the rows leave {uncovered(found, classes)} uncovered")
    creators = {}
    for row, kind, path in found:
        if REFUSED not in row:
            for c in set(OBJ.findall(row_text(kind, path))):
                creators.setdefault(c, []).append(row)
    n = 0
    for c, _, _, kind in classes:
        if kind not in LOWERED:
            continue
        left = [r for r in found if r[0] not in creators[c]]
        got = uncovered(left, classes)
        if c not in got:
            sys.exit(f"gen_suite self-test: without the rows {creators[c]} the rule names {got}, not {c}")
        n += 1
    print(f"gen_suite self-test: PASS (without the rows that create it, each of the {n} lowered classes is named)")


def main():
    args = sys.argv[1:]
    if args not in ([], ["--check"], ["--self-test"]):
        sys.exit("usage: gen_suite.py [--check | --self-test]")
    if args == ["--self-test"]:
        self_test()
        return
    check = args == ["--check"]
    files, links = generate()
    bad = []
    have = set()
    for d in (os.path.join(HERE, SUITE, "cases"), os.path.join(HERE, PATCHES)):
        if os.path.isdir(d):
            have |= {os.path.relpath(os.path.join(d, f), HERE) for f in os.listdir(d)}
    if os.path.lexists(os.path.join(HERE, DEVIATIONS)):
        have.add(DEVIATIONS)
    for p in sorted(have - set(files) - set(links)):
        bad.append(f"{p}: not written by the script")
        if not check:
            os.remove(os.path.join(HERE, p))
    for p, text in sorted(files.items()):
        full = os.path.join(HERE, p)
        same = os.path.isfile(full) and not os.path.islink(full) and open(full).read() == text
        if not same:
            bad.append(f"{p}: differs")
            if not check:
                os.makedirs(os.path.dirname(full), exist_ok=True)
                with open(full, "w") as f:
                    f.write(text)
    for p, target in sorted(links.items()):
        full = os.path.join(HERE, p)
        if not (os.path.islink(full) and os.readlink(full) == target):
            bad.append(f"{p}: not the link to {target}")
            if not check:
                os.makedirs(os.path.dirname(full), exist_ok=True)
                if os.path.lexists(full):
                    os.remove(full)
                os.symlink(target, full)
    n = sum(1 for p in files if p.endswith(".events"))
    nrows = len(rows())
    if check:
        for b in bad:
            print(f"check-suite: {b}")
        print(f"check-suite: {'FAIL' if bad else 'PASS'} ({nrows} rows, {len(links) - nrows} abstractions, {n} event "
              f"files, {len(bad)} files differ from scripts/gen_suite.py's; every lowered class in a row)")
        sys.exit(1 if bad else 0)
    print(f"gen_suite: {nrows} rows, {len(links) - nrows} abstractions, {n} event files; {len(bad)} files written")


if __name__ == "__main__":
    main()
