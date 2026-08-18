#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

load_project_env
require_cmd meson

dxmt_build="${BUILD_DIR}/dxmt"
dxmt_stage="${BUILD_DIR}/dxmt-stage"
[[ -d "${dxmt_build}/meson-private" ]] || die "DXMT has not been configured; run make dxmt"

mkdir -p "${dxmt_stage}"
msg "staging DXMT runtime: ${dxmt_stage}"
DESTDIR="${dxmt_stage}" meson install -C "${dxmt_build}" --tags runtime

if ! find "${dxmt_stage}" -type f \( -name 'd3d11.dll' -o -name 'd3d11.dll.so' \) -print -quit | grep -q .; then
  die "DXMT staging completed but d3d11 was not found"
fi

msg 'DXMT staged successfully; scripts/run.sh will add it to WINEDLLPATH'
