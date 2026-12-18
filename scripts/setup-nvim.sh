#!/usr/bin/env bash
# Setup neovim config symlinks for LazyVim

set -e

if [[ -z "$PROFILE_PATH" ]]; then
    echo "Error: PROFILE_PATH environment variable is not set"
    echo "Set it to your profile directory, e.g.: export PROFILE_PATH=~/development/profile"
    exit 1
fi

echo "Setting up neovim LazyVim config..."

mkdir -p ~/.config/nvim
ln -sf "$PROFILE_PATH/nvim/init.lua" ~/.config/nvim/init.lua
ln -sf "$PROFILE_PATH/nvim/lua" ~/.config/nvim/lua
ln -sf "$PROFILE_PATH/nvim/colors" ~/.config/nvim/colors

echo "✓ Neovim config linked successfully"
echo ""
echo "On first launch, lazy.nvim will bootstrap itself and install plugins automatically."