#!/usr/bin/env bash
# Run from any working directory. Do not refresh checked-in evidence.
set -euo pipefail
cd "$(dirname "$0")"
(cd ../.. && sha256sum -c investigations/siegel-odwyer-refutation/SHA256SUMS)
for pdf in sources/*.pdf; do
  if [[ -f "$pdf" ]]; then
    (cd sources && sha256sum --ignore-missing -c SHA256SUMS)
    break
  fi
done
out=$(mktemp -d)
trap 'rm -rf -- "$out"' EXIT
python3 experiments/check.py > "$out/experiment"
diff -u experiments/output.txt "$out/experiment"
python3 experiments/scalar.py > "$out/scalar"
diff -u experiments/scalar.txt "$out/scalar"
python3 experiments/ledger.py --check
bash lean/check.sh > "$out/lean" || { cat "$out/lean"; exit 1; }
diff -u lean/output.txt "$out/lean"
test "$(grep -c 'depends on axioms' "$out/lean")" = 54
echo 'Experiments and Lean transcript reproduced. 54 axiom reports.'
