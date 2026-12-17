#!/usr/bin/env bash
set -euo pipefail

clear
echo "=========================================================="
echo "   GTA V Recomp Trainer - macOS Uninstaller"
echo "             Made by sobhanhadikhah"
echo "=========================================================="
echo ""

DEFAULT_DIR="$HOME/Library/Application Support/GTAV Recomp"
TARGET_DIR=""

if [[ -d "$DEFAULT_DIR/trainer" || -f "$DEFAULT_DIR/Play GTAV + Trainer.command" ]]; then
  TARGET_DIR="$DEFAULT_DIR"
else
  echo "Enter or drag-and-drop your 'GTAV Recomp' folder:"
  read -r -p "> " input_dir
  input_dir="${input_dir//\"/}"
  input_dir="${input_dir//\'/}"
  TARGET_DIR="$(echo "$input_dir" | sed 's/\\ / /g; s/[[:space:]]*$//; s#/$##')"
fi

if [[ -z "$TARGET_DIR" || ! -d "$TARGET_DIR" ]]; then
  echo "[ERROR] Folder not found."
  exit 1
fi

rm -rf "$TARGET_DIR/trainer"
rm -f "$TARGET_DIR/Play GTAV + Trainer.command"
if [[ -L "$HOME/Desktop/Play GTAV + Trainer.command" ]]; then
  rm -f "$HOME/Desktop/Play GTAV + Trainer.command"
fi

echo "Uninstalled GTA V Recomp Trainer cleanly. Your game files were untouched."
echo ""
read -r -p "Press Enter to close..." _
