#!/usr/bin/env bash
set -euo pipefail

wc_sh="$(dirname "${BASH_SOURCE[0]}")/wc.sh"
fixture=$(mktemp)
trap 'rm -f "$fixture"' EXIT
printf 'one two\nthree   four five\n  six seven\n' > "$fixture"

failed=0

check() {
  local name=$1 want=$2 got=$3
  if [[ $got == "$want" ]]; then
    echo "ok   $name"
  else
    echo "FAIL $name: want '$want', got '$got'"
    failed=1
  fi
}

check "line count" 3 "$("$wc_sh" "$fixture" 2>&1)"
check "word count" 7 "$("$wc_sh" -w "$fixture" 2>&1)"

if "$wc_sh" 2> /dev/null; then
  echo "FAIL no argument: want a non-zero exit, got 0"
  failed=1
else
  echo "ok   no argument"
fi

exit "$failed"
