#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
CACHE_CAPACITY="${CACHE_CAPACITY:-41157}"
