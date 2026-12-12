#!/usr/bin/env bash
set -euo pipefail

# Root directory for this isolated Lichii environment
ENV_DIR="$1"
# Emulator executable name
EXEC_NAME="$2"

DATA_ROOT="${ENV_DIR}/Data"
CONFIG_ROOT="${ENV_DIR}/Config"
CACHE_ROOT="${ENV_DIR}/Cache"
EMULATOR_BIN="${ENV_DIR}/Source/build/bin/${EXEC_NAME}"

mkdir -p "$DATA_ROOT" "$CONFIG_ROOT" "$CACHE_ROOT"

REAL_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}"
REAL_DATA="${XDG_DATA_HOME:-$HOME/.local/share}"

# Writable isolated locations for Lichii
export XDG_DATA_HOME="$DATA_ROOT"
export XDG_CONFIG_HOME="$CONFIG_ROOT"
export XDG_CACHE_HOME="$CACHE_ROOT"

# Read-only fallback locations for Qt/system configs and themes
export XDG_CONFIG_DIRS="${REAL_CONFIG}:${XDG_CONFIG_DIRS:-/etc/xdg}"
export XDG_DATA_DIRS="${REAL_DATA}:${XDG_DATA_DIRS:-/usr/local/share:/usr/share}"

# Ensure Qt uses your platform theme & Wayland backend
export QT_QPA_PLATFORMTHEME="${QT_QPA_PLATFORMTHEME:-qt6ct}"
export QT_QPA_PLATFORM="${QT_QPA_PLATFORM:-wayland;xcb}"

exec "$EMULATOR_BIN"
