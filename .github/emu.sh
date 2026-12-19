#!/bin/bash
adb install -r traduction/build/app/outputs/flutter-apk/app-release.apk
adb logcat -c
adb shell monkey -p com.rmb.traduction -c android.intent.category.LAUNCHER 1
sleep 20
adb logcat -d > logcat.txt
echo "=== FATAL / AndroidRuntime ==="
grep -n -A 40 "FATAL EXCEPTION" logcat.txt | head -120
echo "=== process died / Fatal signal ==="
grep -n -E "Fatal signal|has died|Process com.rmb.traduction" logcat.txt | head -20
echo "=== launch result ==="
grep -n -E "Displayed com.rmb.traduction" logcat.txt | head -5
exit 0
