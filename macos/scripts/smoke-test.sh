#!/usr/bin/env bash

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

printf 'Running Wine smoke test...\n'
"${SCRIPT_DIR}/run.sh" cmd /c ver
printf 'Wine smoke test passed.\n'
