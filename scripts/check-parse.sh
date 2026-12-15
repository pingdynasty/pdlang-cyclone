#!/bin/sh
# SPDX-License-Identifier: GPL-3.0-or-later
# `make check-parse`: every descriptor of DESC_DIR read by the pdlang compiler BIN. pdlang reads a descriptor only for a
# class a box names, so each class is compiled as a one-box patch (`#X obj 20 20 <class>;`) in libpd mode with
# --ext-path=DESC_DIR; a compile whose output holds `[ext-descriptor]` (pdlang refused the descriptor as malformed) fails
# the check, naming the class. Any other error of a one-box compile (creation arguments the class needs, a shape the
# compiler refuses) is not the descriptor's and is not counted. A class whose name a box cannot hold as written (a `$`,
# `;`, `,`, `\` or a blank) is skipped, said so. Writes only into WORK_DIR.
# Usage: sh scripts/check-parse.sh BIN DESC_DIR WORK_DIR
set -u
[ "$#" = 3 ] || { echo "usage: sh scripts/check-parse.sh BIN DESC_DIR WORK_DIR" >&2; exit 2; }
bin=$1
dir=$2
work=$3
[ -x "$bin" ] || { echo "check-parse: BIN=$bin is not an executable pdlang compiler" >&2; exit 2; }
[ -d "$dir" ] || { echo "check-parse: no descriptor directory $dir" >&2; exit 2; }
mkdir -p "$work" || exit 2
n=0
bad=0
skipped=0
for f in "$dir"/*.desc; do
  [ -e "$f" ] || continue
  c=$(basename "$f" .desc)
  case "$c" in
    *'$'* | *';'* | *','* | *'\'* | *' '* | *'	'*)
      echo "check-parse: skipped $c (a box cannot hold the class name as written)"
      skipped=$((skipped + 1))
      continue
      ;;
  esac
  n=$((n + 1))
  printf '#N canvas 0 0 450 300 12;\n#X obj 20 20 %s;\n' "$c" > "$work/p_one.pd"
  "$bin" -c "$work/p_one.pd" -o "$work/p_one.o" -fcompat=libpd --ext-path="$dir" > "$work/one.log" 2>&1 </dev/null
  if grep -q '\[ext-descriptor\]' "$work/one.log"; then
    bad=$((bad + 1))
    echo "check-parse: FAIL $c: $(grep -m1 '\[ext-descriptor\]' "$work/one.log" | sed 's/^.*: error: //')" >&2
  fi
done
[ "$n" -gt 0 ] || { echo "check-parse: FAIL (no descriptor in $dir)" >&2; exit 1; }
if [ "$bad" -gt 0 ]; then
  echo "check-parse: FAIL ($bad of $n descriptors refused by pdlang as malformed, above)" >&2
  exit 1
fi
echo "check-parse: PASS ($n descriptors parsed by pdlang, each in a one-box patch of its class; $skipped skipped)"
