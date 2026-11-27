#!/usr/bin/env bash
# One-time GNOME keyboard setup (replaces the old per-shell setxkbmap/xset calls).
#
# Why not `setxkbmap -option caps:escape` / `xset r rate 175 30` in .zshrc?
# On GNOME Wayland those commands only reconfigure the Xwayland server, print
# "WARNING: Running setxkbmap against an Xwayland server" on every shell start,
# and reset whatever Xwayland options GNOME had set (e.g. grp_led:scroll).
# The gsettings keys below apply to the whole desktop (Wayland + Xwayland)
# and persist across sessions.
#
# Old .zshrc values: xset r rate 175 30  ->  delay 175 ms, 30 chars/sec (~33 ms)
set -euo pipefail

gsettings set org.gnome.desktop.input-sources xkb-options "['caps:escape']"
gsettings set org.gnome.desktop.peripherals.keyboard repeat true
gsettings set org.gnome.desktop.peripherals.keyboard delay 175
gsettings set org.gnome.desktop.peripherals.keyboard repeat-interval 33

echo "Keyboard settings applied:"
gsettings get org.gnome.desktop.input-sources xkb-options
gsettings get org.gnome.desktop.peripherals.keyboard delay
gsettings get org.gnome.desktop.peripherals.keyboard repeat-interval
