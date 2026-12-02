#!/bin/sh
# Usage: tools/bump-version.sh <display-version> "<notes>"
set -eu
if [ "$#" -ne 2 ]; then
  echo 'usage: tools/bump-version.sh <display-version> "<notes>"' >&2
  exit 2
fi
exec python3 "$(dirname "$0")/release.py" "$1" --notes "$2"
