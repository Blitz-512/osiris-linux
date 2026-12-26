#!/usr/bin/env bash

set -euo pipefail

if [[ -d /etc/dconf/db/local.d ]] && command -v dconf >/dev/null 2>&1; then
    dconf update
fi

theme_dir="/usr/share/plymouth/themes/osiris-boot"
if [[ -d "$theme_dir" ]] && command -v plymouth-set-default-theme >/dev/null 2>&1; then
    plymouth-set-default-theme osiris-boot
fi
