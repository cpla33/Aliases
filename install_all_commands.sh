#!/bin/bash

# Script to install ALL custom commands at once
# This script adds jump, save, pair, send, and jlc commands to .bashrc file

BASHRC_FILE="$HOME/.bashrc"

# All commands combined
ALL_COMMANDS='
# ===== Custom Commands =====
# Added by install_all_commands.sh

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
}

# save command - Fast, transparent backup of current directory
alias save='\''name="$(basename "$PWD")"; safe="${name// /_}"; d="$HOME/backup/$safe"; mkdir -p "$d" && zip -r "$d/backup_$(date +%F_%H-%M-%S).zip" .'\''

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
}

# send command - Send file to predefined remote machine
send() {
    local src="$1"
    scp "$src" polymedia@192.168.8.158:/home/polymedia/app/app0/"$(basename "$src")"
}

# jlc command - Get component files from LCSC.com using jlc2kicadlib
jlc() {
  if [ -z "$1" ]; then
    echo "Usage: jlc <JLC_code> [extra args...]"; return 1
  fi
  local code="$1"; shift
  JLC2KiCadLib "$code" -dir "$code" "$@"
}

# ===== End Custom Commands ====='

# Check if .bashrc exists
if [ ! -f "$BASHRC_FILE" ]; then
    echo "Error: .bashrc file not found at $BASHRC_FILE"
    exit 1
fi

# Check if any commands already exist in .bashrc
commands_exist=false
if grep -q "jump()\|alias save=\|pair()\|send()\|jlc()" "$BASHRC_FILE"; then
    echo "Warning: Some custom commands already exist in .bashrc"
    echo "This script will skip installation to avoid duplicates."
    commands_exist=true
fi

if [ "$commands_exist" = true ]; then
    echo "Use individual install scripts if you want to add specific commands only."
    exit 0
fi

# Check if jlc2kicadlib is installed
if ! command -v JLC2KiCadLib &> /dev/null; then
    echo "Note: jlc2kicadlib is not installed. The jlc command will not work until you install it."
    echo "To install: pip3 install jlc2kicadlib"
    echo ""
fi

# Create backup of .bashrc
BACKUP_FILE="$HOME/.bashrc.backup.$(date +%Y%m%d_%H%M%S)"
cp "$BASHRC_FILE" "$BACKUP_FILE"
echo "Created backup: $BACKUP_FILE"

# Add all commands to .bashrc
echo "$ALL_COMMANDS" >> "$BASHRC_FILE"

echo "Successfully added ALL custom commands to .bashrc:"
echo "  ✓ jump - Fast directory navigation"
echo "  ✓ save - Directory backup with zip"
echo "  ✓ pair - SSH to predefined machines"
echo "  ✓ send - SCP files to remote machine"
echo "  ✓ jlc  - Download component files from LCSC"
echo ""
echo "To apply changes immediately, run: source ~/.bashrc"
echo ""
echo "Usage examples:"
echo "  jump kivy"
echo "  save"
echo "  pair m1"
echo "  send app.py"
echo "  jlc C283470"