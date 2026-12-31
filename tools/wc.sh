#!/usr/bin/env bash
set -euo pipefail

count=-l
if [[ ${1-} == -w ]]; then
  count=-w
  shift
fi

if [[ $# -ne 1 || $1 == -* ]]; then
  echo "usage: wc.sh [-w] <file>" >&2
  exit 2
fi

wc "$count" < "$1"
