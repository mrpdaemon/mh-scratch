#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo "usage: upper.sh <file>" >&2
  exit 2
fi

tr '[:lower:]' '[:upper:]' < "$1"
