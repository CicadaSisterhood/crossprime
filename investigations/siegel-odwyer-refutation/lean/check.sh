#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
env_root=${LEAN_ENV_ROOT:-"$HOME/Research/Lean-v4.29.0"}
lean --version
lean --version | grep -q 98dc76e3c0a9b856c9b98726b713fb04fab16740
rev=$(git -C "$env_root/.lake/packages/mathlib" rev-parse HEAD)
echo "Mathlib $rev"
test "$rev" = 8a178386ffc0f5fef0b77738bb5449d50efeea95
build=$(mktemp -d)
trap 'rm -rf -- "$build"' EXIT
export LEAN_PATH="$build:$(printf '%s:' "$env_root"/.lake/packages/*/.lake/build/lib/lean)"
for m in Runs Binary Gaussian GaussianField GaussianMap GaussianArch GaussianLocal GaussianRefutation GaussianTwo Audit; do
  echo "Checking $m.lean"
  lean -DwarningAsError=true -o "$build/$m.olean" "$m.lean"
done
