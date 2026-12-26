#!/usr/bin/env bash

set -euo pipefail

dconf update

theme_dir="/usr/share/plymouth/themes/osiris-boot"
if [[ ! -d "$theme_dir" ]]; then
    echo "Plymouth theme '${theme_dir}' does not exist" >&2
    exit 1
fi

plymouth-set-default-theme osiris-boot
