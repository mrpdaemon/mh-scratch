#!/usr/bin/env bash
set -euo pipefail

upper_sh="$(dirname "${BASH_SOURCE[0]}")/upper.sh"
fixture=$(mktemp)
out=$(mktemp)
err=$(mktemp)
trap 'rm -f "$fixture" "$out" "$err"' EXIT
printf 'Hello, World 42\nfoo BAR\n' > "$fixture"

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

status=0
"$upper_sh" "$fixture" > "$out" 2> "$err" || status=$?
check "upper case: exit status" 0 "$status"
# The trailing "." keeps $(...) from stripping the final newlines.
check "upper case: stdout" $'HELLO, WORLD 42\nFOO BAR\n.' "$(cat "$out"; echo .)"
check "upper case: stderr" "" "$(< "$err")"

check_usage_error() {
  local name=$1 status=0
  shift
  "$upper_sh" "$@" > "$out" 2> "$err" || status=$?
  check "$name: exit status" 2 "$status"
  check "$name: stdout" "" "$(< "$out")"
  check "$name: stderr" "usage: upper.sh <file>" "$(< "$err")"
}

check_usage_error "no argument"
check_usage_error "two arguments" "$fixture" "$fixture"

exit "$failed"
