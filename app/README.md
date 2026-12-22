# Media Summit '27 attendee app

Flutter app (iOS 16+, Android 7+ / API 24) for the Media Summit '27 attendees: programme, My day,
offline QR ticket, meetings, chat, share kit, ratings, live Q&A, leads and door scan. The spec is
`../KRAVSPEC.md`, the design source of truth `../prototype/ms27-app-prototype.html`. The API,
database and admin screens live in the partner-portal repo (`~/Desktop/v0-media-summit`).

## Run modes

| Mode | Command | Backend |
|---|---|---|
| Mock (default, no server) | `flutter run --dart-define-from-file=env/dev.json` | In-memory `MockServer` seeded from `assets/mock/*.json`, scripted pushes, latency 250–600 ms |
| Portal API locally | `flutter run --dart-define-from-file=env/dev.json --dart-define=BACKEND=http --dart-define=API_BASE_URL=http://localhost:3000/api/v1` | `pnpm dev` in the portal repo (Android emulator: use `http://10.0.2.2:3000/api/v1`) |
| Production | `flutter build … --dart-define-from-file=env/prod.json` | `https://mediasummit.io/api/v1` |

`env/*.json` hold only flavour, backend kind and public URLs. Anything secret goes in
`env/*.local.json` (git-ignored) or on the server; nothing in this repo is a credential.

### Dev-only `--dart-define` overrides

All of these are ignored unless `FLAVOR=dev` **and** the build is not a release build
(`Env.showDevTools`), so a mis-flagged store build cannot pick them up.

| Define | Effect |
|---|---|
| `THEME=dark` / `light` | Forces the appearance (the persisted setting is ignored) |
| `TEXT_SCALE=1.3` / `2.0` | Forces `MediaQuery.textScaler` |
| `REDUCE_MOTION=true` | Forces `MediaQuery.disableAnimations` (strip stops rotating, live badge stops pulsing) |
| `MOCK_OFFLINE=true` | Boots the mock backend with no network; every call fails as a transport error |
| `EVENT_CLOCK_OVERRIDE=true` | Enables the clock chips under More → Prototype controls. The dev clock is a full date-time override (`OverridableEventClock.setOverride`); the chips pin it to 2027-01-28 HH:MM Europe/Copenhagen, "After the event" to the midnight that follows |

More → Prototype controls (dev builds, mock backend) also has an **Offline (mock)** toggle: on →
reads come from Drift, writes queue in the outbox; off → the outbox drains in order and sync runs.

## Architecture in one paragraph

Cache-first: screens read Drift streams; `SyncEngine` polls `GET /content/manifest` on start,
resume, reconnect and every 60 s, pulling only the collections whose version changed (ETag /
`updated_since`). Writes are optimistic: local row + `outbox` row (priority FIFO, `Idempotency-Key`
= outbox id, exponential backoff capped at 10 min; transport errors never exhaust the attempts;
`drainNow()` on reconnect). Terminal 4xx → revert + toast (e.g. 409 `session_full`). Repositories
sit on an `<X>Api` seam with `Http<X>Api` (Dio) and `Mock<X>Api` implementations. Dates and times
are rendered with `EventFormat` (Europe/Copenhagen, active locale, 24 h).

### Time model

