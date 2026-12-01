#!/usr/bin/env bash
set -x
OUT=screenshots; mkdir -p "$OUT"
PKG=com.quantumbilling.quantumchess
adb shell settings put secure immersive_mode_confirmations confirmed
adb shell svc wifi disable
adb shell svc data disable
sleep 3
adb shell ping -c 1 -W 2 8.8.8.8 && echo "NETWORK STILL UP" || echo "network is off"
adb install -r "$(ls out/*.apk | head -1)"
shot() { sleep "${2:-6}"; adb exec-out screencap -p > "$OUT/$1.png"; }
adb shell settings put system accelerometer_rotation 0
adb shell settings put system user_rotation 1          # landscape
adb shell monkey -p "$PKG" -c android.intent.category.LAUNCHER 1
shot offline_01_launch 25
shot offline_02_after_wait 20
adb logcat -d | grep -iE "chromium|console|stockfish|quantum" | tail -60 > "$OUT/logcat.txt"
ls -la "$OUT"
