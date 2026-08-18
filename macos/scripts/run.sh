#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

load_project_env
ensure_macos
ensure_apple_silicon

if (($# == 0)); then
  printf 'usage: %s <windows-program-or-command> [args...]\n' "$0" >&2
  exit 2
fi

wine_bin="$(resolve_wine_bin)"
dxmt_stage="${BUILD_DIR}/dxmt-stage/usr/local"

mkdir -p "${GAME_PREFIX}" "${LOG_DIR}"

runtime_paths=()
[[ -d "${dxmt_stage}/x86_64-unix" ]] && runtime_paths+=("${dxmt_stage}/x86_64-unix")
[[ -d "${dxmt_stage}/x86_64-windows" ]] && runtime_paths+=("${dxmt_stage}/x86_64-windows")

wine_dll_path="${WINEDLLPATH:-}"
if ((${#runtime_paths[@]} > 0)); then
  joined_paths="$(IFS=:; printf '%s' "${runtime_paths[*]}")"
  wine_dll_path="${joined_paths}${wine_dll_path:+:${wine_dll_path}}"
fi

export WINEARCH=win64
export WINEPREFIX="${GAME_PREFIX}"
export WINEDLLPATH="${wine_dll_path}"
export WINEDLLOVERRIDES="${WINEDLLOVERRIDES:-dxgi,d3d11,d3d10core=n,b;}"
export DXMT_LOG_PATH="${DXMT_LOG_PATH:-${LOG_DIR}}"
export DXMT_LOG_LEVEL="${DXMT_LOG_LEVEL:-info}"

exec /usr/bin/arch -x86_64 "${wine_bin}" "$@"
