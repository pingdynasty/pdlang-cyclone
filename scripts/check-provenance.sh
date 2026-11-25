#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# `make check-provenance`: every line of PROVENANCE (`path | upstream path | upstream commit | sha256 | licence`) names a
# file of this tree whose sha256 is the one listed and a licence; a licence file a line names in parentheses exists; and
# every file under src/ and licenses/ has a line (a vendored file without its provenance is an error). Run from the
# repository's root; it writes nothing.
set -eu
[ -f PROVENANCE ] || { echo "check-provenance: no PROVENANCE in $(pwd)" >&2; exit 1; }
bad=0
n=0
listed=" "
while IFS= read -r line; do
  case "$line" in '#'* | '') continue ;; esac
  path=$(printf '%s\n' "$line" | awk -F ' [|] ' '{print $1}')
  sum=$(printf '%s\n' "$line" | awk -F ' [|] ' '{print $4}')
  licence=$(printf '%s\n' "$line" | awk -F ' [|] ' 'NF == 5 {print $5}')
  n=$((n + 1))
  listed="$listed$path "
  if [ -z "$licence" ]; then
    echo "check-provenance: $path: the line has no five ' | '-separated fields" >&2
    bad=$((bad + 1))
    continue
  fi
  if [ ! -f "$path" ]; then
    echo "check-provenance: $path: listed, not in the tree" >&2
    bad=$((bad + 1))
    continue
  fi
  got=$(sha256sum "$path" | awk '{print $1}')
  if [ "$got" != "$sum" ]; then
    echo "check-provenance: $path: sha256 $got, PROVENANCE lists $sum" >&2
    bad=$((bad + 1))
  fi
  file=$(printf '%s\n' "$licence" | sed -n 's/.*(\([^ ;)]*\.txt\).*/\1/p')
  if [ -n "$file" ] && [ ! -f "$file" ]; then
    echo "check-provenance: $path: its licence file $file is not in the tree" >&2
    bad=$((bad + 1))
  fi
done < PROVENANCE
for f in $(find src licenses -type f | sort); do
  case "$listed" in
  *" $f "*) ;;
  *)
    echo "check-provenance: $f: no PROVENANCE line" >&2
    bad=$((bad + 1))
    ;;
  esac
done
if [ "$bad" -gt 0 ]; then
  echo "check-provenance: FAIL ($bad problems in $n lines)" >&2
  exit 1
fi
echo "check-provenance: PASS ($n files, each with its sha256 and licence; every file of src/ and licenses/ listed)"
