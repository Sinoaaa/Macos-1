#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

required_files=(
  README.md
  Makefile
  config/project.env
  docs/ARCHITECTURE.md
  docs/TWO_DAY_PLAN.md
  scripts/doctor.sh
  scripts/fetch-sources.sh
  scripts/build-wine.sh
  scripts/build-llvm15.sh
  scripts/build-dxmt.sh
  scripts/prepare-prefix.sh
  scripts/install-dxmt.sh
  scripts/smoke-test.sh
  scripts/run.sh
)

for relative_path in "${required_files[@]}"; do
  [[ -f "${PROJECT_ROOT}/${relative_path}" ]] || {
    printf 'missing required file: %s\n' "${relative_path}" >&2
    exit 1
  }
done

while IFS= read -r script_path; do
  bash -n "${script_path}"
done < <(find "${PROJECT_ROOT}/scripts" -type f -name '*.sh' -print | sort)

printf 'Repository checks passed.\n'
