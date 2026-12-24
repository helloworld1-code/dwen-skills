#!/bin/bash
# Starts an iPhone 17 simulator, waits until it is ready, and saves its ID for the next steps.
set -euo pipefail
device=""
for attempt in $(seq 1 20); do
  device=$(xcrun simctl list devices available --json |
    jq -r '[.devices | to_entries[] | select(.key | contains("iOS")) | .value[] | select(.name == "iPhone 17")] | last | .udid // empty')
  [ -n "$device" ] && break
  echo "No iPhone 17 yet (try $attempt)"
  sleep 15
done
[ -n "$device" ] || { echo "No iPhone 17 simulator found"; xcrun simctl list; exit 1; }
xcrun simctl boot "$device"
xcrun simctl bootstatus "$device" -b > /dev/null
echo "DEVICE=$device" >> "$GITHUB_ENV"
echo "Ready: $device"
