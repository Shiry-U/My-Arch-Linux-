#!/usr/bin/env bash
WALL_DIR="/home/marcus/Stuff/HDD/Wallpapers"
SCHEME_DIR="$HOME/.config/wallust/schemes"

# Lista imagens e abre no Wofi
SELECTED=$(find "$WALL_DIR" -maxdepth 2 -type f \( -iname "*.jpg" -o -iname "*.png" -o -iname "*.webp" \) -printf "%f\n" | sort | wofi --dmenu --prompt "Wallpaper")
[ -z "$SELECTED" ] && exit 0

FULL_PATH=$(find "$WALL_DIR" -maxdepth 2 -type f -name "$SELECTED" | head -n 1)

# Aplica o wallpaper com transição do awww
awww img "$FULL_PATH" --transition-type grow --transition-pos 0.5,0.5 --transition-fps 60

# Regra híbrida: tema manual vs wallust automático
if [[ "$SELECTED" == *"king-crimson-red"* ]]; then
    wallust cs "$SCHEME_DIR/red-crimson.json"
else
    wallust run "$FULL_PATH"
fi

# Recarrega os aplicativos para aplicar as novas cores
killall -SIGUSR2 waybar 2>/dev/null
swaync-client -rs 2>/dev/null
killall -SIGUSR1 kitty 2>/dev/null
