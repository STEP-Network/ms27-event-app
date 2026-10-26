# Going live — what the app needs from you

Written 2026-10-26. Everything here is either an account only you can open, a
secret only you can fetch, or content only the organisers can write. The code
is done; this is the list that is not code.

Target: submission mid-January 2027, event Thursday 28 January 2027.

Every value below goes into an **environment variable** — in the Vercel project
for the API, or an `--dart-define` for the app build. None of them belong in a
file that is committed. `.env.local` is gitignored in both repos and must stay
that way.

---

## 1. Start these now (they have external waiting time)

| What | Where | Cost | Wait | Blocks |
|---|---|---|---|---|
| Apple Developer Program, **organisation** | developer.apple.com | 99 USD / year | 2 days – 2 weeks (needs a D-U-N-S number) | TestFlight, iOS push, submission |
| Google Play Console, **organisation** | play.google.com/console | 25 USD once | days – 2 weeks | Android internal testing, submission |
| Firebase project | console.firebase.google.com | free | minutes | Android push only |
| Privacy policy URL | mediasummit.io | — | your own copy | both store listings |

The app identifier is already set and should not change, because the first
upload to either store makes it permanent:

- iOS: `dk.stepnetwork.ms27App`
- Android: `dk.stepnetwork.ms27_app`

They differ by one character because Android package names conventionally avoid
capitals. That is fine, but it means the Firebase Android app must be
registered with the **underscore** form, and the APNs topic with the
**capital-A** form. The server's `APNS_TOPIC` already defaults to
`dk.stepnetwork.ms27App`.

## 2. Secrets to put into Vercel (Production and Preview)

These exist only on your machine today. Without the first four, no real
attendee can bind a ticket, because the API cannot reach ConferenceManager.

```
CM_ADMIN_API_URL
CM_REST_API_URL
CM_API_USERNAME
CM_API_PASSWORD
```

Then the app's own secrets. Generate the two long ones once and never rotate
them after launch: changing `APP_TICKET_QR_SECRET` invalidates every ticket QR
already on a phone.

```
APP_SESSION_PEPPER        at least 32 characters, random
APP_TICKET_QR_SECRET      at least 32 characters, random
CRON_SECRET               already used by the portal's crons
```

Three defaults are wrong for production and will fail quietly rather than
loudly, so set them explicitly:

```
PORTAL_EMAIL_MODE=live    default "dev" sends every sign-in code to one mailbox
FCM_MODE=live             default "dry" reports pushes as sent while nothing leaves
APNS_MODE=live            same
```

## 3. From the Apple Developer account

Create an App ID for `dk.stepnetwork.ms27App` with the **Push Notifications**
capability, then a token-based APNs **Auth Key** (a `.p8` file). You get the
file once; Apple will not show it again.

```
APNS_KEY_P8_B64    base64 of the whole .p8 file
APNS_KEY_ID        the 10-character key id shown next to the key
APNS_TEAM_ID       34V7ZTDQ66 (already in the Xcode project)
APNS_ENV           sandbox for Xcode builds, production for TestFlight and the store
```

One thing in the app itself must change before the first TestFlight build:
`app/ios/Runner/Runner.entitlements` still says `aps-environment =
development`. TestFlight and the App Store need `production`. I will flip it
when you have the account, because a dev build with `production` cannot
receive push on a cable-attached phone.

## 4. From the Firebase project (Android push only)

Register an Android app with package name `dk.stepnetwork.ms27_app`. You need
two things out of it.

For the API, a service-account JSON (Project settings, Service accounts,
Generate new private key):

```
FCM_SERVICE_ACCOUNT_B64    base64 of that JSON file
```

For the Android app build, four values from the Android app's config:

```
FIREBASE_ANDROID_API_KEY
FIREBASE_ANDROID_APP_ID
FIREBASE_ANDROID_SENDER_ID
FIREBASE_ANDROID_PROJECT_ID
```

They go into `app/env/prod.json`, which does not carry them yet. iOS needs
none of this: it talks to Apple directly and the iPhone app contains no
Firebase code.

## 5. The store listings

Both stores need, from you:

- The privacy policy URL from section 1.
- A support contact (email or URL).
- Screenshots. I can produce these from the simulator once the real programme
  is in, so leave them until December.
- A short description and keywords, in English and Danish.
- **An account App Review can sign in with.** The app opens on a ticket scan,
  and a reviewer has no ticket. Two options: provision a mailbox a reviewer can
  read and add it to `APP_DEMO_EMAILS`, or I build a fixed demo code into the
  review notes. The second is less work for you and does not expose a real
  mailbox. Decide before the first submission, not during it.
- Privacy labels (Apple) and the Data safety form (Google). I will draft both
  from what the app actually collects; you sign them off.

## 6. Content, from whoever plans the event

All of this is editable in the partner portal under Admin, App. None of it
needs a release, and an edit reaches a phone in under a minute.

- The real programme: sessions, times, rooms, stages, capacities. Sponsor
  masterclasses and breakouts appear automatically as drafts the moment the
  slot is sold; someone has to publish them.
- Speakers with photos and bios.
- The venue floor plan, as rectangles on the map editor.
- Partner logos in a light and a dark variant, plus stand numbers.
- The real help-desk phone number. It is a placeholder today.
- Practical info rows: doors, cloakroom, wifi, food, contacts.
- **Danish translations.** Seeded content is currently English in both
  languages. This is editorial work, not code, and it is the one item on this
  page with no technical blocker and no owner yet.

## 7. Can it be tested on TestFlight?

Yes, and that is the intended route. The order is:

1. Apple Developer account exists and the App ID has Push enabled.
2. `aps-environment` flipped to `production`, a distribution certificate and
   provisioning profile created in Xcode.
3. `flutter build ipa --dart-define-from-file=env/prod.json`, uploaded to App
   Store Connect.
4. Internal testing (up to 100 people on your team) starts immediately with no
   review. External testing (up to 10,000) needs a short Apple review, usually
   a day or two.
5. The build points at `https://mediasummit.io/api/v1`, so the API branch must
   be merged and deployed first, or the testers see an empty app.

Android has the same shape: an internal testing track in Play Console, no
review for internal testers.

## 8. Still on the technical side, for the record

Not yours to do, but they gate the first real build:

- The API branch `feat/attendee-app-api` is 61 commits ahead of `main` and
  must merge.
- Migrations 0032 onwards are pending on the production database. Verify
  against `drizzle.__drizzle_migrations`, not against any document.
- The database and the API functions both sit in the US (`iad1`). The
  requirement document asks for EU residency. That is a legal decision with a
  known migration path, and it needs an explicit answer before launch.
