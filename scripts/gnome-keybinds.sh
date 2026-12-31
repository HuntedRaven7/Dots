#!/usr/bin/env bash
set -euo pipefail
# GNOME custom keybinding for Voxtype toggle on Alt+Space
kb_path="/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/voxtype/"
gsettings set org.gnome.settings-daemon.plugins.media-keys custom-keybindings "['$kb_path']" 2>/dev/null || true
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$kb_path name "Voxtype Toggle" 2>/dev/null || true
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$kb_path command "voxtype record toggle" 2>/dev/null || true
gsettings set org.gnome.settings-daemon.plugins.media-keys.custom-keybinding:$kb_path binding "<Alt>space" 2>/dev/null || true
echo "Voxtype Alt+Space keybind applied."
