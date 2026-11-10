#!/bin/sh

choice=$(printf '%s\n' "Lock" "Suspend" "Log out" "Reboot" "Power off" | fuzzel --dmenu --prompt "Power: ") || exit 0

if [ "$choice" != "Lock" ]; then
    confirm=$(printf '%s\n' "Cancel" "Run: $choice" | fuzzel --dmenu --prompt "Confirm: ") || exit 0
    [ "$confirm" = "Run: $choice" ] || exit 0
fi

case "$choice" in
    Lock) pidof hyprlock >/dev/null || hyprlock ;;
    Suspend) systemctl suspend ;;
    "Log out") hyprctl dispatch exit ;;
    Reboot) systemctl reboot ;;
    "Power off") systemctl poweroff ;;
esac
