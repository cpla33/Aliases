#!/bin/bash

# Script to add the 'jump' command to .bashrc file
# This script appends the jump function to the end of $HOME/.bashrc

BASHRC_FILE="$HOME/.bashrc"
JUMP_COMMAND='
# jump command - Fast redirection between predefined directories
jump() {
    case "$1" in
        kivy)
            cd /media/cpla/Storage/WORK/KivyApp || return
            ;;
        app1)
            cd /media/cpla/Storage/WORK/App1 || return
            ;;
    esac
}'

# Check if .bashrc exists
if [ ! -f "$BASHRC_FILE" ]; then
    echo "Error: .bashrc file not found at $BASHRC_FILE"
    exit 1
fi

# Check if jump command already exists in .bashrc
if grep -q "jump()" "$BASHRC_FILE"; then
    echo "Warning: 'jump' command already exists in .bashrc"
    echo "Skipping installation to avoid duplicates."
    exit 0
fi

# Create backup of .bashrc
BACKUP_FILE="$HOME/.bashrc.backup.$(date +%Y%m%d_%H%M%S)"
cp "$BASHRC_FILE" "$BACKUP_FILE"
echo "Created backup: $BACKUP_FILE"

# Add jump command to .bashrc
echo "$JUMP_COMMAND" >> "$BASHRC_FILE"

echo "Successfully added 'jump' command to .bashrc"
echo "To apply changes immediately, run: source ~/.bashrc"
echo ""
echo "Usage example: jump kivy"
echo "Feel free to edit the jump function in .bashrc to add more directories."