#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 || $1 == -* ]]; then
  echo "usage: wc.sh <file>" >&2
  exit 2
fi

wc -l < "$1"
