# Push notifications — the seam and what is still missing

Status (phase 4): the app handles pushes end to end **inside** the process (inbox row → refresh → banner →
deep link → `POST /pushes/:id/opened`), but nothing remote delivers them yet. There is no Firebase project,
so no Firebase package is in `pubspec.yaml` and no device token is ever sent to the API.

## Pieces

| Piece | File | Role |
|---|---|---|
| `PushTransport` | `lib/core/push/push_transport.dart` | How pushes reach the app: `token()`, `tokenRefreshes`, `foreground`, `opened`. |
| `LocalPushTransport` | same | Today's implementation. `token()` is `null`, every stream is empty. |
| `FirebasePushTransport` | same (TODO block) | To be written once the Firebase project exists. |
| `DeviceRegistration` | `lib/core/push/device_registration.dart` | `PUT /me/devices` **only** when the transport yields a real token; re-sends on token refresh and after a bind; `DELETE /me/devices/:token` on sign-out. Never a placeholder token, in any flavour. |
| `PushService` | `lib/core/push/push_service.dart` | What happens when a push arrives: store the inbox row, refresh what it is about, banner (6.5 s), tap → `PayloadRouter` deep link (fixed allow-list), `rate` / `nps` rows open their sheets. |
| `mockPushBridge` | same | Mock builds: the in-memory server's scripted pushes (meeting accepted, chat reply, sponsored 22 s, lead note 40 s, critical 60 s, NPS at the end of the day) flow through `PushService` exactly like a remote push would. |
| `ReminderScheduler` | `lib/core/notifications/reminder_scheduler.dart` | Local "starts in 10 min" notifications; independent of remote push (`reminderMode = local`). |
| Mutes | `lib/features/more/data/notification_prefs_repository.dart` | `GET/PUT /me/prefs` (meetings, chat, broadcasts, sponsored, ratingPrompts). The server applies them when materialising deliveries; critical pushes bypass them. |

## Payload contract (server → app)

Data message `{type, pushId, inboxId, deepLink, v: "1"}`; title/body are localised by the **device** locale
on the server. `type` is the category (= Android channel = prefs key) for transactional pushes, else the
kind. `deepLink` is an `ms27://` link; only the shapes in `PayloadRouter` are followed.

## To go live (user action items, then code)

1. Firebase project under STEP's Google organisation; iOS + Android apps with the **final** bundle ids;
   APNs `.p8` key uploaded; `flutterfire configure` → `firebase_options.dart` (git-ignored like every
   credential, see `.gitignore`); the service-account JSON goes to the API's environment (`FCM_SERVICE_ACCOUNT_B64`,
   `FCM_MODE=live`), never into this repo.
2. `pubspec.yaml`: add `firebase_core`, `firebase_messaging`.
3. Implement `FirebasePushTransport` per the TODO in `push_transport.dart` and switch
   `pushTransportProvider` to it in `bootstrap` (keep `LocalPushTransport` for widget tests and the mock
   flavour).
4. iOS: `UIBackgroundModes remote-notification`, Push capability; Android: channels
   `critical / organiser / meetings / chat / reminders / sponsored`, `POST_NOTIFICATIONS` runtime prompt is
   already asked by `ReminderScheduler.requestPermission()` after onboarding.
5. Verify with the API's dry-run sender first (`FCM_MODE` unset → `DryRunSender`), then one real device.
