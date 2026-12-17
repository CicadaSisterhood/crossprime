#!/usr/bin/env bash
# Rebuild 006a/b, 007a, 008a and 009 without changing the historical imports.
set -euo pipefail
cd "$(dirname "$0")/.."
env_root=${LEAN_ENV_ROOT:-"$HOME/Research/Lean-v4.29.0"}
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
mkdir -p "$build/Crossprime/Exploration" "$build/Crossprime/Converse"
export LEAN_PATH="$build:$(printf '%s:' "$env_root"/.lake/packages/*/.lake/build/lib/lean)"
lean --version
for module in Factorization Statement SqrtTwo PrimeTwo Normalization Refutation \
    Exploration/Orbit Converse/{Integers,Hydra,Two,Three,Binary,Norms,Limit,Conclusion}; do
  lean -DwarningAsError=true -o "$build/Crossprime/$module.olean" "Crossprime/$module.lean"
done
lean -DwarningAsError=true checks/Task009.lean
