#!/bin/zsh
# Runs the integration flow on an iOS simulator and grabs a host-side screenshot
# each time the test prints `SHOT <name>` (see integration_test/app_flow_test.dart).
#   tool/drive_shots.sh <simulator-udid> <out-dir>
set -u
UDID=$1; OUT=$2; mkdir -p "$OUT"
LOG="$OUT/drive.log"; : > "$LOG"
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/app_flow_test.dart \
  -d "$UDID" --dart-define-from-file=env/dev.json > "$LOG" 2>&1 &
DRIVE=$!
seen=""
while kill -0 $DRIVE 2>/dev/null; do
  for name in $(grep -o "flutter: SHOT [a-z0-9-]*" "$LOG" | awk '{print $3}'); do
    case " $seen " in *" $name "*) ;; *)
      seen="$seen $name"
      sleep 1.2
      xcrun simctl io "$UDID" screenshot "$OUT/$name.png" >/dev/null 2>&1 && echo "captured $name";;
    esac
  done
  sleep 0.5
done
wait $DRIVE; code=$?
grep -E "All tests passed|Some tests failed" "$LOG"
echo "DRIVE EXIT $code"
exit $code
