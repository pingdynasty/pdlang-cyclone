# SPDX-License-Identifier: GPL-3.0-or-later
# The externals library's targets. Everything specific to the library is in manifest.txt; this file reads it and calls
# pdlang's own tools, so it is copied unchanged into another library's repository.
#
# Run it inside pdlang's CI image (ci/container.sh), with PDLANG the pdlang checkout whose tools it uses (the descriptor
# generator tests/tools/ext_descgen.py, the externals runtime and the library build externals/build.sh) and O a directory it may write;
# it writes nothing else (the repository may be mounted read-only):
#
#   make descriptors PDLANG=<pdlang> O=<dir>              the descriptors of manifest.txt's classes into $(O)/descriptors
#   make check-descriptors PDLANG=<pdlang> O=<dir>        those, byte for byte against descriptors/
#   make check-lets PDLANG=<pdlang> O=<dir>               each class created in the image's libpd: its lets against its descriptor
#   make check-parse BIN=<compiler> O=<dir>               each descriptor read by the pdlang compiler: a one-box patch of its
#                                                         class compiled with --ext-path=descriptors, FAIL naming a class
#                                                         whose descriptor pdlang refuses as malformed
#   make lib TARGET=native|wasm32|arm PDLANG=<pdlang> O=<dir>
#                                                         $(O)/lib/$(TARGET)/lib<lib>.a, the classes and the manifest's
#                                                         `shared` sources (no runtime)
#   make check-provenance                                 every file of src/ and licenses/ has its PROVENANCE line and sha256
#   make check-suite                                      tests/suite/ is what scripts/gen_suite.py writes (and its self-test)
#   make check-inventory                                  census/inventory.tsv is what census/inventory.py table writes
#                                                         from its committed inputs, and docs/INVENTORY.md what its
#                                                         doc writes (a library with that script)
#   make check PDLANG=<pdlang> BIN=<compiler> O=<dir>     all of them, `lib` for the three targets
#   make suite PDLANG=<pdlang> BIN=<compiler> O=<dir> [GOLDEN_CACHE=<dir>] [ROWS=<patterns>] [-j N]
#                                                         tests/suite/'s rows through pdlang's compliance suite
#
# To change a descriptor: edit manifest.txt (or src/), run `make descriptors`, read the diff and copy
# $(O)/descriptors/*.desc over descriptors/.

PDLANG ?=
O ?=
TARGET ?= native
PYTHON ?= python3
MANIFEST := manifest.txt
TARGETS := native wasm32 arm

# the manifest's header values (manifest.txt has the format)
manifest_key = $(shell awk '$$1 == "$(1)" && !/\|/ { sub(/^[^ ]+ +/, ""); print }' $(MANIFEST))
LIB := $(call manifest_key,lib)
INCLUDES := $(call manifest_key,include)
SHARED := $(call manifest_key,shared)
CROSS_CFLAGS := $(call manifest_key,cross-cflags)

.PHONY: descriptors check-descriptors check-lets check-census check-inventory check-classes check-parse lib lib-all check-provenance check-suite suite check need-pdlang need-o need-bin

need-pdlang:
	@test -n "$(PDLANG)" && test -f "$(PDLANG)/tests/tools/ext_descgen.py" && test -f "$(PDLANG)/externals/build.sh" \
	  || { echo "make: set PDLANG to a pdlang checkout (tests/tools/ext_descgen.py, externals/build.sh), not '$(PDLANG)'" >&2; exit 2; }

need-o:
	@test -n "$(O)" || { echo "make: set O to the directory the targets write (the repository is read-only)" >&2; exit 2; }

need-bin:
	@test -n "$(BIN)" && test -x "$(BIN)" \
	  || { echo "make: set BIN to the pdlang compiler (an executable pdlang), not '$(BIN)'" >&2; exit 2; }

descriptors: need-pdlang need-o
	rm -rf "$(O)/descriptors"
	mkdir -p "$(O)/descriptors"
	SCRATCH_DIR="$(O)/scratch" $(PYTHON) "$(PDLANG)/tests/tools/ext_descgen.py" --manifest "$(CURDIR)/$(MANIFEST)" \
	  --out "$(O)/descriptors" > "$(O)/descriptors.log" 2>&1 || { cat "$(O)/descriptors.log"; exit 1; }
	@echo "descriptors: $$(ls "$(O)/descriptors" | wc -l) written into $(O)/descriptors"

check-descriptors: descriptors
	@diff -r descriptors "$(O)/descriptors" \
	  || { echo "check-descriptors: FAIL (descriptors/ differs from the generator's, above)" >&2; exit 1; }
	@echo "check-descriptors: PASS ($$(ls descriptors | wc -l) descriptors byte for byte as the generator writes them)"

check-lets: need-pdlang need-o
	SCRATCH_DIR="$(O)/scratch" $(PYTHON) "$(PDLANG)/tests/tools/ext_descgen.py" --check --manifest "$(CURDIR)/$(MANIFEST)" \
	  --desc-dir "$(CURDIR)/descriptors" > "$(O)/check-lets.log" 2>&1 || { cat "$(O)/check-lets.log"; exit 1; }
	@echo "check-lets: PASS ($$(grep -c ' ok$$' "$(O)/check-lets.log") classes created in libpd with their descriptors' lets)"

