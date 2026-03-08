#!/bin/bash
THEMES_DIR="$HOME/.config/themes"
CURRENT="$HOME/.config/themes/.current"

current=$(cat "$CURRENT" 2>/dev/null || echo "tokyo-night")

menu="  Tokyo Night\n  Catppuccin\n  Dracula\n  Rose Pine"

choice=$(echo -e "$menu" | rofi -dmenu -p " Thème" -theme "$HOME/.config/rofi/${current}.rasi")

[ -z "$choice" ] && exit

case "$choice" in
    *"Tokyo Night") theme="tokyo-night"; kitty_theme="tokyonight"; rofi_theme="tokyonight" ;;
    *"Catppuccin")  theme="catppuccin";  kitty_theme="catppuccin"; rofi_theme="catppuccin" ;;
    *"Dracula")     theme="dracula";     kitty_theme="dracula";    rofi_theme="dracula" ;;
    *"Rose Pine")   theme="rose-pine";   kitty_theme="rose-pine";  rofi_theme="rosepine" ;;
esac

echo "$theme" > "$CURRENT"

# Hyprland bordures
if [ -f "$THEMES_DIR/$theme/hyprland.conf" ]; then
    if ! grep -q "source.*themes" ~/.config/hypr/hyprland.conf; then
        echo "source = $THEMES_DIR/$theme/hyprland.conf" >> ~/.config/hypr/hyprland.conf
    else
        sed -i "s|source.*themes.*|source = $THEMES_DIR/$theme/hyprland.conf|" ~/.config/hypr/hyprland.conf
    fi
    hyprctl reload
fi

# Kitty
if [ -f "$THEMES_DIR/$theme/kitty.conf" ]; then
    sed -i "s|include .*|include $THEMES_DIR/$theme/kitty.conf|" ~/.config/kitty/kitty.conf
    kitty @ set-colors --all "$THEMES_DIR/$theme/kitty.conf" 2>/dev/null
fi

# Rofi
echo "@theme \"$HOME/.config/rofi/${rofi_theme}.rasi\"" > ~/.config/rofi/config.rasi

# Waybar
if [ -f "$THEMES_DIR/$theme/waybar.css" ]; then
    cp "$THEMES_DIR/$theme/waybar.css" ~/.config/waybar/style.css
    pkill waybar && waybar &
fi

notify-send -t 3000 "Thème" "Appliqué : $choice"
