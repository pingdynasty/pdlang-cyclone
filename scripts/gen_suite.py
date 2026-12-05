#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
"""gen_suite.py [--check]: the tests/pd rows as a family of pdlang's compliance suite (pdlang's tests/README.md,
"Running another repository's rows"), written from tests/pd/ and manifest.txt into tests/suite/:

- tests/suite/cases/cyclone.mk: for each row `<row>` (tests/pd/<row>/<row>.pd), the rows `<row>-libpd` and
  `<row>-pdlang`, checks `exact` and `trace` (each row holds `inf` in both modes, tests/baselines/), against the
  golden of the linked-C oracle, golden/libpd-c/<row>.out: the row's `ORACLE_C.<row>` argument names the setup and
  source of each manifest class the row creates (an `#X obj` box whose class is the manifest's class name, as
  pdlang's ci/run.sh `cyclone_ext_setups` lists them), so vanilla Pd renders the golden with the real external, and
  its `EXT_PATH.<row>` argument names descriptors/, the classes' descriptors pdlang builds it with. The family's
  `ORACLE_INC.cyclone` argument is the manifest's include folders. A row that creates no manifest class has neither
  argument and is judged against libpd's own golden, golden/libpd/<row>.out.
- tests/suite/patches/cyclone/<row>.pd: a relative link to tests/pd/<row>/<row>.pd (the file pdlang's `pd_leg_run`
  reads stays where it is), and <row>.events, the row's host events (tests/pd/<row>/<row>.events.txt, plibpd's
  `send <name> 0 [<value>]` lines between `process 512` blocks) in the suite's form (pdlang's tests/events.h):
  `<frame> float <name> <value>` or `<frame> bang <name>`, the frame 512 times the blocks before it.
- tests/suite/deviations.tsv: no line (every check is exact).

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
ROWS = os.path.join("tests", "pd")
DESCRIPTORS = "descriptors"
HOST = 512
OBJ = re.compile(r"^#X obj -?[0-9]+ -?[0-9]+ ([^ ;]+)", re.M)


def manifest():
    """-> ([(class, setup, source)] in the file's order, [include folder])."""
    classes, incs = [], []
    for line in open(os.path.join(HERE, "manifest.txt")):
        if line.lstrip().startswith("#") or not line.strip():
            continue
        if "|" in line:
            f = [c.strip() for c in line.split("|")]
            classes.append((f[0], f[1], f[2]))
        elif line.split()[0] == "include":
            incs.append(line.split()[1])
    return classes, incs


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


def generate():
    """-> {path: content} of the text files, {path: target} of the links."""
    classes, incs = manifest()
    rows = sorted(d for d in os.listdir(os.path.join(HERE, ROWS))
                  if os.path.isfile(os.path.join(HERE, ROWS, d, d + ".pd")))
    files, links = {}, {}
    mk = [
        "# The tests/pd rows as a family of pdlang's compliance suite, written by scripts/gen_suite.py from tests/pd/ and",
        "# manifest.txt (do not edit; run the script again). `make suite` runs them (README.md).",
        "",
        f"ORACLE_INC.{FAMILY} := {' '.join(incs)}",
    ]
    for row in rows:
        stem = os.path.join(ROWS, row, row)
        used = set(OBJ.findall(open(os.path.join(HERE, stem + ".pd")).read()))
        items = [f"{setup}={src}" for name, setup, src in classes if name in used]
        mk.append("")
        if items:
            mk.append(f"EXT_PATH.{row} := {DESCRIPTORS}")
            mk.append(f"ORACLE_C.{row} := {' '.join(items)}")
        mk.append(f"{row}-libpd {row}-pdlang: golden/libpd{'-c' if items else ''}/{row}.out")
        mk.append("\texact $@ $^")
        mk.append("\ttrace $@ $^")
        links[os.path.join(PATCHES, row + ".pd")] = os.path.relpath(stem + ".pd", PATCHES)
        if os.path.isfile(os.path.join(HERE, stem + ".events.txt")):
            text = events(os.path.join(HERE, stem + ".events.txt"))
            if text:
                files[os.path.join(PATCHES, row + ".events")] = text
    files[CASES] = "\n".join(mk) + "\n"
    files[DEVIATIONS] = ("# The deviations of the cyclone family (pdlang's tests/deviations.tsv has the format): none, every "
                         "check is exact.\n")
    return files, links


def main():
    check = sys.argv[1:] == ["--check"]
    if sys.argv[1:] not in ([], ["--check"]):
        sys.exit("usage: gen_suite.py [--check]")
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
    if check:
        for b in bad:
            print(f"check-suite: {b}")
        print(f"check-suite: {'FAIL' if bad else 'PASS'} ({len(links)} rows, {n} event files, "
              f"{len(bad)} files differ from scripts/gen_suite.py's)")
        sys.exit(1 if bad else 0)
    print(f"gen_suite: {len(links)} rows, {n} event files; {len(bad)} files written")


if __name__ == "__main__":
    main()
