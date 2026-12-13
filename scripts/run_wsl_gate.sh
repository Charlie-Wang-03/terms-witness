#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo 'usage: run_wsl_gate.sh /mnt/<drive>/.../clean-checkout' >&2
  exit 2
fi
checkout=$(realpath "$1")
lean_bin="${XDG_DATA_HOME:-$HOME/.local/share}/lean4terms/lean-4.36.0-linux/bin"
if [[ ! -x "$lean_bin/lean" ]]; then
  lean_bin="${XDG_DATA_HOME:-$HOME/.local/share}/termswitness/lean-4.36.0-linux/bin"
fi
export PATH="$lean_bin:$HOME/.local/bin:$PATH"

test -e "$checkout/.git"
lean --version
lake --version
uv --version
python3 --version
cd "$checkout"
uv sync --frozen
python3 "$checkout/scripts/clean_gate.py" "$checkout" --require-no-private-cache
