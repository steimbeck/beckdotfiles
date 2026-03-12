#!/bin/bash
ROFI_DIR="$HOME/.config/rofi"
THEMES_DIR="$HOME/.config/themes"
CURRENT_THEME_FILE="$ROFI_DIR/.current_theme"

current=$(cat "$CURRENT_THEME_FILE" 2>/dev/null || echo "catppuccin")
switcher_theme="$ROFI_DIR/${current}.rasi"

themes=(
    "  Tokyo Night:tokyonight:tokyo-night"
    "  Catppuccin:catppuccin:catppuccin"
    "  Rose Pine:rosepine:rose-pine"
    "  Dracula:dracula:dracula"
)

menu=""
for t in "${themes[@]}"; do
    name="${t%%:*}"
    key=$(echo "$t" | cut -d: -f2)
    if [[ "$key" == "$current" ]]; then
        menu+="$name ✓\n"
    else
        menu+="$name\n"
    fi
done

choice=$(echo -e "$menu" | rofi -dmenu -p " Thème" -theme "$switcher_theme")
[ -z "$choice" ] && exit

for t in "${themes[@]}"; do
    name="${t%%:*}"
    key=$(echo "$t" | cut -d: -f2)
    theme_dir=$(echo "$t" | cut -d: -f3)

    if echo "$choice" | grep -q "${name% ✓}"; then
        # Sauvegarder
        echo "$key" > "$CURRENT_THEME_FILE"

        # Rofi
        echo "@theme \"$ROFI_DIR/${key}.rasi\"" > "$ROFI_DIR/config.rasi"

        # Hyprland
        if [ -f "$THEMES_DIR/$theme_dir/hyprland.conf" ]; then
            cp "$THEMES_DIR/$theme_dir/hyprland.conf" ~/.config/hypr/theme.conf
            hyprctl reload
        fi

        # Kitty
        if [ -f "$THEMES_DIR/$theme_dir/kitty.conf" ]; then
            sed -i "s|include .*|include $THEMES_DIR/$theme_dir/kitty.conf|" ~/.config/kitty/kitty.conf
            kitty @ set-colors --all "$THEMES_DIR/$theme_dir/kitty.conf" 2>/dev/null
        fi

        # Waybar
        if [ -f "$THEMES_DIR/$theme_dir/waybar.css" ]; then
            cp "$THEMES_DIR/$theme_dir/waybar.css" ~/.config/waybar/style.css
            pkill waybar && waybar &
        fi
       # Wallpaper aléatoire
       wallpaper_file="$THEMES_DIR/$theme_dir/wallpapers.txt"
      if [ -f "$wallpaper_file" ]; then
       wallpaper=$(shuf -n 1 "$wallpaper_file")
       swww img "$wallpaper" --transition-type fade --transition-duration 1
      fi
       # Mako
        if [ -f "$THEMES_DIR/$theme_dir/mako" ]; then
            cp "$THEMES_DIR/$theme_dir/mako" ~/.config/mako/config
            makoctl reload
        fi
        notify-send -t 2000 "Thème" "Appliqué : $name"
        break
    fi
   
 
done


