#!/bin/sh

SOURCE="@DEFAULT_AUDIO_SOURCE@"

if wpctl get-volume "$SOURCE" | grep -q '\[MUTED\]'; then
    wpctl set-mute "$SOURCE" 0
    echo ""
else
    wpctl set-mute "$SOURCE" 1
    echo ""
fi
