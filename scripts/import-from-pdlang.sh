#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# How this repository's copied files were made: the cyclone files of a pdlang tree that still holds them (pdlang at
# 5c188d8b), copied verbatim with `cp -p` into this tree.
#
#   sh scripts/import-from-pdlang.sh <pdlang> <this repo>
#
# It copies the vendored sources (pdlang's externals/src/cyclone/ to src/), cyclone's licence, pdlang's LICENSE (the
# licence of this repository's own files), every descriptor whose `library` line names cyclone, and the test rows of
# pdlang's `externals-pd` leg (harness/testdata/externals-pd/probes/<row>/, to tests/pd/) and `extsig` leg
# (harness/testdata/externals-signal/*.pd, to tests/signal/) whose patches create a class of those descriptors. The
# baselines tests/baselines/ext-pd-<mode>.txt are this header and the lines of pdlang's
# harness/baselines/externals-pd-<mode>.txt that name a copied row. PROVENANCE is this header and pdlang's
# externals/PROVENANCE lines of the copied files with their paths in this tree. manifest.txt, the Makefile and the
# README are written by hand. A library that does not come out of pdlang has no such script.
set -eu
P=$1
C=$2
mkdir -p "$C/src" "$C/licenses" "$C/descriptors" "$C/tests/pd" "$C/tests/signal" "$C/tests/baselines"
for f in $(cd "$P/externals/src/cyclone" && find . -type f | sort); do
  mkdir -p "$(dirname "$C/src/$f")"
  cp -p "$P/externals/src/cyclone/$f" "$C/src/$f"
done
cp -p "$P/externals/licenses/CYCLONE-LICENSE.txt" "$C/licenses/CYCLONE-LICENSE.txt"
cp -p "$P/LICENSE" "$C/LICENSE"
for d in "$P"/externals/descriptors/*.desc; do
  if awk '$1 == "library" { exit ($2 == "cyclone" ? 0 : 1) }' "$d"; then
    cp -p "$d" "$C/descriptors/"
  fi
done
# true when one of the patches creates a class this repository has a descriptor of
uses_library() {
  for cls in $(grep -hoE '^#X obj -?[0-9]+ -?[0-9]+ [^ ;]+' "$@" | awk '{print $5}' | sort -u); do
    [ -f "$C/descriptors/$cls.desc" ] && return 0
  done
  return 1
}
for row in "$P"/harness/testdata/externals-pd/probes/*/; do
  r=$(basename "$row")
  if uses_library "$row"*.pd; then
    mkdir -p "$C/tests/pd/$r"
    cp -p "$row"* "$C/tests/pd/$r/"
  fi
done
for p in "$P"/harness/testdata/externals-signal/*.pd; do
  if uses_library "$p"; then
    cp -p "$p" "$C/tests/signal/"
  fi
done
{
  echo "# One line per vendored file: path in this tree | upstream path | upstream commit | sha256 | licence. Every file is a"
  echo "# verbatim copy; cyclone is pd-cyclone at 9bc7fd16bc3a6f3d31b48c2664e6bbbdfc76a186. \`make check-provenance\` checks it."
  awk -F ' [|] ' '$1 ~ /^externals\/src\/cyclone\// || $1 == "externals/licenses/CYCLONE-LICENSE.txt" {
    sub(/^externals\/src\/cyclone\//, "src/", $1); sub(/^externals\/licenses\//, "licenses/", $1)
    gsub(/externals\/licenses\//, "licenses/", $5)
    print $1 " | " $2 " | " $3 " | " $4 " | " $5
  }' "$P/externals/PROVENANCE"
} > "$C/PROVENANCE"
for mode in libpd pdlang; do
  out="$C/tests/baselines/ext-pd-$mode.txt"
  {
    echo "# The held dB of each row of tests/pd in $mode mode: \`<row> inf|<dB>\`, its audio vs vanilla Pd (libpd 0.56-5) running"
    echo "# the real external, as pdlang's tests/tools/plibpd.py measures it (the worst channel's dB). pdlang's \`cyclone-ext\` leg"
    echo "# fails when a row is below 90 dB, has no line-exact print trace, or is below the dB held here (\`inf\`: not inf)."
    for row in "$C"/tests/pd/*/; do
      awk -v r="$(basename "$row")" '$1 == r' "$P/harness/baselines/externals-pd-$mode.txt"
    done
  } > "$out"
done
