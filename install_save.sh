#!/bin/bash

# Script to add the 'save' command to .bashrc file
# This script appends the save alias to the end of $HOME/.bashrc

BASHRC_FILE="$HOME/.bashrc"
SAVE_COMMAND='
# save command - Fast, transparent backup of current directory
alias save='\''name="$(basename "$PWD")"; safe="${name// /_}"; d="$HOME/backup/$safe"; mkdir -p "$d" && zip -r "$d/backup_$(date +%F_%H-%M-%S).zip" .'\'''

# Check if .bashrc exists
if [ ! -f "$BASHRC_FILE" ]; then
    echo "Error: .bashrc file not found at $BASHRC_FILE"
    exit 1
fi

# Check if save command already exists in .bashrc
if grep -q "alias save=" "$BASHRC_FILE"; then
    echo "Warning: 'save' command already exists in .bashrc"
    echo "Skipping installation to avoid duplicates."
    exit 0
fi

# Create backup of .bashrc
BACKUP_FILE="$HOME/.bashrc.backup.$(date +%Y%m%d_%H%M%S)"
cp "$BASHRC_FILE" "$BACKUP_FILE"
echo "Created backup: $BACKUP_FILE"

# Add save command to .bashrc
echo "$SAVE_COMMAND" >> "$BASHRC_FILE"

echo "Successfully added 'save' command to .bashrc"
echo "To apply changes immediately, run: source ~/.bashrc"
echo ""
echo "Usage: save"
echo "This creates a timestamped zip backup in ~/backup/[directory_name]/"