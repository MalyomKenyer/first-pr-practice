#!/usr/bin/env bash
set -euo pipefail

SCRIPT="$(dirname "$0")/../greet.sh"
pass=0; fail=0

check() {
  local desc="$1" expected="$2" actual="$3"
  if [ "$actual" = "$expected" ]; then
    echo "  PASS: $desc"
    pass=$((pass + 1))
  else
    echo "  FAIL: $desc"
    echo "        expected: $expected"
    echo "        got:      $actual"
    fail=$((fail + 1))
  fi
}

check "default name"   "Hello, World!" "$(bash "$SCRIPT")"
check "custom name"    "Hello, Adam!"  "$(bash "$SCRIPT" Adam)"
check "spaces in name" "Hello, Ada Lovelace!" "$(bash "$SCRIPT" "Ada Lovelace")"

echo ""
echo "Results: $pass passed, $fail failed"
[ "$fail" -eq 0 ]
