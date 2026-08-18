#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

load_project_env
ensure_macos
ensure_apple_silicon
require_cmd make
require_cmd clang

wine_source="${WINE_SOURCE}"
[[ -x "${wine_source}/configure" ]] || die "Wine source is missing; run make fetch first"

if ! /usr/bin/arch -x86_64 /usr/bin/true >/dev/null 2>&1; then
  die "Rosetta 2 is required for the x86_64 Wine prototype"
fi

mkdir -p "${WINE_BUILD_PATH}"

cppflags_value="${CPPFLAGS:-}"
ldflags_value="${LDFLAGS:-}"
pkg_config_value="${PKG_CONFIG_PATH:-}"
if [[ -n "${MAC_DEPS_PREFIX:-}" ]]; then
  cppflags_value="-I${MAC_DEPS_PREFIX}/include ${cppflags_value}"
  ldflags_value="-L${MAC_DEPS_PREFIX}/lib ${ldflags_value}"
  pkg_config_value="${MAC_DEPS_PREFIX}/lib/pkgconfig:${MAC_DEPS_PREFIX}/share/pkgconfig${pkg_config_value:+:${pkg_config_value}}"
fi

configure_args=(
  --build=x86_64-apple-darwin
  --enable-archs=x86_64
  --disable-tests
  --without-x
  --without-wayland
)

msg 'configuring x86_64 Wine for macOS'
(
  cd "${WINE_BUILD_PATH}"
  /usr/bin/arch -x86_64 /usr/bin/env \
    CC=clang \
    CXX=clang++ \
    CPPFLAGS="${cppflags_value}" \
    LDFLAGS="${ldflags_value}" \
    PKG_CONFIG_PATH="${pkg_config_value}" \
    "${wine_source}/configure" "${configure_args[@]}"
)

msg "building Wine with $(cpu_jobs) jobs"
/usr/bin/arch -x86_64 make -C "${WINE_BUILD_PATH}" -j"$(cpu_jobs)"
msg "Wine build completed: ${WINE_BUILD_PATH}"
