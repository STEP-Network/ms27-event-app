#!/bin/zsh
# End-to-end drive of the app against the REAL portal API on the Neon DEV branch.
#   tool/e2e_http.sh <device-id> <out-dir>
#
# Needs the portal repo next door (PORTAL_DIR, default ~/Desktop/v0-media-summit) with a
# `.env.local` holding DATABASE_URL_DEV / DATABASE_URL_DEV_POOLED (the dev branch) and
# APP_PROD_DB_ENDPOINT (so the portal's test helpers can refuse production). The file is
# read line by line, never sourced, and nothing from it is printed.
#
# What it does:
#   1. E2E_START_API=1 → starts `next dev -p $E2E_API_PORT` (default 3300) with the dev-branch
#      URLs, FCM dry run, mail off, CM disabled; waits for /health; stops only that process
#      at the end. Otherwise expects a server already listening on E2E_API_URL.
#   2. Creates the ZZ-TEST-E2E fixtures (meeting location + ended session) with the portal's
#      scripts/app-e2e-fixtures.ts and resets E2E_EMAIL's account to its first-launch state
#      (onboarding open, no work type / interests) so the setup step runs every time.
#   3. Runs integration_test/e2e_http_test.dart through tool/drive_shots.sh and answers its
#      code requests: the test prints `E2E NEED_CODE <email> <nonce> start|nostart`, this
#      script mints (start) or reads back (nostart) the code with scripts/app-e2e-code.ts —
#      dev branch only, codes are HMAC-hashed and recovered with the server's pepper — and
#      writes it to $OUT/handoff/<nonce>, served to the device by a local file server on
#      E2E_HANDOFF_PORT (default 3301). The server only honours the newest code per email and
#      the UI's "Send code" mints one, which is why codes cannot be passed up front.
#   4. Cleans the fixtures up (and hides the second account again) whatever happened.
#
# Environment:
#   E2E_EMAIL / E2E_SECOND_EMAIL   seeded demo tickets (default mette.holm@ / jonas.sorensen@example.com)
#   E2E_API_PORT                   port for the server this script starts (default 3300)
#   E2E_API_URL                    base URL the HOST uses (default http://localhost:$E2E_API_PORT)
#   E2E_API_BASE_URL               base URL the DEVICE uses (default derived: localhost on iOS,
#                                  10.0.2.2 on the Android emulator) + /api/v1
#   E2E_HANDOFF_PORT               code hand-off file server port (default 3301)
#   MS27_PLATFORM                  ios | android (default like tool/drive_shots.sh)
#   MS27_DRIVE_ARGS                extra dart-defines passed through to the drive
set -u
DEV=${1:?device id}; OUT=${2:?out dir}; mkdir -p "$OUT"
HERE=$(cd "$(dirname "$0")/.." && pwd)
PORTAL_DIR=${PORTAL_DIR:-$HOME/Desktop/v0-media-summit}
E2E_EMAIL=${E2E_EMAIL:-mette.holm@example.com}
E2E_SECOND_EMAIL=${E2E_SECOND_EMAIL:-jonas.sorensen@example.com}
PORT=${E2E_API_PORT:-3300}
HANDOFF_PORT=${E2E_HANDOFF_PORT:-3301}
HOST_URL=${E2E_API_URL:-http://localhost:$PORT}
PLATFORM=${MS27_PLATFORM:-$([[ $DEV == emulator-* ]] && echo android || echo ios)}
DEVICE_HOST=localhost
[[ $PLATFORM == android ]] && DEVICE_HOST=10.0.2.2
E2E_API_BASE_URL=${E2E_API_BASE_URL:-http://$DEVICE_HOST:$PORT/api/v1}
CODE_URL="http://$DEVICE_HOST:$HANDOFF_PORT"

envval() {
  # Last assignment wins; surrounding quotes stripped. Never echoed.
  local key="$1" line val=""
  while IFS= read -r line || [[ -n $line ]]; do
    case "$line" in "$key="*) val="${line#*=}" ;; esac
  done < "$PORTAL_DIR/.env.local"
  val="${val%\"}"; val="${val#\"}"; val="${val%\'}"; val="${val#\'}"
  printf '%s' "$val"
}
[[ -f $PORTAL_DIR/.env.local ]] || { echo "e2e: $PORTAL_DIR/.env.local not found" >&2; exit 2; }
DEV_URL=$(envval DATABASE_URL_DEV); POOLED_URL=$(envval DATABASE_URL_DEV_POOLED)
[[ -n $DEV_URL && -n $POOLED_URL ]] || { echo "e2e: DATABASE_URL_DEV / DATABASE_URL_DEV_POOLED missing in .env.local (see docs/attendee-app.md)" >&2; exit 2; }
export APP_TEST_DATABASE_URL="$DEV_URL" APP_SMOKE_BASE_URL="$HOST_URL"
unset DATABASE_URL DATABASE_URL_UNPOOLED

API_PID=""; HANDOFF_PID=""; WATCH_PID=""
cleanup() {
  [[ -n $WATCH_PID ]] && kill "$WATCH_PID" 2>/dev/null
  [[ -n $HANDOFF_PID ]] && kill "$HANDOFF_PID" 2>/dev/null
  rm -rf "$OUT/handoff"
  echo "e2e: cleaning fixtures"
  (cd "$PORTAL_DIR" && pnpm exec tsx scripts/app-e2e-fixtures.ts cleanup --second-email "$E2E_SECOND_EMAIL") || echo "e2e: fixture cleanup failed" >&2
  if [[ -n $API_PID ]] && kill -0 "$API_PID" 2>/dev/null; then
    echo "e2e: stopping API (pid $API_PID)"
    kill "$API_PID" 2>/dev/null; sleep 2; kill -9 "$API_PID" 2>/dev/null
  fi
}
trap cleanup EXIT

if [[ ${E2E_START_API:-0} == 1 ]]; then
  echo "e2e: starting API on port $PORT (log $OUT/api.log)"
  (cd "$PORTAL_DIR" && DATABASE_URL="$POOLED_URL" DATABASE_URL_UNPOOLED="$DEV_URL" FCM_MODE=dry PORTAL_EMAIL_MODE=off PORTAL_CM_DISABLED=1 APP_JOBS_KICK=1 \
    exec pnpm exec next dev -p "$PORT" > "$OUT/api.log" 2>&1) &
  API_PID=$!
fi
for i in {1..60}; do
  curl -sf -m 5 "$HOST_URL/api/v1/health" > /dev/null 2>&1 && break
  sleep 3
  [[ $i == 60 ]] && { echo "e2e: API at $HOST_URL never answered /health" >&2; exit 1; }
done
echo "e2e: API healthy at $HOST_URL; device uses $E2E_API_BASE_URL, codes from $CODE_URL"

# Code hand-off: file server + watcher on the drive log.
rm -rf "$OUT/handoff"; mkdir -p "$OUT/handoff"
(cd "$OUT/handoff" && exec python3 -m http.server "$HANDOFF_PORT" --bind 127.0.0.1 > /dev/null 2>&1) &
HANDOFF_PID=$!
LOG="$OUT/drive.log"; : > "$LOG"
(
  while true; do
    grep -o "E2E NEED_CODE [^ ]* [^ ]* [a-z]*" "$LOG" 2>/dev/null | while read -r _ _ email nonce mode; do
      [[ -e "$OUT/handoff/$nonce" || -e "$OUT/handoff/$nonce.tmp" || -e "$OUT/handoff/$nonce.failed" ]] && continue
      : > "$OUT/handoff/$nonce.tmp"
      flag=""; [[ $mode == nostart ]] && flag="--no-start"
      if code=$(cd "$PORTAL_DIR" && pnpm exec tsx scripts/app-e2e-code.ts "$email" $flag 2>>"$OUT/handoff.err"); then
        printf '%s' "$code" > "$OUT/handoff/$nonce.tmp" && mv "$OUT/handoff/$nonce.tmp" "$OUT/handoff/$nonce"
        echo "e2e: code handed to the device for $email ($mode)"
      else
        mv "$OUT/handoff/$nonce.tmp" "$OUT/handoff/$nonce.failed"
        echo "e2e: could not obtain a code for $email ($mode) — see $OUT/handoff.err" >&2
      fi
    done
    sleep 1
  done
) &
WATCH_PID=$!

# Both emails: `create` now mints the two demo tickets the drive signs in
# with, rather than assuming a seed left them lying about (2026-12-17).
FIX=$(cd "$PORTAL_DIR" && pnpm exec tsx scripts/app-e2e-fixtures.ts create --reset-account "$E2E_EMAIL" --second-email "$E2E_SECOND_EMAIL") || { echo "e2e: fixture creation failed" >&2; exit 1; }
SESSION_ID=$(printf '%s' "$FIX" | sed -E 's/.*"sessionId":"([^"]+)".*/\1/')
TALK_ID=$(printf '%s' "$FIX" | sed -E 's/.*"talkId":"([^"]+)".*/\1/')
MASTERCLASS_ID=$(printf '%s' "$FIX" | sed -E 's/.*"masterclassId":"([^"]+)".*/\1/')
# Her own check-in QR, so the drive can scan it AS the stand (2026-12-17). The
# fixture used to plant the pending lead row itself; now it only makes the
# stand and promotes the second account to its staff, and the scan is a real
# `POST /leads/scan`.
QR_PAYLOAD=$(printf '%s' "$FIX" | sed -E 's/.*"qrPayload":"([^"]+)".*/\1/')
echo "e2e: fixtures $FIX"

MS27_DRIVE_TARGET=integration_test/e2e_http_test.dart MS27_PLATFORM=$PLATFORM \
  MS27_DRIVE_ARGS="--dart-define=BACKEND=http --dart-define=API_BASE_URL=$E2E_API_BASE_URL --dart-define=E2E_CODE_URL=$CODE_URL --dart-define=E2E_EMAIL=$E2E_EMAIL --dart-define=E2E_SECOND_EMAIL=$E2E_SECOND_EMAIL --dart-define=E2E_ENDED_SESSION_ID=$SESSION_ID --dart-define=E2E_TALK_ID=$TALK_ID --dart-define=E2E_MASTERCLASS_ID=$MASTERCLASS_ID --dart-define=E2E_SCAN_QR=$QR_PAYLOAD ${MS27_DRIVE_ARGS:-}" \
  "$HERE/tool/drive_shots.sh" "$DEV" "$OUT"
RC=$?
[[ $RC == 0 ]] && echo "e2e: PASSED" || echo "e2e: FAILED (see $OUT/drive.log)"
exit $RC
