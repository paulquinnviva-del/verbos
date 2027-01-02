set -x
mkdir -p out
adb install -r android/app/build/outputs/apk/debug/app-debug.apk
adb shell am start -n com.verbiesta.app/.MainActivity
sleep 30
adb exec-out screencap -p > out/android-1.png
adb shell input tap 540 1900
sleep 5
adb exec-out screencap -p > out/android-2.png
adb logcat -d | grep -iE "Capacitor|chromium|Console|AndroidRuntime|FATAL" | tail -300 > out/android-log.txt || true
