#!/usr/bin/env bash

set -euo pipefail

echo "==> Checking dconf..."
if ! command -v dconf >/dev/null 2>&1; then
    echo "==> dconf is not available in this container stage; skipping dconf update."
elif [[ ! -d /etc/dconf/db/local.d ]]; then
    echo "==> /etc/dconf/db/local.d does not exist; dconf update is not needed."
else
    echo "==> Running dconf update..."
    dconf_output=""
    if dconf_output=$(dconf update 2>&1); then
        if [[ -n "$dconf_output" ]]; then
            echo "$dconf_output"
        fi
        echo "==> dconf update completed."
    else
        dconf_status=$?
        if [[ -n "$dconf_output" ]]; then
            echo "$dconf_output" >&2
        fi
        echo "==> dconf update failed with exit code ${dconf_status}." >&2
        exit "$dconf_status"
    fi
fi

echo "==> Checking Plymouth theme..."
theme_dir="/usr/share/plymouth/themes/osiris-boot"
if [[ ! -d "$theme_dir" ]]; then
    echo "==> Plymouth theme '${theme_dir}' is not present; skipping theme selection."
elif ! command -v plymouth-set-default-theme >/dev/null 2>&1; then
    echo "==> plymouth-set-default-theme is not available; skipping theme selection."
else
    echo "==> Setting Plymouth theme osiris-boot..."
    if ! plymouth-set-default-theme osiris-boot; then
        echo "==> Plymouth theme selection failed, but the build will continue." >&2
    fi
fi

echo "==> dconf/Plymouth configuration check complete."
