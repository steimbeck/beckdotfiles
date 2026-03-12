#!/bin/bash

cpu=$(sensors | grep -m 1 "Package" | awk '{print $4}')
gpu=$(sensors | grep -m 1 "edge" | awk '{print $2}')

echo -e "CPU: $cpu\nGPU: $gpu" | rofi -dmenu -p "Températures" -theme ~/.config/rofi/tokyonight.rasi

