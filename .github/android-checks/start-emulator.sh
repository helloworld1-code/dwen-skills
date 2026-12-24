#!/bin/bash
# Makes an Android phone emulator on a Linux machine, starts it, and waits until it is ready.
# Use: start-emulator.sh "system-images;android-36;google_apis;x86_64"
set -euo pipefail
image=$1
tools="$ANDROID_HOME/cmdline-tools/latest/bin"

# Lets this user use the processor's virtual machine support.
echo 'KERNEL=="kvm", GROUP="kvm", MODE="0666", OPTIONS+="static_node=kvm"' | sudo tee /etc/udev/rules.d/99-kvm.rules > /dev/null
sudo udevadm control --reload-rules
sudo udevadm trigger --name-match=kvm

# The emulator needs this sound library, even without sound.
sudo apt-get update -qq
sudo apt-get install -y -qq libpulse0 > /dev/null

"$tools/sdkmanager" --install "$image" emulator platform-tools > /dev/null
"$tools/avdmanager" create avd --force --name phone --package "$image" --device pixel_6
"$ANDROID_HOME/emulator/emulator" -accel-check
"$ANDROID_HOME/emulator/emulator" -version | sed -n 1p

nohup "$ANDROID_HOME/emulator/emulator" -avd phone -no-window -no-audio -no-boot-anim -no-snapshot -gpu swiftshader_indirect > "$RUNNER_TEMP/emulator.log" 2>&1 &

adb="$ANDROID_HOME/platform-tools/adb"
timeout 120 "$adb" wait-for-device
for _ in $(seq 1 120); do
  [ "$("$adb" shell getprop sys.boot_completed 2>/dev/null | tr -d '\r')" = 1 ] && ready=yes && break
  sleep 3
done
[ "${ready:-}" = yes ] || { echo "The emulator did not start"; tail -50 "$RUNNER_TEMP/emulator.log"; exit 1; }
"$adb" shell settings put global window_animation_scale 0
"$adb" shell settings put global transition_animation_scale 0
"$adb" shell settings put global animator_duration_scale 0
echo "Ready: Android $("$adb" shell getprop ro.build.version.release), API $("$adb" shell getprop ro.build.version.sdk)"
