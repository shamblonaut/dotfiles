#!/usr/bin/env bash

# Font Awesome icons:
#   = Full (100%)
#   = 75%
#   = 50%
#   = 25%
#   = Warning (low)
#   = Charging

# Get the first battery path
battery_path=$(echo /sys/class/power_supply/BAT*)

if [[ ! -d "$battery_path" ]]; then
  exit 0 # No battery found
fi

capacity=$(cat "$battery_path/capacity")
status=$(cat "$battery_path/status")

# Determine icon
icon=""
if [[ "$status" == "Charging" ]]; then
  icon=""
elif ((capacity <= 10)); then
  icon=""
elif ((capacity <= 25)); then
  icon=""
elif ((capacity <= 50)); then
  icon=""
elif ((capacity <= 75)); then
  icon=""
else
  icon=""
fi

# Compose output
output="$icon   $capacity%"

# # Optionally add "remaining" if discharging
# if [[ "$status" == "Discharging" ]]; then
#   output+=" remaining"
# fi

echo "$output"
