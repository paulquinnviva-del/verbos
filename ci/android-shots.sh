set -x
mkdir -p out
adb shell settings put global hide_error_dialogs 1
adb install -r android/app/build/outputs/apk/debug/app-debug.apk
adb shell am start -n com.verbiesta.app/.MainActivity
sleep 30
adb exec-out screencap -p > out/android-1.png
adb shell input keyevent KEYCODE_BACK; sleep 1; adb shell am start -n com.verbiesta.app/.MainActivity; sleep 3
adb exec-out screencap -p > out/android-1b.png
adb shell input tap 540 1980
sleep 5
adb exec-out screencap -p > out/android-2.png
adb logcat -d | grep -iE "Capacitor|chromium|Console|AndroidRuntime|FATAL" | tail -300 > out/android-log.txt || true
