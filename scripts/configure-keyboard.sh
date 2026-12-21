#!/bin/bash

################################################################################
# Create Xorg Keyboard Config with 400 ms Repeat Delay and 25 Repeats per Second
################################################################################
# DOCS: man libinput.4
# Useful Info in /usr/share/X11/xorg.conf.d/40-libinput.conf

set -euo pipefail

XORG_CONFIG_DIR="/etc/X11/xorg.conf.d"
KEYBOARD_CONFIG_FILE="${XORG_CONFIG_DIR}/60-keyboard.conf"

if [[ $EUID -ne 0 ]]; then
    exec sudo "$0" "$@"
fi

mkdir -p "${XORG_CONFIG_DIR}"

printf 'Creating keyboard configuration file at %s... ' "${KEYBOARD_CONFIG_FILE}"
cat << EOF > "${KEYBOARD_CONFIG_FILE}"
Section "InputClass"
    Identifier "Keyboard Repeat"
    MatchIsKeyboard "on"
    # AutoRepeat uses delay and interval in ms: 40 ms = 25 repeats/sec.
    # Equivalent to: xset r rate 400 25
    Option "AutoRepeat" "400 40"
EndSection
EOF
echo "Done"

echo "Logout (or Reboot) for changes to take effect."
