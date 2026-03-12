#!/bin/bash
theme="$HOME/.config/rofi/tokyonight.rasi"
rofi -show drun \
     -theme "$theme" \
     -show-icons \
     -icon-theme "Papirus-Dark" \
     -icon-theme-path "/usr/share/icons" \
     -drun-display-format "{name}"
