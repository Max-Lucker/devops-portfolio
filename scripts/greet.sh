#!/usr/bin/env bash

set -euo pipefail


greet() {
  local name="$1"
  local times="${2:-1}"
  for i in $(seq 1 "$times"); do
    echo "Hello, $name! ($i)"
  done
}

greet "${1:-world}" "${2:-1}"
