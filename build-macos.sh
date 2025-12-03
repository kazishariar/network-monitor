#!/bin/bash
# Build script for network-monitor on macOS
# This script installs the necessary homebrew dependencies and builds the project

set -e

echo "==> Checking for Homebrew..."
if ! command -v brew &> /dev/null; then
    echo "Homebrew not found. Please install Homebrew first: https://brew.sh/"
    exit 1
fi

echo "==> Installing GTK4 and libadwaita via Homebrew..."
echo "Note: This may take a few minutes..."

# Install GTK4 and dependencies
brew install gtk4 libadwaita

echo ""
echo "==> Setting up PKG_CONFIG_PATH..."

# Detect Homebrew prefix (Apple Silicon vs Intel)
if [[ "$(uname -m)" == "arm64" ]]; then
    BREW_PREFIX="/opt/homebrew"
else
    BREW_PREFIX="/usr/local"
fi

# Set PKG_CONFIG_PATH to find GTK4 libraries
export PKG_CONFIG_PATH="$BREW_PREFIX/opt/gtk4/lib/pkgconfig:$BREW_PREFIX/opt/libadwaita/lib/pkgconfig:$PKG_CONFIG_PATH"

echo "PKG_CONFIG_PATH=$PKG_CONFIG_PATH"
echo ""
echo "==> Building network-monitor..."

# Build the project
cargo build --release

echo ""
echo "==> Build complete!"
echo "Run the application with: ./target/release/network-monitor"
echo ""
echo "Note: Add the following to your ~/.zshrc or ~/.bashrc to make PKG_CONFIG_PATH permanent:"
echo "  export PKG_CONFIG_PATH=\"$BREW_PREFIX/opt/gtk4/lib/pkgconfig:$BREW_PREFIX/opt/libadwaita/lib/pkgconfig:\$PKG_CONFIG_PATH\""
