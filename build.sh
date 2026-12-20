#!/usr/bin/env bash
# Install dependencies with pip and build the Nikola site into ./output
# (used as the Render build command)

set -euo pipefail

# Always run from the site directory (where conf.py lives), wherever the script is called from.
cd "$(dirname "$(readlink -f "$0")")"

echo "==> Building site"
nikola build

echo "==> Done: $(pwd)/output"
