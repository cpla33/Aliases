#!/bin/bash

# Script to add the 'send' command to .bashrc file
# This script appends the send function to the end of $HOME/.bashrc

BASHRC_FILE="$HOME/.bashrc"
SEND_COMMAND='
# send command - Send file to predefined remote machine
send() {
    local src="$1"
    scp "$src" polymedia@192.168.8.158:/home/polymedia/app/app0/"$(basename "$src")"
}'

# Check if .bashrc exists
if [ ! -f "$BASHRC_FILE" ]; then
    echo "Error: .bashrc file not found at $BASHRC_FILE"
    exit 1
fi

# Check if send command already exists in .bashrc
if grep -q "send()" "$BASHRC_FILE"; then
    echo "Warning: 'send' command already exists in .bashrc"
    echo "Skipping installation to avoid duplicates."
    exit 0
fi

# Create backup of .bashrc
BACKUP_FILE="$HOME/.bashrc.backup.$(date +%Y%m%d_%H%M%S)"
cp "$BASHRC_FILE" "$BACKUP_FILE"
echo "Created backup: $BACKUP_FILE"

# Add send command to .bashrc
echo "$SEND_COMMAND" >> "$BASHRC_FILE"

echo "Successfully added 'send' command to .bashrc"
echo "To apply changes immediately, run: source ~/.bashrc"
echo ""
echo "Usage example: send app.py"
echo "This sends the file to polymedia@192.168.8.158:/home/polymedia/app/app0/"
echo ""
echo "Feel free to edit the send function in .bashrc to customize the destination."