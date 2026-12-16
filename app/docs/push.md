# Push notifications

Two providers, one seam: **iOS registers with APNs directly** (no Firebase code in the iPhone app) and
**Android registers with FCM**. Both are free. The API picks the sender from the `provider` field the app
sends with its token, so nothing above `PushTransport` knows which one carried a push.

Status: the app and the API are wired end to end against the **dry-run** senders. Real delivery waits on the
Apple Developer account (APNs `.p8` key) and the Firebase project — see [Going live](#going-live). Until then a
build hands over no token at all and `PUT /me/devices` is never called; nothing fake is ever registered.

## The seam

| Piece | File | Role |
|---|---|---|
| `PushTransport` | `lib/core/push/push_transport.dart` | `provider`, `activate()`, `token()`, `tokenRefreshes`, `foreground`, `opened`. |
| `LocalPushTransport` | same | Mock builds, widget tests, web. `provider` reads `fcm`, `token()` is null, every stream empty. |
| `ApnsPushTransport` | `lib/core/push/apns_push_transport.dart` | iOS. `MethodChannel dk.stepnetwork.ms27/apns` (`getToken`, `register`, `getInitialNotification`) + `EventChannel …/apns/events` (`token`, `token_error`, `foreground`, `background`, `opened`). `provider = apns`. |
| `AppDelegate.swift` | `ios/Runner/AppDelegate.swift` | The native half: `registerForRemoteNotifications`, device token → hex, and the `UNUserNotificationCenter` callbacks. Routes **only** remote pushes carrying our payload (a `type` next to `aps`) to Dart; everything else — local reminders — goes to `super`. A tap that launched the app is buffered for `getInitialNotification`. |
| `FirebasePushTransport` | `lib/core/push/firebase_push_transport.dart` | Android. `Firebase.initializeApp` from dart-defines, `getToken`/`onTokenRefresh`, `onMessage`, `onMessageOpenedApp` + `getInitialMessage`, and the notification channels. `provider = fcm`. |
| `pushTransportProvider` | `lib/core/push/device_registration.dart` | mock or web → `Local`; iOS → `Apns`; Android → `Firebase`. |
| `DeviceRegistration` | same | `PUT /me/devices {pushToken, provider, platform, locale, appVersion, reminderMode}` — **only** when the transport yields a real token. Activates the transport once the account is in the app, re-sends on token refresh, after a (re)bind and when the UI language changes (the server localises by device locale), `DELETE /me/devices/:token` on sign-out. |
| `IncomingPush` | `lib/core/push/incoming_push.dart` | `fromData` turns a provider-agnostic data map + alert title/body into a provisional inbox row; `silentType` names the two pushes with no row of their own. |
| `pushBridge` | `lib/core/push/push_bridge.dart` | `foreground` → `PushService.handle`, `opened` → `PushService.opened`. Registered in `bootstrap.dart`, no-op in mock builds. |
| `PushService` | `lib/core/push/push_service.dart` | Inbox row → refresh what the push is about → 6.5 s banner → tap follows the deep link; `rate` / `nps` rows open their sheets. |
| `mockPushBridge` | same | Mock builds: the in-memory server's scripted pushes (meeting accepted, chat reply, sponsored at 22 s, lead note at 40 s, critical at 60 s, NPS at end of day) flow through `PushService` exactly like a remote push. |
| `ReminderScheduler` | `lib/core/notifications/reminder_scheduler.dart` | Local "starts in 10 min" notifications, independent of remote push (`reminderMode = local`). Owns the `reminders` channel id. |
| Mutes | `lib/features/more/data/notification_prefs_repository.dart` | `GET/PUT /me/prefs` (meetings, chat, broadcasts, sponsored, ratingPrompts). Applied server-side when deliveries are materialised; `is_critical` bypasses them. |

## Payload contract (server → app)

Data payload, identical on both providers:

```json
{ "type": "meetings", "pushId": "<uuid>", "inboxId": "<uuid>", "deepLink": "ms27://meet/person/123", "v": "1" }
```

- `type` is the **category** for transactional pushes — the Android channel id *and* the mute-prefs key — and
  otherwise the kind (`nps`, `seat`, `lead`, `content_changed`, `session_revoked`, …). `IncomingPush.kindFor`
  maps it to an inbox kind; an unknown type reads as `organiser`.
- `pushId` backs `POST /pushes/:id/opened`. `inboxId` is the server's inbox row id, so the provisional row the
  push creates is upserted (not duplicated) by the next inbox refresh; without one the id is `push:<pushId>`.
- `deepLink` is kept **only** when `PayloadRouter.resolveLink` accepts it (a fixed allow-list of `ms27://`
  shapes), so a payload can never steer the app to an arbitrary route.
- Title and body are localised **server-side by the device locale** and travel in the alert, not the data.
- APNs adds `aps.alert`, `sound`, `badge` (= unread count) and `thread-id` (= category); FCM adds the
  `notification` block and `android.notification.channel_id` (= category).

### Silent-push policy

| Type | iOS | Android |
|---|---|---|
| `content_changed` | **never sent.** Apple throttles background pushes, so the app polls `GET /content/manifest` on resume and on a timer instead (60 s by default, or whatever `event_config.pollIntervalSec.sync` publishes, clamped to 15 s - 15 min). | sent as a data-only push and treated as a sync tick (`SyncEngine.tick()`) **while the process is alive**. No background isolate handler is registered, so one that arrives while the app is dead is dropped and the next resume catches up. |
| `session_revoked` | visible alert "Signed in on another device" / "Logget ind på en anden enhed" | same |

`session_revoked` is deliberately a *visible* alert on both providers rather than a silent push: the data `type`
still rides along, so when the app sees it (foreground, or a tap) it signs out locally and shows the toast. The
server has already deleted the bearer and the device row, so the app makes no call with the dead token.

## Android notification channels

Created by `FirebasePushTransport.activate()` through flutter_local_notifications, with names and descriptions
from the ARB files (en + da), and re-created when the UI language changes. The ids are the server's categories,
so no mapping is needed anywhere:

| Channel id | Importance | ARB keys |
|---|---|---|
| `meetings` | high | `pushChannelMeetings{Name,Description}` |
| `chat` | high | `pushChannelChat{Name,Description}` |
| `reminders` | high | `reminderChannel{Name,Description}` — **the same id `ReminderScheduler` posts local reminders to** (`reminderChannelId`); naming it here only gives it a localised name. |
| `broadcasts` | default | `pushChannelBroadcasts{Name,Description}` |
| `sponsored` | low | `pushChannelSponsored{Name,Description}` |
| `rating_prompts` | default | `pushChannelRatingPrompts{Name,Description}` |
| `system` | high | `pushChannelSystem{Name,Description}` |

`AndroidManifest.xml` names `system` as `com.google.firebase.messaging.default_notification_channel_id` (the
fallback when a push arrives in the background without a channel id) and
`@drawable/ic_launcher_monochrome` as `default_notification_icon`. `POST_NOTIFICATIONS` is already prompted for
by `ReminderScheduler.requestPermission()` after onboarding; the setup screen then calls
`DeviceRegistration.register()`.

## Configuration (no secrets in the repo)

The Android Firebase client ids are public app identifiers, but they are still never committed — **no
`google-services.json`, no generated `firebase_options.dart`** (both are in `.gitignore`). They arrive as
dart-defines and are read by `Env.firebaseAndroid`:

```
flutter run \
  --dart-define-from-file=env/dev.json \
  --dart-define=FIREBASE_ANDROID_API_KEY=… \
  --dart-define=FIREBASE_ANDROID_APP_ID=… \
  --dart-define=FIREBASE_ANDROID_SENDER_ID=… \
  --dart-define=FIREBASE_ANDROID_PROJECT_ID=…
```

Keep them in a git-ignored `env/dev.local.json` / `env/prod.local.json` and pass that file instead for day-to-day
work. **If any of the four is missing, `FirebasePushTransport` degrades to `LocalPushTransport`** (null token,
empty streams, no Firebase initialisation) so a build without Firebase config still runs — this is what every
build does today, and what `test/unit/firebase_push_transport_test.dart` pins.

iOS needs no configuration here at all: the APNs key lives only in the API's environment
(`APNS_KEY_P8_B64`, `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_TOPIC`, `APNS_ENV`, `APNS_MODE`).

### Why Firebase is still linked on iOS

`firebase_core` / `firebase_messaging` are plain Flutter dependencies, so their iOS plugins are compiled and
linked into the iPhone binary even though no iOS code path uses them. That is safe but not free:

- `pushTransportProvider` never builds `FirebasePushTransport` on iOS, so `Firebase.initializeApp` is never
  called and `[FIRApp defaultApp]` stays nil. The plugin's `registerForRemoteNotificationsIfAutoInitEnabled`
  returns early on that check, so it cannot request an APNs token behind our back.
- `FirebaseAppDelegateProxyEnabled = false` in `Info.plist` stops `GULAppDelegateSwizzler` from proxying the
  app delegate's APNs methods.
- `AppDelegate` sets `UNUserNotificationCenter.current().delegate = self` **before** `super.application(…)`
  registers the plugins, and the plugin leaves an existing delegate in place when it conforms to
  `FlutterAppLifeCycleProvider` (`FlutterAppDelegate` does). So the notification delegate stays ours and local
  reminders keep working.
- Costs to remember at submission: a larger iPhone binary and Firebase in the App Store privacy labels /
  third-party SDK list for an app that does not use it on iOS.

If that becomes unacceptable, the fallback is to drop both Flutter Firebase packages and replace
`FirebasePushTransport` with a hand-written Kotlin `FirebaseMessagingService` + `MethodChannel` on Android only
(plan: "Risk to confirm at the first iOS build"). The Dart seam does not change.

Known build warning, harmless today: `firebase_core` applies the Kotlin Gradle Plugin, which future Flutter
versions will reject (`migrate-to-built-in-kotlin`). Watch for a `firebase_core` release that fixes it.

### `getToken` is deprecated on purpose

`firebase_messaging` 17 deprecates `getToken()` / `onTokenRefresh` in favour of `register()` / `onRegistered`,
but those emit the Firebase **installation id** (FID), a different identifier. The API sends through
`firebase-admin`'s `token:` field, which only accepts an FCM **registration token**, so the deprecated pair is
the correct one and is suppressed with a narrow `// ignore: deprecated_member_use`. Revisit if `firebase-admin`
grows FID direct-send.

## Verification

- `flutter analyze` (0 issues) and `flutter test`. Unit coverage: `incoming_push_test.dart`,
  `apns_transport_test.dart` (mock binary messenger), `firebase_push_transport_test.dart`,
  `device_registration_test.dart` (provider in the body, one activation, locale re-register, forget on unbind,
  never a null token).
- `flutter build apk --debug` and `flutter build ios --simulator --debug` both build with the Firebase packages
  present.
- In mock builds, `mockPushBridge`'s scripted pushes exercise everything above `PushTransport`.

## Going live

**Apple (iOS / APNs)** — needs the Apple Developer Program enrolment:

1. Confirm the iOS bundle id — today `dk.stepnetwork.ms27App` in `project.pbxproj`, which `APNS_TOPIC` already defaults to, so the two match. (Android's `applicationId` is the separate `dk.stepnetwork.ms27_app`; the Firebase Android app is registered under that one.)
2. App ID with the **Push Notifications** capability; create an **APNs Auth Key (.p8)** and note the Key ID and
   the Team ID (the pbxproj says `34V7ZTDQ66`).
3. API environment: `APNS_KEY_P8_B64`, `APNS_KEY_ID`, `APNS_TEAM_ID`, `APNS_TOPIC`, `APNS_ENV=sandbox`,
   `APNS_MODE=live` on preview. `aps-environment` in `ios/Runner/Runner.entitlements` is `development`; the
   release/TestFlight build needs `production` plus `APNS_ENV=production`.
4. Dev build on a **physical iPhone** (the simulator has no APNs: `token_error`, no token, nothing registered)
   → the device row should appear with `provider=apns` and a 64-hex token.

**Firebase (Android / FCM)** — needs the Firebase project under STEP's Google organisation:

1. Create the project, add the **Android** app with the final `applicationId`. Do **not** add an iOS app and do
   not download `google-services.json`.
2. Copy the four client ids into `env/*.local.json` as `FIREBASE_ANDROID_API_KEY` / `APP_ID` / `SENDER_ID` /
   `PROJECT_ID` (also into the build service's environment, never into git).
3. Service-account JSON → the API's `FCM_SERVICE_ACCOUNT_B64`, `FCM_MODE=live`.

**Then, on both** (plan "Verification (real devices)"):

1. Transactional push (meeting request) → background alert; tap → deep link; foreground → in-app banner; iOS
   badge = unread count.
2. Re-bind on a second phone → the first phone gets "Signed in on another device", its token row is gone and
   the app signs out.
3. Cold-start tap routes through `getInitialNotification` / `getInitialMessage`; local reminders still fire.
4. Delete the app and push again → APNs 410 / FCM `UNREGISTERED` → the server stamps `invalid_at`.
5. Check the mute prefs and the sponsored daily cap, and that a critical push reaches a muted account.
6. Repeat 1–2 from a TestFlight build with `APNS_ENV=production` and from a Play internal-test build.
