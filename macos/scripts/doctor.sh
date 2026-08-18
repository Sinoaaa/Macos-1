#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

load_project_env

printf 'dwproton-mac host report\n'
printf '%-22s %s\n' 'macOS' "$(/usr/bin/sw_vers -productVersion 2>/dev/null || printf 'unknown')"
printf '%-22s %s\n' 'architecture' "$(uname -m)"
printf '%-22s %s\n' 'logical CPUs' "$(cpu_jobs)"

if /usr/bin/arch -x86_64 /usr/bin/true >/dev/null 2>&1; then
  printf '%-22s %s\n' 'Rosetta 2' 'available'
else
  printf '%-22s %s\n' 'Rosetta 2' 'missing'
fi

if /usr/bin/xcode-select -p >/dev/null 2>&1; then
  printf '%-22s %s\n' 'Xcode tools' "$(/usr/bin/xcode-select -p)"
else
  printf '%-22s %s\n' 'Xcode tools' 'missing'
fi

if /usr/bin/xcrun -f metal >/dev/null 2>&1; then
  printf '%-22s %s\n' 'Metal compiler' "$(/usr/bin/xcrun -f metal)"
else
  printf '%-22s %s\n' 'Metal compiler' 'missing'
fi

tools=(git make clang cmake ninja meson python3 pkg-config bison flex)
missing=()
for tool_name in "${tools[@]}"; do
  if tool_path="$(command -v "${tool_name}" 2>/dev/null)"; then
    printf '%-22s %s\n' "${tool_name}" "${tool_path}"
  else
    printf '%-22s %s\n' "${tool_name}" 'missing'
    missing+=("${tool_name}")
  fi
done

printf '%-22s %s\n' 'Wine build path' "${WINE_BUILD_PATH}"
printf '%-22s %s\n' 'LLVM 15 path' "${NATIVE_LLVM_PATH}"
printf '%-22s %s\n' 'prefix path' "${GAME_PREFIX}"

if [[ "$(uname -s)" != 'Darwin' || "$(uname -m)" != 'arm64' ]]; then
  printf '\nUnsupported host for the initial milestone.\n' >&2
  exit 1
fi

if ((${#missing[@]} > 0)); then
  printf '\nMissing commands: %s\n' "${missing[*]}" >&2
  exit 1
fi

printf '\nBaseline host checks passed.\n'
