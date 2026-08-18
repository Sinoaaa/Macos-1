#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

load_project_env
ensure_macos
ensure_apple_silicon
require_cmd git
require_cmd cmake
require_cmd ninja

llvm_source="${SOURCES_DIR}/llvm-project"
llvm_build="${BUILD_DIR}/toolchains/llvm-build"

if [[ -f "${NATIVE_LLVM_PATH}/lib/cmake/llvm/LLVMConfig.cmake" ]]; then
  msg "LLVM 15 already exists: ${NATIVE_LLVM_PATH}"
  exit 0
fi

mkdir -p "${SOURCES_DIR}" "${llvm_build}" "${NATIVE_LLVM_PATH}"

if [[ -d "${llvm_source}/.git" ]]; then
  msg "updating LLVM (${LLVM_REF})"
  git -C "${llvm_source}" fetch --depth 1 origin "${LLVM_REF}"
  git -C "${llvm_source}" checkout --detach FETCH_HEAD
elif [[ -e "${llvm_source}" ]]; then
  die "LLVM source path exists but is not a Git repository: ${llvm_source}"
else
  msg "cloning LLVM (${LLVM_REF})"
  git clone --depth 1 --branch "${LLVM_REF}" "${LLVM_REPO}" "${llvm_source}"
fi

msg 'configuring the x86_64 LLVM 15 support libraries required by DXMT'
cmake -B "${llvm_build}" -S "${llvm_source}/llvm" \
  -DCMAKE_INSTALL_PREFIX="${NATIVE_LLVM_PATH}" \
  -DCMAKE_OSX_ARCHITECTURES=x86_64 \
  -DLLVM_HOST_TRIPLE=x86_64-apple-darwin \
  -DLLVM_ENABLE_ASSERTIONS=On \
  -DLLVM_ENABLE_ZSTD=Off \
  -DCMAKE_BUILD_TYPE=Release \
  -DLLVM_TARGETS_TO_BUILD= \
  -DLLVM_BUILD_TOOLS=Off \
  -DBUG_REPORT_URL=https://github.com/3Shain/dxmt \
  -DPACKAGE_VENDOR=DXMT \
  -DLLVM_VERSION_PRINTER_SHOW_HOST_TARGET_INFO=Off \
  -G Ninja

cmake --build "${llvm_build}" --parallel "$(cpu_jobs)"
cmake --install "${llvm_build}"
msg "LLVM 15 installed locally: ${NATIVE_LLVM_PATH}"
