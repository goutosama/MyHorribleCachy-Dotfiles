#!/usr/bin/env bash

set -e

DOTFILES="$HOME/dotfiles"

stow \
  --dir="$DOTFILES" \
  --target="$HOME" \
  --restow \
  .
