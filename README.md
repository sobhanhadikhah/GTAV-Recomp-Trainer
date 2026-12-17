# GTA V Recomp Trainer (macOS Apple Silicon)

A native, standalone **in-game trainer overlay** for the macOS Apple Silicon (`arm64`) port of [`gtav-recomp`](https://github.com/andrewnakas/gtav-recomp) (Grand Theft Auto V — Xbox 360 TU27).

Injected cleanly at runtime via `DYLD_INSERT_LIBRARIES` with **zero modification or recompilation** of `gtav_fast` or `gtav_game.dylib`.

> **Made by [sobhanhadikhah](https://github.com/sobhanhadikhah)**

---

## Highlights

- **Zero Recompilation Required**: Works directly with your existing macOS `gtav-recomp` installation.
- **Native In-Game GTA V UI**: Full-height right-side GTA V-styled ImGui overlay rendered inside the game's own Vulkan/MoltenVK frame.
- **Game Input Lock**: Automatically locks in-game keyboard, mouse, and controller controls while the trainer is open so you never accidentally shoot, steer, or pause.
- **Full Controller, Keyboard & Mouse Support**: Navigate smoothly with Xbox/PlayStation controllers, Arrow keys, or Mouse.
- **Direct TU27 Native Execution**: Resolves Xbox 360 TU27 natives dynamically from GTA V's `scrNativeRegistrationTable` and runs safely on the game's script thread.

---

## Features

| Category | Options |
|---|---|
| **Player** | God Mode (Invincible), Heal & Max Armor, Clean Player, Never Wanted, Set Wanted Level (0–5★), Super Jump, Infinite Stamina, No Ragdoll, Invisible, Run & Swim Speed Multipliers |
| **Money** | Instant Cash (`+$100K`, `+$1M`, `+$10M`, `+$100M`) & Max Cash (`$2,000,000,000`) for Michael, Franklin, Trevor, or All 3 |
| **Weapons** | Give All Weapons, Refill All Ammo, Remove All Weapons, Infinite Ammo, No Reload (Infinite Clip), Explosive Ammo, Fire Ammo, Explosive Melee |
| **Vehicles** | Categorized Vehicle Spawner (Supercars, Sports, Bikes, Aircraft, Military & Service) + Custom Model Name, Warp Inside on Spawn, Spawn Max Upgraded, Repair, Max Upgrade, Speed Boost, Vehicle God Mode, Bulletproof Tires, Custom & Rainbow Paint |
| **Teleport** | Teleport to Map Waypoint (with ground-Z probing), 12 Popular Preset Locations, Live XYZ Coordinates, Custom XYZ Teleport |
| **World** | Time of Day (Hour/Minute + Noon/Sunset/Midnight presets), Freeze Clock, Slow Motion (Time Scale), Gravity (Normal / Moon / Low / Zero), 10 Weather Presets, Clear Nearby Vehicles & Cops |

---

## Requirements

- **macOS** on **Apple Silicon (`arm64`)**
- An existing working installation of [`gtav-recomp`](https://github.com/andrewnakas/gtav-recomp) (TU27)

---

## Installation

1. Download and extract **`GTAV-Recomp-Trainer-macOS-Installer`**.
2. Double-click **`Install GTAV Trainer.command`** *(if macOS Gatekeeper prompts, right-click → Open)*.
3. Confirm your `GTAV Recomp` directory (auto-detected at `~/Library/Application Support/GTAV Recomp`, or drag-and-drop your custom folder).
4. Launch the game anytime with **`Play GTAV + Trainer.command`**.

### Uninstall
Double-click **`Uninstall GTAV Trainer.command`** to cleanly remove the trainer and launcher. Your game files and saves are never touched.

---

## Controls

| Action | Controller | Keyboard / Mouse |
|---|---|---|
| **Open / Close Trainer** | Hold **Select + Start** *(or LB + D-Pad Down)* | **F2** (`Fn + F2` on MacBook), **`\`**, or **Option + T** |
| **Navigate** | **D-Pad** or **Left Stick** | **Arrow Keys** or **Mouse** |
| **Select / Toggle** | **A / Cross** | **Enter / Space** or **Left Click** |
| **Switch Category** | **LB / RB** (`L1 / R1`) | **`[`** / **`]`** or Click Tab |
| **Close Panel** | **B / Circle** | **Esc** or **Close** button |

---

## How It Works

- **`DYLD_INTERPOSE`** hooks `gtav_fast`'s `ImGui::NewFrame()`, `ImGui::Render()`, and `SDL_SetWindowRelativeMouseMode()` without binary patching.
- **`SDL_SetEventFilter`** + GTA V's native `DISABLE_ALL_CONTROL_ACTIONS` completely isolate input while the trainer panel is open.
- **ReXGlue `FunctionDispatcher::SetFunction`** hooks `PLAYER_PED_ID` to execute GTA V Xbox 360 TU27 script natives cleanly on the game's script thread.

---

## Disclaimer

This project is an independent, non-commercial modding tool for single-player/offline use with your own legally owned copy of GTA V via `gtav-recomp`. No copyrighted game assets or binaries are included.

---

**Made by sobhanhadikhah**
