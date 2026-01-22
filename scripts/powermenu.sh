#!/bin/bash

# Optional padding for centered / indented look
padding="\t\t\t  "

# Menu entries with icons + padding
entries="$padding Reboot\n$padding Shutdown"

# Show menu
selected=$(echo -e "$entries" | wofi --dmenu --prompt "Power Menu")

# Extract the LAST word (safer than using $2)
choice=$(echo "$selected" | awk '{print $NF}')

case "$choice" in
  Reboot)
    systemctl reboot ;;
  Shutdown)
    systemctl poweroff ;;
  *)
    exit 0 ;;
esac
