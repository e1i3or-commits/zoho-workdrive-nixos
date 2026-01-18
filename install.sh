#!/usr/bin/env bash
# Quick install script for Zoho WorkDrive launcher on NixOS
# Run this AFTER installing Zoho WorkDrive TrueSync and configuring NixOS

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing Zoho WorkDrive launcher for NixOS..."

# Create directories
mkdir -p ~/.local/bin
mkdir -p ~/.local/share/applications

# Copy launcher script
cp "$SCRIPT_DIR/zoho-workdrive" ~/.local/bin/
chmod +x ~/.local/bin/zoho-workdrive

# Create desktop entry with correct home path
sed "s|\$HOME|$HOME|g" "$SCRIPT_DIR/zoho-workdrive.desktop" > ~/.local/share/applications/zoho-workdrive.desktop

echo ""
echo "Installation complete!"
echo ""
echo "Make sure you have:"
echo "  1. Added the nix-ld configuration to your configuration.nix"
echo "  2. Run 'sudo nixos-rebuild switch'"
echo "  3. Added 'xwayland-satellite' to your compositor startup"
echo ""
echo "Then run: zoho-workdrive"
