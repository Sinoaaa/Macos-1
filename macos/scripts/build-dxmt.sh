#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

load_project_env
ensure_macos
ensure_apple_silicon
require_cmd meson
require_cmd ninja

dxmt_source="${DXMT_SOURCE}"
dxmt_build="${BUILD_DIR}/dxmt"

[[ -f "${dxmt_source}/meson.build" ]] || die "DXMT source is missing; run make fetch first"
[[ -d "${WINE_BUILD_PATH}" ]] || die "Wine build directory is missing: ${WINE_BUILD_PATH}"
[[ -f "${NATIVE_LLVM_PATH}/lib/cmake/llvm/LLVMConfig.cmake" ]] || \
  die "LLVM 15 is missing; set NATIVE_LLVM_PATH or run make llvm"

setup_args=(
  --cross-file "${dxmt_source}/build-win64.txt"
  -Dnative_llvm_path="${NATIVE_LLVM_PATH}"
  -Dwine_build_path="${WINE_BUILD_PATH}"
  -Denable_d3d12=false
  -Denable_tests=false
  --buildtype release
)

if [[ -d "${dxmt_build}/meson-private" ]]; then
  msg 'reconfiguring DXMT'
  CFLAGS='-arch x86_64' CXXFLAGS='-arch x86_64' \
    meson setup --reconfigure "${setup_args[@]}" "${dxmt_build}" "${dxmt_source}"
else
  msg 'configuring DXMT'
  CFLAGS='-arch x86_64' CXXFLAGS='-arch x86_64' \
    meson setup "${setup_args[@]}" "${dxmt_build}" "${dxmt_source}"
fi

meson compile -C "${dxmt_build}" -j "$(cpu_jobs)"
msg "DXMT build completed: ${dxmt_build}"
