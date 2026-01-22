#!/bin/bash

# This script manages the Do Not Disturb state for swayNotificationCenter
# and outputs the status in JSON format for the Waybar custom module.

# Path to the status file
STATUS_FILE="/tmp/swaync_dnd_status"

# --- Helper Functions ---

get_status() {
    if [ -f "$STATUS_FILE" ]; then
        head -n 1 "$STATUS_FILE" 2>/dev/null | tr -d '\n\r'
    else
        echo "off"
    fi
}

send_waybar_output() {
    local status
    status=$(get_status)
    local icon=""
    local class=""
    local tooltip=""

    if [ "$status" = "on" ]; then
        icon="󰂛"
        class="dnd-on"
        tooltip="Do Not Disturb: ON (Click to disable)"
    else
        icon="󰂚"
        class="dnd-off"
        tooltip="Do Not Disturb: OFF (Click to enable)"
    fi

    echo "{\"text\":\"$icon\", \"class\":\"$class\", \"tooltip\":\"$tooltip\"}"
}

toggle_dnd() {
    local current_state
    current_state=$(get_status)
    
    if [ "$current_state" = "on" ]; then
        # Turn DND OFF
        swaync-client --dnd-off 2>/dev/null
        echo "off" > "$STATUS_FILE"
    else
        # Turn DND ON
        swaync-client --dnd-on 2>/dev/null
        echo "on" > "$STATUS_FILE"
    fi
}

case "$1" in
    "toggle")
        toggle_dnd
        ;;
    "on")
        swaync-client --dnd-on 2>/dev/null
        echo "on" > "$STATUS_FILE"
        ;;
    "off")
        swaync-client --dnd-off 2>/dev/null
        echo "off" > "$STATUS_FILE"
        ;;
    *)
        send_waybar_output 2>/dev/null
        ;;
esac

exit 0
