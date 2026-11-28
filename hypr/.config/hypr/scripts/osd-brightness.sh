#!/usr/bin/env bash

BRI=$(brightnessctl -m | awk -F, '{print $4}' | head -n1 | tr -d '%')

if ((BRI < 10 )); then
  ICON="󰃞"
elif (( BRI < 20 )); then
  ICON="󰃝"
elif (( BRI < 50 )); then
  ICON="󰃟"
else
  ICON="󰃠"
fi
TEXT="${BRI}%"


echo "{\"text\": \"$ICON  $TEXT\"}" > $HOME/.cache/waybar-osd.json
pkill -RTMIN+10 waybar

# Auto-hide
(
  sleep 1.2
  echo '{"text": ""}' > $HOME/.cache/waybar-osd.json
  pkill -RTMIN+10 waybar
) &

