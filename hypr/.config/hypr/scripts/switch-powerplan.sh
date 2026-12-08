#!/bin/bash

menu=$(printf "Balanced\nPerformance\nPowersave" | fuzzel --dmenu --lines=3 --width=40)
terminal=$(cat ~/.config/hypr/vars/terminal)

case "$menu" in
    Balanced) $terminal -e ~/.config/hypr/scripts/powerplan.sh balanced ;;
    Performance) $terminal -e ~/.config/hypr/scripts/powerplan.sh performance ;;
    Powersave) $terminal -e ~/.config/hypr/scripts/powerplan.sh power-saver ;;
esac

