#!/usr/bin/env bash
set -euo pipefail

INSTALLER_DIR="$(cd "$(dirname "$0")" && pwd)"
DYLIB_SRC="$INSTALLER_DIR/libgtav_trainer.dylib"

clear
echo "=========================================================="
echo "   GTA V Recomp Trainer - macOS Apple Silicon Installer"
echo "                 Made by sobhanhadikhah"
echo "=========================================================="
echo ""

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "[ERROR] This installer is for macOS only."
  exit 1
fi

if [[ "$(uname -m)" != "arm64" ]]; then
  echo "[ERROR] This trainer requires an Apple Silicon (arm64) Mac."
  exit 1
fi

if [[ ! -f "$DYLIB_SRC" ]]; then
  echo "[ERROR] Missing libgtav_trainer.dylib next to this installer."
  exit 1
fi

DEFAULT_DIR="$HOME/Library/Application Support/GTAV Recomp"
TARGET_DIR=""

if [[ -f "$DEFAULT_DIR/gtav_fast" && -f "$DEFAULT_DIR/librexruntime.dylib" ]]; then
  echo "Detected GTA V Recomp installation at:"
  echo "  $DEFAULT_DIR"
  echo ""
  read -r -p "Install here? [Y/n]: " ans
  if [[ -z "$ans" || "$ans" =~ ^[Yy]$ ]]; then
    TARGET_DIR="$DEFAULT_DIR"
  fi
fi

while [[ -z "$TARGET_DIR" ]]; do
  echo ""
  echo "Drag and drop your 'GTAV Recomp' folder (containing gtav_fast) here, then press Enter:"
  read -r -p "> " input_dir
  # Strip surrounding quotes and trailing spaces/slashes from Finder drag-and-drop
  input_dir="${input_dir//\"/}"
  input_dir="${input_dir//\'/}"
  input_dir="$(echo "$input_dir" | sed 's/\\ / /g; s/[[:space:]]*$//; s#/$##')"

  if [[ -f "$input_dir/gtav_fast" && -f "$input_dir/librexruntime.dylib" ]]; then
    TARGET_DIR="$input_dir"
  else
    echo "[ERROR] Could not find gtav_fast and librexruntime.dylib in:"
    echo "        $input_dir"
  fi
done

echo ""
echo "[1/3] Installing trainer dylib into:"
echo "      $TARGET_DIR/trainer/libgtav_trainer.dylib"
mkdir -p "$TARGET_DIR/trainer"
cp -f "$DYLIB_SRC" "$TARGET_DIR/trainer/libgtav_trainer.dylib"
xattr -dr com.apple.quarantine "$TARGET_DIR/trainer/libgtav_trainer.dylib" 2>/dev/null || true
codesign -s - --force "$TARGET_DIR/trainer/libgtav_trainer.dylib" >/dev/null 2>&1 || true

echo "[2/3] Creating launcher:"
echo "      $TARGET_DIR/Play GTAV + Trainer.command"
cat > "$TARGET_DIR/Play GTAV + Trainer.command" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

RECOMP_DIR="$(cd "$(dirname "$0")" && pwd)"
TRAINER_DYLIB="$RECOMP_DIR/trainer/libgtav_trainer.dylib"

if [[ ! -f "$TRAINER_DYLIB" ]]; then
  echo "[ERROR] Trainer dylib not found at: $TRAINER_DYLIB"
  exit 1
fi

export VK_ICD_FILENAMES="$RECOMP_DIR/vulkan/share/vulkan/icd.d/MoltenVK_icd.json"
export VK_DRIVER_FILES="$VK_ICD_FILENAMES"
export DYLD_LIBRARY_PATH="$RECOMP_DIR:$RECOMP_DIR/vulkan/lib${DYLD_LIBRARY_PATH:+:$DYLD_LIBRARY_PATH}"
export DYLD_INSERT_LIBRARIES="$TRAINER_DYLIB"

cd "$RECOMP_DIR"
exec "$RECOMP_DIR/gtav_fast" \
  --gpu_plugin=xenos \
  --headless=true \
  --window_presenter=false \
  --gtav_native=on \
  --gtav_native_fps=true \
  --gpu_skip_rendering=true \
  --gpu_skip_rendering_lag_ms=6 \
  --vsync=false \
  --gtav_native_vsync=false \
  --gtav_fps_limit=0 \
  --audio_device_frames=256 \
  --gtav_native_texture_budget_mb=192 \
  --gtav_native_fetch_resolves=false \
  --gtav_native_spirv_dir="$RECOMP_DIR/data/spirv" \
  --game_data_root="$RECOMP_DIR/data/game" \
  --update_data_root="$RECOMP_DIR/data/update" \
  --user_data_root="$RECOMP_DIR/data/user" \
  --cache_root="$RECOMP_DIR/data/shader_cache" \
  --log_level=info \
  --log_file="$RECOMP_DIR/data/logs/gtav.log" \
  --log_max_file_size_mb=16 \
  --log_max_files=2 \
  "$@"
EOF
chmod +x "$TARGET_DIR/Play GTAV + Trainer.command"
xattr -dr com.apple.quarantine "$TARGET_DIR/Play GTAV + Trainer.command" 2>/dev/null || true

echo "[3/3] Creating Desktop shortcut..."
read -r -p "Create 'Play GTAV + Trainer.command' shortcut on your Desktop? [Y/n]: " desk_ans
if [[ -z "$desk_ans" || "$desk_ans" =~ ^[Yy]$ ]]; then
  ln -sf "$TARGET_DIR/Play GTAV + Trainer.command" "$HOME/Desktop/Play GTAV + Trainer.command"
  echo "      Created: $HOME/Desktop/Play GTAV + Trainer.command"
fi

echo ""
echo "=========================================================="
echo "  Installation Complete! (No game files were modified)"
echo "=========================================================="
echo "  How to play:"
echo "    Double-click 'Play GTAV + Trainer.command'"
echo ""
echo "  In-game Controls:"
echo "    - Open / Close: Hold Select + Start (Controller), F2 / Fn+F2, or \\"
echo "    - Navigate:     D-Pad / Left Stick + A, Arrows + Enter, or Mouse"
echo "    - Switch Tabs:  LB / RB or [ / ]"
echo "    - Close:        B / Circle or Esc"
echo "=========================================================="
echo ""
read -r -p "Press Enter to close..." _