`Session.startsAt` / `endsAt` are absolute instants (UTC `DateTime`, exactly what `GET /program`
sends; Drift stores them as unix seconds and the DAO hands them back as UTC). Live / past / next-up,
clash detection, My day items, reminders (start − lead) and the `.ics` export all compare instants,
so the phone's zone is irrelevant and a session on another calendar day simply sorts after the
event day; the programme groups it under its own sticky header with the date ("09:00 · Fri 29
Jan"). Labels (`startLabel`, `timeRange`, time headers, kit `{sessWhere}`) are rendered on the event
clock through `EventFormat.hhmm`. Only the meeting window stays in minutes of the event day — the
API defines it that way (`event_config.meetingHours`) — and `Meeting` exposes `startsAt` /
`endsAt` on top. The mock fixtures keep their `t` / `e` `HH:MM` strings; `MockServer` anchors them
to `event_config.eventDate` at load (`Session.fromPrototypeJson(…, day:)`), so the mock drives run
unchanged on 28 January 2027.

### Transport resilience

The Dio chain ends with `RetryInterceptor`: a `GET` that fails with a transport error or a 5xx is
sent once more after a 250–750 ms jitter (one line in the debug log, path only). Nothing else is
retried there — writes go through the outbox with `Idempotency-Key` and its own backoff, and
non-outbox writes (auth, device registration) must surface their first failure. `test/unit/
retry_interceptor_test.dart` covers it with the fake adapter.

## Checks

```sh
flutter analyze          # 0 issues expected (riverpod_lint runs inside the analyzer)
flutter test             # unit + widget + golden (goldens on macOS only)
dart run build_runner build --delete-conflicting-outputs   # after changing freezed/riverpod/drift code
flutter gen-l10n         # after editing lib/app/l10n/app_{en,da}.arb (generated files are committed)
```

Notable tests: `test/unit/contrast_test.dart` (every `MsColors` text/background pair ≥ 4.5:1 in
both themes, WCAG relative luminance), `test/widget/semantics_audit_test.dart` (every tappable
semantics node on the six main screens has a name; chips/segments expose selection),
`test/widget/reduced_motion_test.dart`, `test/unit/event_format_test.dart` (en/da, CET/CEST),
`test/unit/outbox_revert_test.dart` and the idempotency/offline cases in `mock_server_test.dart`,
`test/unit/session_times_test.dart` (fixture anchoring, API instants, other-day headers, dev clock),
`test/unit/retry_interceptor_test.dart`.

## Integration flows and screenshots

`tool/drive_shots.sh <device> <out-dir>` runs an integration flow and grabs a host-side screenshot
each time the test prints `SHOT <name>` (`simctl` on iOS, `adb exec-out screencap` on Android).

```sh
# full happy path (bind → consent → setup → programme → ticket → social → report/block → engagement → staff screens)
tool/drive_shots.sh <ios-udid> /tmp/shots
# the same on the Android emulator
flutter emulators --launch webadview && tool/drive_shots.sh emulator-5554 /tmp/shots-android
# dark theme / text scaling / reduced motion
MS27_DRIVE_ARGS="--dart-define=THEME=dark" tool/drive_shots.sh <udid> /tmp/shots-dark
MS27_DRIVE_TARGET=integration_test/a11y_shots_test.dart MS27_DRIVE_ARGS="--dart-define=TEXT_SCALE=2.0" tool/drive_shots.sh <udid> /tmp/shots-a11y
# offline matrix: cached screens, queued writes, ordered idempotent replay, 409 revert
MS27_DRIVE_TARGET=integration_test/offline_flow_test.dart tool/drive_shots.sh <udid> /tmp/shots-offline
# frame times in profile mode (writes build/perf/program_flow.timeline_summary.json)
flutter drive --profile --no-dds --driver=test_driver/perf_driver.dart --target=integration_test/perf_test.dart -d emulator-5554 --dart-define-from-file=env/dev.json
```

`flutter drive --driver=test_driver/integration_test.dart --target=integration_test/<file> -d <device> --dart-define-from-file=env/dev.json`
is the underlying command; the script only adds the screenshot loop.

## End-to-end against the real API (`tool/e2e_http.sh`)

```sh
# iOS simulator; starts its own portal server on port 3300 against the Neon dev branch and stops it afterwards
E2E_START_API=1 tool/e2e_http.sh <ios-udid> /tmp/shots-e2e
# a server you already run on 3300 (E2E_API_URL to point elsewhere); the Android emulator reaches the host on 10.0.2.2
tool/e2e_http.sh emulator-5554 /tmp/shots-e2e-android
```

Drives `integration_test/e2e_http_test.dart` with `--dart-define=BACKEND=http` against the portal API
on the **Neon dev branch** (`DATABASE_URL_DEV` / `DATABASE_URL_DEV_POOLED` in the portal's `.env.local`,
read line by line, never printed; `PORTAL_DIR` defaults to `~/Desktop/v0-media-summit`). Two seeded
demo tickets take part (`E2E_EMAIL`, default `mette.holm@example.com`; `E2E_SECOND_EMAIL`, default
`jonas.sorensen@example.com`); the portal's dev-only `scripts/app-e2e-fixtures.ts` creates the
`ZZ-TEST-E2E` meeting location and already-ended session the flow needs and removes them again at the
end, whatever happened.

**Codes.** The server honours only the newest unconsumed code per email and the app's own "Send
code" mints one, so a code cannot be passed in up front. The test prints
`E2E NEED_CODE <email> <nonce> start|nostart` to the drive log; the wrapper mints (`start`) or reads
back (`nostart`) the six digits with the portal's `scripts/app-e2e-code.ts` (dev branch only: the code
hash is recovered with the server's pepper) and serves them to the device from `<out-dir>/handoff/`
over a local file server (`E2E_HANDOFF_PORT`, default 3301, `--dart-define=E2E_CODE_URL`). Optional
`E2E_SECOND_CODE` pre-supplies the second account's code; `E2E_CODE` pre-supplies the first one, in
which case that sign-in goes through the repository rather than the email step.

The flow (screenshots `e2e-*.png` and `drive.log` in the out dir): onboard by email + code → setup
(work type) → programme from the API (its own three fixture sessions, plus whatever the real programme holds) → add a session → book a
masterclass (`/availability` moves) → My day → Ticket (server QR payload) → Meet lists the second
account (signed in by the test with `POST /auth/verify`, opted in via `PATCH /me`) → meeting request
(slot + the fixture location) → accepted from the second session → chat both ways → contact scan with
the second account's code → People I met → inbox → rating of the ended session → NPS → notification
mute round-trip (`PUT /me/prefs`) → sign out → sign in again with a fresh code on the same device (the
token rotates, the old one answers 401, setup is skipped, agenda / booking / meeting / contact / rating /
prefs come back from the server) → the account's test data is removed through the API.

Server read-backs use the app's own bearer token out of secure storage; the second account's token
lives only in the test process. Dart-defines: `E2E_EMAIL`, `E2E_SECOND_EMAIL`, `E2E_ENDED_SESSION_ID`,
`E2E_CODE_URL`, optional `E2E_CODE`, `E2E_SECOND_CODE` (pass them by hand through `MS27_DRIVE_ARGS`
with `MS27_DRIVE_TARGET=integration_test/e2e_http_test.dart`).

## Release builds

```sh
# Android App Bundle (R8 minify + shrink; signed with the upload key when android/key.properties exists,
# otherwise with the debug key and a warning so the command still works on any machine)
flutter build appbundle --release --dart-define-from-file=env/prod.json
# iOS archive without signing (CI smoke test); real archives go through Xcode / fastlane with the team's certificates
flutter build ipa --no-codesign --dart-define-from-file=env/prod.json
```

Store artwork is generated, not hand-exported: `dart run tool/make_brand_assets.dart` writes the
1024 px icon (150° summit gradient, white wordmark at 60 %), the adaptive-icon foreground and the
splash logos under `assets/brand/`; then `dart run flutter_launcher_icons` and
`dart run flutter_native_splash:create` (config in `pubspec.yaml`, background `#1E5AC8`).

Version: `pubspec.yaml` `version: 1.0.0+1` feeds `CFBundleShortVersionString`/`CFBundleVersion`
and `versionName`/`versionCode`. Bump the `+build` on every upload.

### Android signing

1. Create the upload keystore once (keep it out of the repo):
   `keytool -genkey -v -keystore ~/keys/ms27-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload`
2. Copy `android/key.properties.example` to `android/key.properties` (git-ignored) and fill it in.
3. Enrol the app in Play App Signing; upload the first bundle.

Other Android settings already in place: `allowBackup=false` + `data_extraction_rules.xml`
(nothing is backed up or transferred), `network_security_config.xml` (HTTPS only; the debug source
set permits cleartext to `localhost` / `10.0.2.2` for the local API), `proguard-rules.pro` (drift,
sqlite3, ML Kit for `mobile_scanner`, local notifications), app name in `values/strings.xml`,
notification channels and the `ms27://` deep-link filter in the manifest.

### iOS settings already in place

`Info.plist`: display name, `CFBundleLocalizations` en + da, camera / photo library / photo add
usage strings (Danish in `da.lproj/InfoPlist.strings`), `ITSAppUsesNonExemptEncryption = NO`,
`ms27` URL scheme, `FlutterDeepLinkingEnabled`, `UIBackgroundModes remote-notification`,
portrait-only on iPhone. `PrivacyInfo.xcprivacy` declares no tracking, the collected data types
(below) and the required-reason APIs (UserDefaults CA92.1, file timestamp C617.1). Deployment
target iOS 16.

## What needs an external account before the next step

| Needs | Owner | Blocks |
|---|---|---|
| Firebase project under STEP's Google org, **Android app only** with the final `applicationId`; the four client ids as `--dart-define=FIREBASE_ANDROID_{API_KEY,APP_ID,SENDER_ID,PROJECT_ID}` (never `google-services.json`, never a committed `firebase_options.dart`) | user | Android push (`FirebasePushTransport`). Without the defines the transport degrades to `LocalPushTransport` and no device is registered (see `docs/push.md`). |
| Apple Developer team: bundle id, Push capability, provisioning, **APNs Auth Key (.p8)** + Key ID + Team ID, App Store Connect record | user | iOS push (`ApnsPushTransport`, APNs direct — no Firebase on iOS), signed archives, TestFlight, Wallet pass later |
| Google Play Console: app record, Play App Signing, upload keystore (`key.properties`) | user | Internal testing track, store listing |
| Sentry DSN (or decision against it) | user | `sentry_flutter` is not added until a project exists |
| Final `applicationId` / bundle identifier (today `dk.stepnetwork.ms27_app` on Android, `dk.stepnetwork.ms27App` on iOS — two strings, because Android package names conventionally avoid capitals) | user + Firebase | Register the Firebase Android app under the **underscore** form; `APNS_TOPIC` must match the **capital-A** iOS one, and already defaults to it. The first upload to either store freezes its id permanently. |

## Store checklist

- [ ] Final ids above; bump `version` before **every** upload — App Store Connect refuses a build number it has seen, and there is no CI doing it for you (`pubspec.yaml` is still `1.0.0+1`).
- [ ] **`aps-environment` → `production`** in `ios/Runner/Runner.entitlements` (it is `development`), *together with* `APNS_ENV=production` on the server. Do it last: a development build with `production` cannot receive push on a cable-attached phone.
- [ ] **`android/key.properties`** created from `key.properties.example`. Until it exists, `flutter build appbundle --release` signs with the **debug key** and only logs a warning; Play rejects the upload.
- [ ] **`FCM_MODE=live` and `APNS_MODE=live`** on the server. Both default to `dry`, which marks pushes delivered while nothing leaves.
- [ ] Google Play also needs a **1024×500 feature graphic** and a 512×512 icon. Nothing in `tool/` generates either.
- [ ] Icons / splash regenerated after any brand change (`tool/make_brand_assets.dart`).
- [ ] Screenshots: run the drive flows on an iPhone 6.7″ and a 6.1″ simulator and on a Pixel-class emulator (`tool/drive_shots.sh`), light and dark.
- [ ] Review notes: **the demo sign-in needs no mailbox.** Put the reviewer's address in the server's `APP_DEMO_EMAILS` and set `APP_DEMO_CODE` to a six-digit code; that address then signs in with that code and nothing is emailed. Everything else is unchanged — expiry, single use, the five-attempt lockout, the rate limiter — and `GET /api/v1/health` reports `demoSignIn` greater than zero for as long as the bypass is armed, so unset `APP_DEMO_CODE` once review is through. (`123456` is `MockServer.validCode` and reaches nothing in a store build.) Also mention the staff logins for Leads and Door scan, and that the camera is only used for QR scanning.
- [ ] Age rating: none of the sensitive categories; business event app.
- [ ] Privacy policy URL on mediasummit.io.

### App Store privacy labels (from `PrivacyInfo.xcprivacy`)

| Data | Linked to user | Tracking | Purpose |
|---|---|---|---|
| Email address | yes | no | App functionality (ticket binding, sign-in code, contact exchange) |
| Name | yes | no | App functionality (profile, attendee list, and leads where the attendee approved that stand in the app) |
| Photos or videos (profile photo, user content) | yes | no | App functionality |
| Device ID (push token / device record) | yes | no | App functionality (push delivery, one active device per ticket) |
| Product interaction (push opened/tapped on the account; strip impressions/taps aggregated per minute, unlinked) | yes | no | Analytics, app functionality |

No data is used for tracking; no third-party advertising SDKs; no data brokers.

### Google Play Data safety (same facts)

- Collects: email, name, photos (user-provided), device or other IDs, app interactions. Encrypted in
  transit (HTTPS only). Users can request deletion in-app (Settings → Delete my account) and by
  email. Data is not shared with third parties except exhibitors the attendee has **individually
  approved in the app**: a stand scanning a badge creates a request, nothing is sent until the
  attendee taps yes to that stand (More → Requests); Settings → Shared with lists every stand and lets the attendee take a yes back
  that holds details and when she agreed. Accepting a meeting shares the two email addresses with
  each other. Changed 2026-12-16: until then a single answer — at ticket purchase, or a standing
  switch in the app — governed every stand at once, and the declaration said so.
- Not collected: location, contacts, financial info, health, messages outside the in-app meeting chat
  (which is stored on the organiser's server), browsing history, installed apps.
- Security practices: data encrypted in transit, deletion available, independent review no.

## Accessibility and localisation

Both themes meet WCAG AA (asserted by `contrast_test.dart`); sheets stay light by design, partner
logos switch to the white variants in dark, the ticket QR stays ink-on-white. Text scaling is
verified at 130 % and 200 % (`a11y_shots_test.dart`); the tab bar and partner strip clamp their own
labels like the platform bars do. `MediaQuery.disableAnimations` stops the strip rotation and the
live-badge pulse. English is the default UI language, Danish the second (`lib/app/l10n`); content
arrives as `{en, da}` from the API.
