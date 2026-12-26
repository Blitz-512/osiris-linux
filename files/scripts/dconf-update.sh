#!/usr/bin/env bash

set -oue pipefail

dconf update

plymouth-set-default-theme -R osiris-boot
