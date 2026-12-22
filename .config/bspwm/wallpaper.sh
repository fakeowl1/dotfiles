#!/bin/sh

WALLPAPER_FILE="$HOME/.config/wallpaper/current"
WALLPAPER="$(cat "$WALLPAPER_FILE")"

feh --bg-scale "$WALLPAPER"
wal -i "$WALLPAPER" -n -e > /dev/null 2>&1 &
