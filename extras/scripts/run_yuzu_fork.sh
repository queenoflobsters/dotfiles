#!/usr/bin/env bash
set -euo pipefail

# Create a structure that looks like this :
# + ENV_DIR
# |
# +---+ Source
# |   |
# |   +--- + .git
# |   |    |
# |   |    | <...>


# Root directory for this isolated Lichii environment
ENV_DIR="$1"
# Emulator executable name
EXEC_NAME="$2"

DATA_ROOT="${ENV_DIR}/Data"
CONFIG_ROOT="${ENV_DIR}/Config"
CACHE_ROOT="${ENV_DIR}/Cache"
EMULATOR_BIN="${ENV_DIR}/Source/build/bin/${EXEC_NAME}"

mkdir -p "$DATA_ROOT" "$CONFIG_ROOT" "$CACHE_ROOT"

# XDG_*_HOME sets the parent directory; Lichii places files under */lichii
export XDG_DATA_HOME="$DATA_ROOT"
export XDG_CONFIG_HOME="$CONFIG_ROOT"
export XDG_CACHE_HOME="$CACHE_ROOT"

exec "$EMULATOR_BIN"
  
