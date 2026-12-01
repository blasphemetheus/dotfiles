#!/usr/bin/env bash
# prompt-toggle.sh — the pooter prompt (Super+Escape), and the prompt-first login.
#
# No prompt window yet  → open one (the window rule in lua/rules.lua makes the
#                         class fullscreen, so it fills the screen).
# Prompt not focused    → focus it and make it fullscreen again.
# Prompt focused        → toggle fullscreen: off drops you to the normal tiled
#                         desktop with the prompt as one window among others, on
#                         brings the prompt back over everything.
#
# autostart.lua runs this at login when ~/.config/pooter/startup says "prompt"
# (the pooter Home Manager module writes that file: services.pooter.startup).
# Needs pooter (the dotfiles install it); does nothing without it.
set -u
CLASS="pooter-prompt"
command -v pooter >/dev/null || exit 0

win=$(hyprctl clients -j | jq -r --arg c "$CLASS" '.[] | select(.class == $c) | .address' | head -n1)
if [ -z "$win" ]; then
    exec kitty --class "$CLASS" --title "pooter" -e pooter tui
fi

active=$(hyprctl activewindow -j | jq -r '.address // empty')
if [ "$active" = "$win" ]; then
    hyprctl dispatch "hl.dsp.window.fullscreen({ mode = 'fullscreen', action = 'toggle', window = 'address:$win' })"
else
    hyprctl dispatch "hl.dsp.focus({ window = 'address:$win' })"
    hyprctl dispatch "hl.dsp.window.fullscreen({ mode = 'fullscreen', action = 'enable', window = 'address:$win' })"
fi
