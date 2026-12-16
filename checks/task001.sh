#!/usr/bin/env bash
# Use the existing Lean environment without modifying its packages.
set -euo pipefail
cd "$(dirname "$0")/.."
env_root=${LEAN_ENV_ROOT:-"$HOME/Research/Lean-v4.29.0"}
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
mkdir "$build/Crossprime"
export LEAN_PATH="$build:$(printf '%s:' "$env_root"/.lake/packages/*/.lake/build/lib/lean)"
lean --version
for module in Factorization Statement SqrtTwo PrimeTwo Normalization Refutation; do
  lean -DwarningAsError=true -o "$build/Crossprime/$module.olean" "Crossprime/$module.lean"
done
lean -DwarningAsError=true -o "$build/Crossprime.olean" Crossprime.lean
lean -DwarningAsError=true checks/Task001.lean
