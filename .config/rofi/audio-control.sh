#!/bin/bash
theme="$HOME/.config/rofi/tokyonight.rasi"

# Volume actuel
current_vol=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | awk '{print int($2*100)}')
mute_state=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -c MUTED)

if [ "$mute_state" -gt 0 ]; then
    vol_label="  Volume : $current_vol% (muet)"
else
    vol_label="  Volume : $current_vol%"
fi

menu="$vol_label\n  Mute toggle\n  Sortie audio\n  Microphone"

choice=$(echo -e "$menu" | rofi -dmenu -p " Audio" -theme "$theme")

case "$choice" in
    *"Volume"*)
        vol=$(printf "100\n90\n80\n70\n60\n50\n40\n30\n20\n10\n0" | rofi -dmenu -p " Volume" -theme "$theme")
        [ -n "$vol" ] && wpctl set-volume @DEFAULT_AUDIO_SINK@ ${vol}%
        notify-send -t 2000 "Audio" "Volume : ${vol}%"
        ;;
    *"Mute"*)
        wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle
        if wpctl get-volume @DEFAULT_AUDIO_SINK@ | grep -q MUTED; then
            notify-send -t 2000 "Audio" " Muet"
        else
            notify-send -t 2000 "Audio" " Son activé"
        fi
        ;;
    *"Sortie"*)
        outputs=$(wpctl status | grep -A50 "Sinks:" | grep -E "^\s+[0-9]+" | sed 's/^\s*//')
        out_choice=$(echo "$outputs" | rofi -dmenu -p " Sortie" -theme "$theme")
        [ -z "$out_choice" ] && exit
        out_id=$(echo "$out_choice" | grep -oP '^\d+')
        [ -n "$out_id" ] && wpctl set-default "$out_id" && notify-send -t 2000 "Audio" "Sortie changée"
        ;;
    *"Micro"*)
        inputs=$(wpctl status | grep -A50 "Sources:" | grep -E "^\s+[0-9]+" | sed 's/^\s*//')
        mic_choice=$(echo "$inputs" | rofi -dmenu -p " Micro" -theme "$theme")
        [ -z "$mic_choice" ] && exit
        mic_id=$(echo "$mic_choice" | grep -oP '^\d+')
        [ -n "$mic_id" ] && wpctl set-default "$mic_id" && notify-send -t 2000 "Audio" "Micro changé"
        ;;
esac
