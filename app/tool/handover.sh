#!/bin/zsh
# Leave the app running on the simulator against the real portal API, so a
# person can click through it and watch a change in the admin reach the phone.
#
#   tool/handover.sh <device-id> [email]      start everything, print the code
#   tool/handover.sh --code [email]           read back the code the app just asked for
#   tool/handover.sh --new-code [email]       mint a fresh one instead
#   tool/handover.sh --stop                   stop the API this script started
#
# Same wiring as tool/e2e_http.sh — the Neon DEV branch, mail off, FCM dry,
# ConferenceManager disabled — but it does not end: the server keeps running
# on $HANDOVER_PORT (default 3400, which is ours; 3000/3100 belong to whoever
# else is working) and serves BOTH the API the app talks to and the admin a
# browser opens. The app is installed and launched rather than run under
# `flutter run`, so it stays up when this script returns.
#
# The sign-in code is minted the same way the drive does it: POST /auth/start,
# then recovered from the dev branch with the server's pepper. It works only
# against a dev branch, by construction.
set -u
HERE=$(cd "$(dirname "$0")/.." && pwd)
PORTAL_DIR=${PORTAL_DIR:-$HOME/Desktop/v0-media-summit}
PORT=${HANDOVER_PORT:-3400}
HOST_URL="http://localhost:$PORT"
PIDFILE="${TMPDIR:-/tmp}/ms27-handover-$PORT.pid"
LOGFILE="${TMPDIR:-/tmp}/ms27-handover-$PORT.log"

envval() {
  local key="$1" line val=""
  while IFS= read -r line || [[ -n $line ]]; do
    case "$line" in "$key="*) val="${line#*=}" ;; esac
  done < "$PORTAL_DIR/.env.local"
  val="${val%\"}"; val="${val#\"}"; val="${val%\'}"; val="${val#\'}"
  printf '%s' "$val"
}

stop() {
  if [[ -f $PIDFILE ]]; then
    local pid; pid=$(cat "$PIDFILE")
    # Only ever the process this script started, never anything else listening.
    if kill -0 "$pid" 2>/dev/null; then
      echo "handover: stopping the API (pid $pid)"
      kill "$pid" 2>/dev/null; sleep 2; kill -9 "$pid" 2>/dev/null
    fi
    rm -f "$PIDFILE"
  else
    echo "handover: nothing to stop (no $PIDFILE)"
  fi
}

[[ ${1:-} == --stop ]] && { stop; exit 0; }

[[ -f $PORTAL_DIR/.env.local ]] || { echo "handover: $PORTAL_DIR/.env.local not found" >&2; exit 2; }
DEV_URL=$(envval DATABASE_URL_DEV); POOLED_URL=$(envval DATABASE_URL_DEV_POOLED)
[[ -n $DEV_URL && -n $POOLED_URL ]] || { echo "handover: DATABASE_URL_DEV / DATABASE_URL_DEV_POOLED missing" >&2; exit 2; }
export APP_TEST_DATABASE_URL="$DEV_URL" APP_SMOKE_BASE_URL="$HOST_URL"
unset DATABASE_URL DATABASE_URL_UNPOOLED

# Mint a code (POST /auth/start) or read back the newest one. Tapping "Send
# code" in the app mints its own and supersedes anything minted here, which is
# why reading back is the mode to use once somebody is on the code screen.
code_for() {
  local email="$1"
  (cd "$PORTAL_DIR" && pnpm exec tsx scripts/app-e2e-code.ts "$email")
}

code_read() {
  local email="$1"
  (cd "$PORTAL_DIR" && pnpm exec tsx scripts/app-e2e-code.ts "$email" --no-start)
}

ensure_api() {
  if curl -sf -m 5 "$HOST_URL/api/v1/health" > /dev/null 2>&1; then
    echo "handover: API already answering at $HOST_URL"
    return
  fi
  echo "handover: starting the API and admin on $PORT (log $LOGFILE)"
  (cd "$PORTAL_DIR" && DATABASE_URL="$POOLED_URL" DATABASE_URL_UNPOOLED="$DEV_URL" \
    FCM_MODE=dry APNS_MODE=dry PORTAL_EMAIL_MODE=off PORTAL_CM_DISABLED=1 APP_JOBS_KICK=1 \
    exec pnpm exec next dev -p "$PORT" > "$LOGFILE" 2>&1) &
  echo $! > "$PIDFILE"
  for i in {1..60}; do
    curl -sf -m 5 "$HOST_URL/api/v1/health" > /dev/null 2>&1 && return
    sleep 3
  done
  echo "handover: the API never answered /health — see $LOGFILE" >&2
  exit 1
}

if [[ ${1:-} == --code || ${1:-} == --new-code ]]; then
  EMAIL=${2:-mette.holm@example.com}
  ensure_api
  if [[ $1 == --code ]]; then
    echo "handover: the code $EMAIL was last sent: $(code_read "$EMAIL")"
  else
    echo "handover: a fresh code for $EMAIL: $(code_for "$EMAIL")"
  fi
  exit 0
fi

DEV=${1:?device id}
EMAIL=${2:-mette.holm@example.com}
ensure_api

echo "handover: building and installing the app (BACKEND=http → $HOST_URL)"
cd "$HERE"
flutter build ios --simulator --debug \
  --dart-define-from-file=env/dev.json \
  --dart-define=BACKEND=http \
  --dart-define=API_BASE_URL="$HOST_URL/api/v1" || exit 1
APP=$(ls -d build/ios/iphonesimulator/*.app | head -1)
xcrun simctl boot "$DEV" 2>/dev/null
xcrun simctl install "$DEV" "$APP" || exit 1
BUNDLE=$(/usr/libexec/PlistBuddy -c 'Print :CFBundleIdentifier' "$APP/Info.plist")
# A fresh start every time: the point is to see the first run, consent and all.
xcrun simctl uninstall "$DEV" "$BUNDLE" > /dev/null 2>&1
xcrun simctl install "$DEV" "$APP" || exit 1
open -a Simulator
xcrun simctl launch "$DEV" "$BUNDLE" || exit 1

echo
echo "handover: the app is running on the simulator."
echo "  sign in with   $EMAIL  (Find my ticket by email)"
echo "  then           tool/handover.sh --code $EMAIL   for the code it just sent"
echo "                 — tapping Send code mints a new one, so read it back after, not before"
echo "  admin          $HOST_URL/partner-portal/admin/app"
echo "  stop it with   tool/handover.sh --stop"
