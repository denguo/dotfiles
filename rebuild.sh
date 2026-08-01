#!/usr/bin/env bash
set -euo pipefail
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
ln -sfn "$DIR" ~/.dotfiles
DARWIN_REBUILD_BIN="$(command -v darwin-rebuild)"
exec sudo "$DARWIN_REBUILD_BIN" switch --flake ~/.dotfiles#macbook-air-4
