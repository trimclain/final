#!/bin/bash

################################################################################
# Create Xorg Mouse Config with Flat Acceleration and Custom Sensitivity
################################################################################
# DOCS: man libinput.4, man xorg.conf.5
# Useful Info in /usr/share/X11/xorg.conf.d/40-libinput.conf

set -euo pipefail

XORG_CONFIG_DIR="/etc/X11/xorg.conf.d"
MOUSE_CONFIG_FILE="${XORG_CONFIG_DIR}/61-mouse.conf"
MOUSE_ACCEL_PROFILE="flat"
MOUSE_ACCEL_SPEED="0.0"

if [[ $EUID -ne 0 ]]; then
    exec sudo "$0" "$@"
fi

mkdir -p "${XORG_CONFIG_DIR}"

printf 'Creating mouse configuration file at %s... ' "${MOUSE_CONFIG_FILE}"
cat << EOF > "${MOUSE_CONFIG_FILE}"
Section "InputClass"
    Identifier "Mouse Configuration"
    MatchIsPointer "on"
    MatchIsTouchpad "off"
    MatchIsTablet "off"
    MatchDriver "libinput"
    Option "AccelProfile" "${MOUSE_ACCEL_PROFILE}"
    Option "AccelSpeed" "${MOUSE_ACCEL_SPEED}"
EndSection
EOF
echo "Done"

echo "Logout (or Reboot) for changes to take effect."
