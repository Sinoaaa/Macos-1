#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

load_project_env
ensure_macos
ensure_apple_silicon

wine_bin="$(resolve_wine_bin)"
mkdir -p "${GAME_PREFIX}" "${LOG_DIR}"

msg "preparing isolated prefix: ${GAME_PREFIX}"
WINEARCH=win64 WINEPREFIX="${GAME_PREFIX}" \
  /usr/bin/arch -x86_64 "${wine_bin}" wineboot -u
msg 'prefix is ready'
