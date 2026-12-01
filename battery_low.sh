#!/bin/bash

while true; do
    battery=$(cat /sys/class/power_supply/BAT0/capacity)
    status=$(cat /sys/class/power_supply/BAT0/status)

    if [[ "$status" == "Discharging" && "$battery" -lt 25 ]]; then
        notify-send -u critical "Battery critical. Plug me in, daddy, I'm fading fast..." "Battery is at ${battery}%."
    fi

    sleep 30
done

