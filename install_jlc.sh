#!/bin/bash

# Script to add the 'jlc' command to .bashrc file
# This script appends the jlc function to the end of $HOME/.bashrc

BASHRC_FILE="$HOME/.bashrc"
JLC_COMMAND='
# jlc command - Get component files from LCSC.com using jlc2kicadlib
jlc() {
  if [ -z "$1" ]; then
    echo "Usage: jlc <JLC_code> [extra args...]"; return 1
  fi
  local code="$1"; shift
  JLC2KiCadLib "$code" -dir "$code" "$@"
}'

# Check if .bashrc exists
if [ ! -f "$BASHRC_FILE" ]; then
    echo "Error: .bashrc file not found at $BASHRC_FILE"
    exit 1
fi

# Check if jlc command already exists in .bashrc
if grep -q "jlc()" "$BASHRC_FILE"; then
    echo "Warning: 'jlc' command already exists in .bashrc"
    echo "Skipping installation to avoid duplicates."
    exit 0
fi

# Check if jlc2kicadlib is installed
if ! command -v JLC2KiCadLib &> /dev/null; then
    echo "Warning: jlc2kicadlib is not installed."
    echo "To install it, run: pip3 install jlc2kicadlib"
    echo ""
    read -p "Do you want to continue installing the jlc command anyway? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Installation cancelled."
        exit 0
    fi
fi

# Create backup of .bashrc
BACKUP_FILE="$HOME/.bashrc.backup.$(date +%Y%m%d_%H%M%S)"
cp "$BASHRC_FILE" "$BACKUP_FILE"
echo "Created backup: $BACKUP_FILE"

# Add jlc command to .bashrc
echo "$JLC_COMMAND" >> "$BASHRC_FILE"

echo "Successfully added 'jlc' command to .bashrc"
echo "To apply changes immediately, run: source ~/.bashrc"
echo ""
echo "Usage example: jlc C283470"
echo "This creates a directory with the component code and downloads symbol, footprint, and 3D model files."
echo ""
if ! command -v JLC2KiCadLib &> /dev/null; then
    echo "Remember to install jlc2kicadlib: pip3 install jlc2kicadlib"
fi