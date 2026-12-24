# pdlang-cyclone

The [cyclone](https://github.com/porres/pd-cyclone) externals of Pure Data packaged for
[pdlang](../pdlang), the compiler of Pd patches to native, wasm32 and Cortex-M code: the classes' C
sources (vendored verbatim from pd-cyclone at 9bc7fd1), the descriptor of each class that pdlang reads
at compile time, a Makefile that regenerates the descriptors and builds the library for each target,
and the tests pdlang runs them through.

A patch that uses a class of this library is compiled with `--ext-path` pointing at `descriptors/`, and
the object pdlang writes, which carries pdlang's externals runtime, is linked with this library.

## Layout

| Path | What it is |
|---|---|
| `manifest.txt` | The library manifest: one row per class (setup function, source, upstream path, licence, kind, heap cap, the creation-argument vectors the generator probes) and the library-wide values (include directories, cross-target flags, the library's name). Everything specific to this library is here and in this README. |
| `src/` | The vendored C: `src/<class>.c` (signal classes), `src/control/<class>.c` (control classes), `src/shared/` (cyclone's shared headers, and `signal/cybuf.c`, the table lookup of the table readers, a `shared` source the library builds beside the classes). Verbatim copies; never edit them. |
| `descriptors/` | `<class>.desc` for each class: what pdlang knows of a class (its lets, methods, sizes, heap). Written by `make descriptors`, committed. |
| `PROVENANCE`, `licenses/` | One line per vendored file (path, upstream path, commit, sha256, licence), and cyclone's licence. |
| `tests/signal/` | Probe patches of the classes' signal lets, each wired from ordinary sources into a `dac~`, and of the method calls into them (`p274`: `set`, `clear`, `lo` calls, and a bang or `set` into a class with no method for it, Pd's `no method` post); a `_refused_` one sends a message pdlang does not lower; rows of `tests/suite/`. |
| `tests/pd/<row>/` | Probe rows of the classes' control and signal behaviour, each with its host events (`<row>.events.txt`) when it has any and the abstractions it loads (every other `.pd` of the folder); rows of `tests/suite/`. An earlier probe generator of pdlang's, no longer kept, wrote the `p254` to `p273` rows; `p273a33_scale_classic` (`scale`'s `classic` message, now an ordinary method call), the `p360` rows (`switch~` canvases) and the `p362` rows (`onebang` and `pak`, messages into their proxy inlets), the `p382` rows (the table readers over `#X array` tables) and the `p384` rows (`onebang`'s `symbol` and `anything` slots, a constant name and a run-time one) and the `p386` rows (`listfunnel`'s names sent on as constants, a run-time name, and 64 names, past an outlet's 64 arms; `p386a_listfunnel_mix` is in `tests/lib/`) are written by hand. |
| `tests/suite/` | The `tests/pd`, `tests/signal` and `tests/lib` patches as a family of pdlang's compliance suite, written by `scripts/gen_suite.py` (never edited by hand): `cases/cyclone.mk` (each row's `-libpd` and `-pdlang` rows, `exact` and `trace` against the golden vanilla Pd renders with the row's classes' C linked in, its `ORACLE_C` argument; a `_refused_` probe's `refused`; a `tests/lib` patch's `EXT_LIB` rows), `patches/cyclone/` (a link to each row's `.pd` and its host events in the suite's form) and `deviations.tsv` (each check below exact, with its reason). The script names the patches it leaves out and why, and fails when a class it should test is in no row. `make suite` runs them. |
| `tests/lib/` | Patches whose `-pdlang` rows also derive pdlang's C externals library rows: linked with a library of their classes alone (the object carries the runtime), rendered natively and on wasm32 (bit for bit equal), and linked for the Cortex-M4. |
| `census/`, `docs/EXTERNALS.md` | The census of the library (`census/ext_census.py`: which classes pdlang's externals runtime admits and why, its committed table under `census/testdata/`, its self-test `census/test_ext_census.py`) and the document it writes; `census/test_classes.py` runs each described class through pdlang's externals runtime against values its own source defines. |
| `Makefile`, `scripts/` | The targets below; `scripts/check-provenance.sh` is `make check-provenance`, `scripts/check-parse.sh` `make check-parse`; `scripts/gen_suite.py` writes `tests/suite/` (`make check-suite` holds it to the script); `scripts/import-from-pdlang.sh` records how the copied files came out of pdlang. |
| `LICENSE` | GPL-3.0-or-later, the licence of this repository's own files (the Makefile, the scripts, the manifest, the tests, this README). |

## Licences

The vendored files keep their own licences and notices: every file of `src/` is cyclone's, under the
Standard Improved BSD licence (`licenses/CYCLONE-LICENSE.txt`), except `src/control/listfunnel.c`, which
comes from maxlib (Olaf Matthes) and is GPL-2.0-or-later (the notice in the file). `PROVENANCE` gives each
file's licence. The repository's own files are GPL-3.0-or-later (`LICENSE`).

## Using the library

Build the library for your target, compile the patch with this repository's descriptors, and link (here natively;
`TARGET=wasm32` and `TARGET=arm` build the other two with the flags pdlang's `externals/build.sh` uses for them):

```sh
make lib TARGET=native PDLANG=/path/to/pdlang O=/tmp/cyc         # /tmp/cyc/lib/native/libpdlang_cyclone.a
pdlang -c --ext-path=descriptors my_patch.pd -o my_patch.o
cc -o host host.c my_patch.o /tmp/cyc/lib/native/libpdlang_cyclone.a -lm
```

The object carries pdlang's externals runtime, which the library's classes call: no runtime library is linked. An
object compiled with `-fextrt=external` imports the runtime instead and also links it, after the library:
`sh /path/to/pdlang/externals/build.sh native /tmp/extrt --extrt-only` writes `/tmp/extrt/libpdlang_extrt.a`. pdlang's
`docs/USER-GUIDE.md` ("C externals") describes the host side, and `-emit-header` names the setup
symbols the object needs. pdlang embeds no cyclone class: without `--ext-path` a cyclone box is an
unknown class.

## Make targets

Run them inside pdlang's CI image (`ci/container.sh run ...` from a pdlang checkout, which mounts that
checkout and its scratch), with `PDLANG` the pdlang checkout whose tools they use (the descriptor
generator `tests/tools/ext_descgen.py`, the externals runtime and `m_pd.h`, `externals/build.sh`) and `O` a directory
they may write. They write nothing else, so this repository may be mounted read-only:

| Target | What it does |
|---|---|
| `make descriptors` | Regenerates the descriptor of every manifest class into `$(O)/descriptors` (`ext_descgen.py --manifest`, the bring-your-own path of pdlang's generator). |
| `make check-descriptors` | The same, then `descriptors/` against it byte for byte. |
| `make check-lets` | Creates each class in the image's libpd and compares its inlets and outlets with its descriptor's (`ext_descgen.py --check --manifest`). |
| `make check-parse BIN=<compiler>` | Each descriptor read by the pdlang compiler `BIN` (`scripts/check-parse.sh`): a one-box patch of its class compiled in libpd mode with `--ext-path=descriptors`; FAIL naming each class whose descriptor pdlang refuses as malformed (an `[ext-descriptor]` error), which `check-descriptors` alone passes when the generator writes it. Needs no `PDLANG`. |
| `make lib TARGET=native\|wasm32\|arm` | `$(O)/lib/$(TARGET)/lib<lib>.a`: every manifest class, no runtime (`externals/build.sh --classes`); `$(O)/lib/$(TARGET)/classes.txt` has one `ok` or `fail` line per class. |
| `make check-provenance` | Every file of `src/` and `licenses/` has its `PROVENANCE` line, sha256 and licence. Needs no `PDLANG`. |
| `make check-census` | `docs/EXTERNALS.md` against the census table (`ext_census.py doc --check`) and the census's self-test. |
| `make check-classes` | Each described class through pdlang's externals runtime (`census/test_classes.py`). |
| `make check-suite` | `tests/suite/` against what `scripts/gen_suite.py` writes from `tests/pd/`, `tests/signal/`, `tests/lib/` and the manifest, every class pdlang lowers in a row, and the script's self-test of that rule. Needs no `PDLANG`. |
| `make suite BIN=<compiler>` | The `tests/suite/` rows through pdlang's compliance suite (its `tests/README.md`, "Running another repository's rows"), `BIN` the pdlang compiler they build with; `GOLDEN_CACHE`, `ROWS` and `-j` as that suite takes them. |
| `make check BIN=<compiler>` | All of them, `lib` for the three targets. |

For example, from a pdlang checkout with `SCRATCH_DIR` set (ci/container.sh mounts this repository
read-only at a fixed path when `PDLANG_CYCLONE_SRC` names it; `BIN` a pdlang built in the container,
`ci/container.sh run cargo build`):

```sh
PDLANG_CYCLONE_SRC=$(realpath ../pdlang-cyclone) ci/container.sh run sh -c \
  'make -C "$PDLANG_CYCLONE_SRC" check PDLANG="$PWD" BIN="$PWD/<pdlang>" O="$SCRATCH_DIR/cyc"'
```

The `tests/suite` rows, the same way (`PDLANG_GOLDEN_CACHE` the shared golden cache, `BIN` a pdlang built in
the container):

```sh
PDLANG_CYCLONE_SRC=$(realpath ../pdlang-cyclone) ci/container.sh run sh -c \
  'make -C "$PDLANG_CYCLONE_SRC" suite PDLANG="$PWD" BIN="$PWD/<pdlang>" O="$SCRATCH_DIR/cyc" GOLDEN_CACHE="$PDLANG_GOLDEN_CACHE" -j4'
```

To change a descriptor, edit the manifest (or update a source with its `PROVENANCE` line), run
`make descriptors`, read the difference, and copy `$(O)/descriptors/*.desc` over `descriptors/`.

## How pdlang tests it

pdlang pins the tree of this repository it is tested with in `ci/cyclone.pin` (`git rev-parse HEAD^{tree}`),
and its leg `cyclone-ext` (not part of pdlang's `quick` or `full` gates, which never read this repository)
runs, from a pdlang checkout:

```sh
PDLANG_CYCLONE_SRC="$(realpath ../pdlang-cyclone)" bash ci/gate.sh cyclone-ext
```

It fails when the mount is missing or its files make another tree than the pin; otherwise it runs
`make check` (`BIN` the debug pdlang it builds), checks that the classes fit the pools of pdlang's arm runtime (`tests/arm-pools-known.txt`), and
runs `make suite`: every row of `tests/suite/` in pdlang's `libpd` and `pdlang` modes, exact in audio and print
trace against vanilla Pd running the real external (a `_refused_` probe refused, the deviations in
`tests/suite/deviations.tsv`), every compile with `--ext-path=descriptors` and every external's C taken from
`src/`; the `tests/lib` patches also linked with a library of their classes alone, no runtime library, natively and on
wasm32 bit for bit, and for thumbv7em. A change here therefore moves pdlang's pin in the same change.

## Copying this repository for another library

Nothing in the Makefile or `scripts/check-provenance.sh` names cyclone. For another externals library:

1. Copy `Makefile`, `LICENSE`, `scripts/check-provenance.sh` and the layout.
2. Vendor the sources verbatim under `src/`, the licences under `licenses/`, and write one `PROVENANCE` line
   per file.
3. Write `manifest.txt`: the `library`, `commit`, `include`, `cross-cflags` and `lib` lines, and a row per
   class (pdlang's `docs/DESIGN-externals.md` says which classes the externals runtime can host and what a descriptor
   holds; `ext_descgen.py` refuses a class that calls what the runtime does not define, naming the call).
4. `make descriptors`, read each descriptor, commit them; then `make check`.
5. Add test patches under `tests/signal`, `tests/pd` and `tests/lib` (pdlang's probe rules: its `AGENTS.md`), run
   `scripts/gen_suite.py` (its family name and the rows it holds out are its constants), and a leg like
   `cyclone-ext` with a pin in pdlang.

Replace this README's text with the new library's; `scripts/import-from-pdlang.sh` belongs to this
repository's history only.

---

Written by [ten thousand monkeys](https://tenkm.org).
