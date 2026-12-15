#!/usr/bin/env bash
set -euo pipefail

# Rust through rustup (in ~/.cargo, not Homebrew). The estante server builds itself with cargo,
# and rustup without a default toolchain makes every cargo call fail.
if ! command -v rustup >/dev/null 2>&1 && [ ! -x "$HOME/.cargo/bin/rustup" ]; then
  echo "[rust] installing rustup..."
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path --default-toolchain stable
fi

RUSTUP="$(command -v rustup || echo "$HOME/.cargo/bin/rustup")"
if ! "$RUSTUP" default >/dev/null 2>&1; then
  echo "[rust] setting stable as the default toolchain..."
  "$RUSTUP" default stable
fi
echo "[rust] $("$RUSTUP" default)"
