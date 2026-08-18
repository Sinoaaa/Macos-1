#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"

msg() {
  printf '[dwproton-mac] %s\n' "$*"
}

warn() {
  printf '[dwproton-mac] warning: %s\n' "$*" >&2
}

die() {
  printf '[dwproton-mac] error: %s\n' "$*" >&2
  exit 1
}

require_cmd() {
  command -v "$1" >/dev/null 2>&1 || die "missing command: $1"
}

ensure_macos() {
  [[ "$(uname -s)" == "Darwin" ]] || die "this target must run on macOS"
}

ensure_apple_silicon() {
  [[ "$(uname -m)" == "arm64" ]] || die "the initial prototype supports Apple Silicon only"
}

load_project_env() {
  # shellcheck disable=SC1091
  source "${PROJECT_ROOT}/config/project.env"
  if [[ -f "${PROJECT_ROOT}/.env.local" ]]; then
    # shellcheck disable=SC1091
    source "${PROJECT_ROOT}/.env.local"
  fi

  DWPROTON_ROOT="${DWPROTON_ROOT:-${PROJECT_ROOT}/..}"
  SOURCES_DIR="${SOURCES_DIR:-${PROJECT_ROOT}/.sources}"
  BUILD_DIR="${BUILD_DIR:-${PROJECT_ROOT}/.build}"
  GAME_PREFIX="${GAME_PREFIX:-${PROJECT_ROOT}/.prefixes/default}"
  LOG_DIR="${LOG_DIR:-${PROJECT_ROOT}/logs}"
  WINE_SOURCE="${WINE_SOURCE:-${DWPROTON_ROOT}/wine}"
  DXMT_SOURCE="${DXMT_SOURCE:-${PROJECT_ROOT}/vendor/dxmt}"
  WINE_BUILD_PATH="${WINE_BUILD_PATH:-${BUILD_DIR}/wine}"
  NATIVE_LLVM_PATH="${NATIVE_LLVM_PATH:-${BUILD_DIR}/toolchains/llvm}"
}

cpu_jobs() {
  local count
  count="$(/usr/sbin/sysctl -n hw.logicalcpu 2>/dev/null || printf '4')"
  printf '%s\n' "${BUILD_JOBS:-${count}}"
}

resolve_wine_bin() {
  local candidate
  if [[ -n "${WINE64_BIN:-}" ]]; then
    candidate="${WINE64_BIN}"
  elif [[ -x "${WINE_BUILD_PATH}/wine" ]]; then
    candidate="${WINE_BUILD_PATH}/wine"
  elif [[ -x "${WINE_BUILD_PATH}/wine64" ]]; then
    candidate="${WINE_BUILD_PATH}/wine64"
  else
    die "Wine executable not found; set WINE64_BIN or run make wine"
  fi
  [[ -x "${candidate}" ]] || die "Wine executable is not executable: ${candidate}"
  printf '%s\n' "${candidate}"
}
