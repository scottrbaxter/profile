#!/usr/bin/env bash
# Setup neovim config symlinks for LazyVim

set -e

if [[ -z "$PROFILE_PATH" ]]; then
    echo "Error: PROFILE_PATH environment variable is not set"
    echo "Set it to your profile directory, e.g.: export PROFILE_PATH=~/development/profile"
    exit 1
fi

echo "Setting up neovim LazyVim config..."

NVIM_CONFIG="$HOME/.config/nvim"

# Remove existing config directory or symlinks to avoid nested symlink issues
if [[ -d "$NVIM_CONFIG" && ! -L "$NVIM_CONFIG" ]]; then
    echo "Removing existing neovim config directory..."
    rm -rf "$NVIM_CONFIG"
fi

# Create fresh config directory
mkdir -p "$NVIM_CONFIG"

# Create symlinks
ln -sf "$PROFILE_PATH/nvim/init.lua" "$NVIM_CONFIG/init.lua"
ln -sf "$PROFILE_PATH/nvim/lua" "$NVIM_CONFIG/lua"
ln -sf "$PROFILE_PATH/nvim/colors" "$NVIM_CONFIG/colors"

echo "✓ Neovim config linked successfully"
echo ""
echo "On first launch, lazy.nvim will bootstrap itself and install plugins automatically."