set -x
mkdir -p out
U=$(xcrun simctl list devices available | grep -E "iPhone 1[5-9] \(" | head -1 | grep -oE "[0-9A-F-]{36}")
echo "simulator $U"
xcrun simctl boot "$U"; xcrun simctl bootstatus "$U" -b
APP=$(find build/Build/Products -name "App.app" -maxdepth 3 | head -1)
xcrun simctl install "$U" "$APP"
xcrun simctl launch "$U" com.verbiesta.app
sleep 35
xcrun simctl io "$U" screenshot out/ios-1.png
xcrun simctl spawn "$U" log show --last 3m --style compact --predicate 'process == "App"' 2>/dev/null | grep -iE "error|exception|console|⚡️" | tail -300 > out/ios-log.txt || true