# pdlang reads a descriptor only for a class a box names, so the byte-for-byte check above passes a descriptor the
# generator writes but the compiler refuses; this one compiles each class (scripts/check-parse.sh)
check-parse: need-bin need-o
	@sh scripts/check-parse.sh "$(BIN)" "$(CURDIR)/descriptors" "$(O)/check-parse"

# $(O)/lib/$(TARGET)/classes.in: the manifest's `<class>:<source>` items for externals/build.sh --classes
lib: need-pdlang need-o
	@case "$(TARGET)" in native|wasm32|arm) ;; *) echo "make: TARGET is native, wasm32 or arm, not '$(TARGET)'" >&2; exit 2 ;; esac
	mkdir -p "$(O)/lib/$(TARGET)"
	awk -F '|' '!/^ *#/ && /\|/ { gsub(/ /, "", $$1); gsub(/ /, "", $$3); print $$1 ":" $$3 }' $(MANIFEST) > "$(O)/lib/$(TARGET).classes.in"
	sh "$(PDLANG)/externals/build.sh" $(TARGET) "$(O)/lib/$(TARGET)" --classes "$(O)/lib/$(TARGET).classes.in" \
	  --src "$(CURDIR)" $(foreach i,$(INCLUDES),--inc "$(CURDIR)/$(i)") $(foreach s,$(SHARED),--shared $(s)) --cross-flags "$(CROSS_CFLAGS)" --lib $(LIB) \
	  || { grep '^fail' "$(O)/lib/$(TARGET)/classes.txt"; exit 1; }

lib-all:
	@for t in $(TARGETS); do $(MAKE) --no-print-directory lib TARGET=$$t || exit 1; done

check-provenance:
	@sh scripts/check-provenance.sh

# the census of the library (census/ext_census.py: which classes pdlang's externals runtime admits and why, docs/EXTERNALS.md) and the
# classes run through pdlang's externals runtime against values their own sources define (census/test_classes.py)
check-census: need-pdlang need-o
	PDLANG="$(PDLANG)" $(PYTHON) -I census/ext_census.py doc --check > "$(O)/census-doc.log" 2>&1 || { cat "$(O)/census-doc.log"; exit 1; }
	PDLANG="$(PDLANG)" $(PYTHON) census/test_ext_census.py > "$(O)/census.log" 2>&1 || { grep -v '^PASS' "$(O)/census.log"; exit 1; }
	@echo "check-census: PASS ($$(grep -c '^PASS' "$(O)/census.log") census cases; docs/EXTERNALS.md is the table's)"

# the inventory of the library's classes (census/inventory.py): census/inventory.tsv is what `inventory.py table` writes
# from census/inventory-inputs.tsv (what it read of an ELSE checkout and the generator's log) and manifest.txt,
# docs/INVENTORY.md is what `inventory.py doc` writes from those, and every described row of the table has its manifest
# row and descriptor
check-inventory:
	@$(PYTHON) -I census/inventory.py table --check
	@$(PYTHON) -I census/inventory.py doc --check
	@echo "check-inventory: PASS (census/inventory.tsv is what census/inventory.py table writes, docs/INVENTORY.md what its doc writes)"

check-classes: need-pdlang need-o
	PDLANG="$(PDLANG)" SCRATCH_DIR="$(O)/scratch" $(PYTHON) census/test_classes.py > "$(O)/classes.log" 2>&1 \
	  || { grep -v '^PASS' "$(O)/classes.log"; exit 1; }
	@echo "check-classes: PASS ($$(grep -c '^PASS' "$(O)/classes.log") cases of the classes through the runtime)"

# tests/suite/: the tests/pd, tests/signal and tests/lib patches as a family of pdlang's compliance suite, written by
# scripts/gen_suite.py (run it again after a change to those folders or manifest.txt, and commit its output);
# check-suite holds the files to the script's, every lowered class to a row, and runs the script's self-test of that rule
check-suite:
	@$(PYTHON) -I scripts/gen_suite.py --check
	@$(PYTHON) -I scripts/gen_suite.py --self-test

# the rows of tests/suite/ run by pdlang's suite (pdlang's tests/README.md "Running another repository's rows"): BIN
# the pdlang compiler, the suite's locations pointing into this repository; GOLDEN_CACHE and ROWS as pdlang's suite
# takes them, -j passed on
SUITE_LOCATIONS = CASES_DIR="$(CURDIR)/tests/suite/cases" PATCHES_DIR="$(CURDIR)/tests/suite/patches" \
  DEVIATIONS="$(CURDIR)/tests/suite/deviations.tsv" ROOT_DIR="$(CURDIR)"
suite: need-pdlang need-o
	@test -n "$(BIN)" || { echo "make: set BIN to the pdlang compiler the rows build with" >&2; exit 2; }
	$(MAKE) -C "$(PDLANG)/tests" validate check $(SUITE_LOCATIONS) PDLANG="$(BIN)" BUILD="$(O)/suite/build" \
	  GOLDEN="$(O)/suite/golden" $(if $(GOLDEN_CACHE),GOLDEN_CACHE="$(GOLDEN_CACHE)") $(if $(ROWS),ROWS='$(ROWS)')

# check-census, check-inventory and check-classes run where their scripts are: a library without a census of its own
# has none of them
check: check-provenance check-suite check-descriptors check-lets check-parse $(if $(wildcard census/ext_census.py),check-census) \
  $(if $(wildcard census/inventory.py),check-inventory) $(if $(wildcard census/test_classes.py),check-classes) lib-all
	@echo "check: PASS"
