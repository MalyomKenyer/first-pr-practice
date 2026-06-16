#!/usr/bin/env bash
# Print a friendly greeting.
# Usage: ./greet.sh [name]

set -euo pipefail

name="${1:-World}"
echo "Hello, ${name}!"
