#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

load_project_env
require_cmd git

[[ -d "${DWPROTON_ROOT}/.git" ]] || die "DWProton Git root not found: ${DWPROTON_ROOT}"

msg 'synchronizing the pinned Wine and DXMT submodules'
git -C "${DWPROTON_ROOT}" submodule sync -- wine macos/vendor/dxmt
git -C "${DWPROTON_ROOT}" submodule update --init --recursive -- wine macos/vendor/dxmt

msg 'source revisions'
git -C "${DWPROTON_ROOT}" rev-parse --short HEAD
git -C "${WINE_SOURCE}" rev-parse --short HEAD
git -C "${DXMT_SOURCE}" rev-parse --short HEAD
