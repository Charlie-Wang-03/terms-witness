#!/usr/bin/env bash
set -euo pipefail

tool_cache="${XDG_CACHE_HOME:-$HOME/.cache}/termswitness-tools"
install_parent="${XDG_DATA_HOME:-$HOME/.local/share}/termswitness"
target="$install_parent/lean-4.36.0-linux"
archive="$tool_cache/lean-4.36.0-linux.zip"
expected=92a996be487b48e1c2f2985be6b150490475c94d02f5a5e26665a9dab780902a

mkdir -p "$tool_cache" "$install_parent"
if [[ ! -f "$archive" ]]; then
  curl -fL --retry 3 --progress-bar -o "$archive" \
    https://github.com/leanprover/lean4/releases/download/v4.36.0/lean-4.36.0-linux.zip
fi
printf '%s  %s\n' "$expected" "$archive" | sha256sum -c -
if [[ ! -d "$target" ]]; then
  unzip -q "$archive" -d "$install_parent"
fi
"$target/bin/lean" --version
"$target/bin/lake" --version
