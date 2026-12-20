#!/usr/bin/env bash
# Build the Nikola site into ./output
#
# Usage:
#   ./build.sh          incremental build
#   ./build.sh --clean  wipe output/ and cache/ first, then rebuild everything
#   ./build.sh --serve  build, then serve locally and open the browser

set -euo pipefail

# Always run from the site directory (where conf.py lives), wherever the script is called from.
cd "$(dirname "$(readlink -f "$0")")"

clean=false
serve=false
for arg in "$@"; do
  case "$arg" in
    --clean) clean=true ;;
    --serve) serve=true ;;
    -h|--help) sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
    *) echo "Unknown option: $arg (see --help)" >&2; exit 1 ;;
  esac
done

if ! command -v uv >/dev/null 2>&1; then
  echo "error: uv is not installed (https://docs.astral.sh/uv/)" >&2
  exit 1
fi

if $clean; then
  echo "==> Cleaning output/ and cache/"
  rm -rf output cache
fi

echo "==> Building site"
uv run nikola build

echo "==> Done: $(pwd)/output"

if $serve; then
  echo "==> Serving on http://localhost:8000 (Ctrl+C to stop)"
  uv run nikola serve -b
fi
