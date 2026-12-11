#!/usr/bin/env bash
set -euo pipefail

if [[ $# -ne 1 ]]; then
  echo 'usage: run_wsl_gate.sh /mnt/<drive>/.../clean-checkout' >&2
  exit 2
fi
checkout=$(realpath "$1")
script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
lean_bin="${XDG_DATA_HOME:-$HOME/.local/share}/termswitness/lean-4.36.0-linux/bin"
export PATH="$lean_bin:$HOME/.local/bin:$PATH"

test -d "$checkout/.git"
lean --version
lake --version
uv --version
python3 --version
cd "$checkout"
uv sync --frozen
python3 "$script_dir/clean_gate.py" "$checkout" --require-no-private-cache
