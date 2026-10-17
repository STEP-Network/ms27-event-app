#!/bin/zsh
# Runs an integration flow on a simulator/emulator and grabs a host-side screenshot
# each time the test prints `SHOT <name>` (see integration_test/*_test.dart).
#   tool/drive_shots.sh <device-id> <out-dir>
# Environment:
#   MS27_DRIVE_TARGET  test file (default integration_test/app_flow_test.dart)
#   MS27_DRIVE_ARGS    extra `flutter drive` args, e.g. "--dart-define=THEME=dark --dart-define=TEXT_SCALE=2.0"
#   MS27_PLATFORM      ios | android (default: android when the device id starts with "emulator-")
set -u
DEV=$1; OUT=$2; mkdir -p "$OUT"
TARGET=${MS27_DRIVE_TARGET:-integration_test/app_flow_test.dart}
PLATFORM=${MS27_PLATFORM:-$([[ $DEV == emulator-* ]] && echo android || echo ios)}
ADB=${ADB:-$(command -v adb || true)}
if [[ -z $ADB ]]; then
  for d in "${ANDROID_SDK_ROOT:-}" "${ANDROID_HOME:-}" "$HOME/Library/Android/sdk" /opt/homebrew/share/android-commandlinetools; do
    [[ -x "$d/platform-tools/adb" ]] && ADB="$d/platform-tools/adb" && break
  done
fi
LOG="$OUT/drive.log"; : > "$LOG"
flutter drive --driver=test_driver/integration_test.dart --target="$TARGET" \
  -d "$DEV" --dart-define-from-file=env/dev.json ${=MS27_DRIVE_ARGS:-} > "$LOG" 2>&1 &
DRIVE=$!
capture() {
  if [[ $PLATFORM == android ]]; then
    "$ADB" -s "$DEV" exec-out screencap -p > "$OUT/$1.png" 2>/dev/null
  else
    xcrun simctl io "$DEV" screenshot "$OUT/$1.png" >/dev/null 2>&1
  fi
}
seen=""
while kill -0 $DRIVE 2>/dev/null; do
  for name in $(grep -o "SHOT [a-z0-9-]*" "$LOG" | awk '{print $2}'); do
    case " $seen " in *" $name "*) ;; *)
      seen="$seen $name"
      sleep 1.2
      capture "$name" && echo "captured $name";;
    esac
  done
  sleep 0.5
done
wait $DRIVE; code=$?
grep -E "All tests passed|Some tests failed" "$LOG"
echo "DRIVE EXIT $code"
exit $code
