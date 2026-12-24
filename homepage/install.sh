#!/usr/bin/env bash
# LabBeacon has moved to https://docs.jbogaert.be/labbeacon/
# This old address downloads the installer from there and runs it with the same options.
set -euo pipefail

main() {
  local url=https://docs.jbogaert.be/labbeacon/install.sh
  script=$(mktemp)
  trap 'rm -f "$script"' EXIT
  curl -fsSL "$url" -o "$script" || {
    printf 'Error: could not download %s\n' "$url" >&2
    exit 1
  }
  bash "$script" "$@"
}

main "$@"
