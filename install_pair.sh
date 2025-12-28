#!/bin/bash

# Script to add the 'pair' command to .bashrc file
# This script appends the pair function to the end of $HOME/.bashrc

BASHRC_FILE="$HOME/.bashrc"
PAIR_COMMAND='
# pair command - Connect to predefined remote machines
pair() {
    case "$1" in
        m1)
            ssh polymedia@192.168.8.158 || return
            ;;
        hbh)
            ssh pramogos@192.168.8.167 || return
            ;;
    esac
}'

# Check if .bashrc exists
if [ ! -f "$BASHRC_FILE" ]; then
    echo "Error: .bashrc file not found at $BASHRC_FILE"
    exit 1
fi

# Check if pair command already exists in .bashrc
if grep -q "pair()" "$BASHRC_FILE"; then
    echo "Warning: 'pair' command already exists in .bashrc"
    echo "Skipping installation to avoid duplicates."
    exit 0
fi

# Create backup of .bashrc
BACKUP_FILE="$HOME/.bashrc.backup.$(date +%Y%m%d_%H%M%S)"
cp "$BASHRC_FILE" "$BACKUP_FILE"
echo "Created backup: $BACKUP_FILE"

# Add pair command to .bashrc
echo "$PAIR_COMMAND" >> "$BASHRC_FILE"

echo "Successfully added 'pair' command to .bashrc"
echo "To apply changes immediately, run: source ~/.bashrc"
echo ""
echo "Usage examples:"
echo "  pair m1  - Connect to polymedia@192.168.8.158"
echo "  pair hbh - Connect to pramogos@192.168.8.167"
echo ""
echo "Feel free to edit the pair function in .bashrc to add more connections."