# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

The Media Summit '27 event app (28 Jan 2027, The Hangar, Copenhagen; owner STEP Network). It holds the requirements spec, the design artefacts, and the Flutter attendee app in `app/`. The app's API, database schema (`app.*` in Postgres) and the organiser/sponsor admin screens live in the separate partner-portal repo at `~/Desktop/v0-media-summit` (Next.js, Drizzle, Neon, Vercel), which the user also owns. Do not create a backend here.

Plan of record: `~/.claude/plans/next-step-is-making-validated-crescent.md`.

## Secrets (hard rule)

Credentials live only in `.env.local` (or `app/env/*.local.json`) and are never committed. `.gitignore` must cover `.env*` and the Firebase/signing files before any `git init` or first commit; check with `git status --ignored`. Any hosting or CI project that runs this code (Vercel for the API, a build service for the app) must have the same variables set in its own environment settings; the local file only works on this machine.

## Commands

- App (mock backend): `cd app && flutter run --dart-define-from-file=env/dev.json`
- App against the portal API: add `--dart-define=BACKEND=http --dart-define=API_BASE_URL=http://localhost:3000/api/v1`
- Android push: add `--dart-define=FIREBASE_ANDROID_API_KEY/APP_ID/SENDER_ID/PROJECT_ID` (or a git-ignored `env/*.local.json`). Without them the FCM transport degrades to the local one and no device is registered. iOS uses APNs directly and needs no app-side config — its key lives in the API environment. Details: `app/docs/push.md`.
- App checks: `cd app && flutter analyze && flutter test` (riverpod_lint 3 is declared as a native analyzer plugin and runs in CI — but it does **not** currently load in `flutter analyze` on this machine, so a local clean run is weaker than the one on GitHub. Verified 2026-12-16 by removing an `// ignore:` and watching local stay green while CI failed. Trust the CI result; clearing the analyzer plugin cache is the fix). Codegen: `dart run build_runner build`; ARB changes: `flutter gen-l10n` (generated files are committed). Integration flows with screenshots: `tool/drive_shots.sh <device> <out-dir>` (env `MS27_DRIVE_TARGET` = `integration_test/{app_flow,a11y_shots,offline_flow}_test.dart`, `MS27_DRIVE_ARGS` = extra dart-defines such as `--dart-define=THEME=dark`, `TEXT_SCALE=2.0`, `REDUCE_MOTION=true`, `MOCK_OFFLINE=true`; Android device ids starting with `emulator-` use adb). Profile frame times: `flutter drive --profile --no-dds --driver=test_driver/perf_driver.dart --target=integration_test/perf_test.dart -d emulator-5554 --dart-define-from-file=env/dev.json` → `build/perf/`. Goldens run on macOS only.
- End-to-end against the real API on the Neon dev branch: `cd app && E2E_START_API=1 tool/e2e_http.sh <device> <out-dir>` (`flutter drive` of `integration_test/e2e_http_test.dart`; codes and fixtures come from the portal's dev-only `scripts/app-e2e-code.ts` / `scripts/app-e2e-fixtures.ts`; details in `app/README.md`). Works on the iOS simulator and the Android emulator (`emulator-5554`; the device reaches the host API and code hand-off on `10.0.2.2`, allowed in cleartext by the debug-only network security config).
- Release: `flutter build appbundle --release` (debug-key fallback + warning until `android/key.properties` exists) and `flutter build ipa --no-codesign`; store artwork via `dart run tool/make_brand_assets.dart && dart run flutter_launcher_icons && dart run flutter_native_splash:create`. Details, store checklist and privacy-label answers: `app/README.md`.
- Portal API: `cd ~/Desktop/v0-media-summit && pnpm dev` (API at `/api/v1`), `pnpm typecheck`, `pnpm app:test`
- Prototype assets/data: `python3 tools/extract_prototype_assets.py` and `node tools/import_prototype_data.mjs` (both read the prototype, never write to it)

## Source-of-truth precedence

Where artefacts disagree: `prototype/ms27-app-prototype.html` (v1.1) wins over `design/ms27-event-app-design-overview.html` (v0.1), which wins over `README.md`. "Design NN" references in the spec point to numbered frames in the design overview (01–13 attendee, A1–A2 admin, S1–S2 sponsor). The design overview is the only source for the admin and sponsor web screens.

The prototype is a frozen reference artefact, not a codebase to evolve. Don't refactor it, add frameworks or build tooling, or run a formatter over either HTML file. Both are hand-compacted single-file vanilla HTML/CSS/JS with no dependencies except Google Fonts; a formatter would produce an unreadable diff.

## Working with the spec

- `KRAVSPEC.md` is the spec (written in English despite the Danish filename), and it is the ONLY copy — the generated `KRAVSPEC.pdf` was deleted on 2026-12-16 because it dated from 8 October, predated every December decision, and there is no regeneration step.
- Each feature in section 4 has a "Done when:" block. Treat those as the acceptance criteria when assessing or planning work — but read §12 first: several of them have been superseded by a later decision recorded there, and §4 carries inline notes where that has happened.
- **The stack question in §12 is closed.** The app is **Flutter** (iOS 16+, Android minSdk 24), not React Native/Expo; the API is a Hono router inside a Next.js catch-all at `/api/v1`, Drizzle on Neon Postgres, on Vercel. The partner portal is that same Next.js app, and the admin and sponsor screens are new sections inside it (`/partner-portal/admin/app/*`) rather than standalone apps.
- What is still genuinely open in §12: **EU data residency** (database and functions are in `iad1`, against §10), the exact notice wording, whether a declined scan may be re-asked later in the day, the recordings access question, and the commercial ones.

## Where the current state is written down

- `docs/klar-til-launch.md` — the Danish working document: what is left for TestFlight and production, split into what only the owner can do and what is code. Measured, not claimed. Start here.
- `docs/indhold-og-datakilder.md` — where each kind of content comes from and who edits it where.
- `docs/beredskab-eventdagen.md` — the event-day runbook, in Danish: which admin page and which
  button for each thing that can go wrong on 28 January.
- The portal's `docs/attendee-app.md` — API, schema, admin pages, the maintenance scripts.

## Constraints Claude would otherwise miss

- "The app has no hard-coded content." Every content area in spec 5.0 must be editable in the partner-portal admin and reach the app without a store release.
- EU data residency is required (GDPR). Clients never call ConferenceManager directly; only the backend does.
- **A stand gets nothing until the attendee approves that stand** (2026-12-16). Every ticket buyer
  must accept the terms to buy at all, and those terms cover name, company and job title — so the
  attendee list is not opt-in and everybody is in it. A contact detail is different: a scan creates
  a PENDING lead and asks her on her own phone (More → Requests), and `shared_fields` is written
  only when she approves, in the same transaction as the decision. A decline is final for that
  stand. The one exception that reopens a request is a re-scan of somebody who had no account when
  she was first scanned. Accepting a meeting is the other place an address is released.
  There is no standing lead-sharing answer anywhere: `accounts.lead_sharing_consent` and
  `domain/lead-consent.ts` were dropped in migration 0049.
- **`accounts.directory_visible` is an ORGANISER suppression, not her choice.** A `false` means a
  deleted account or somebody taken out by hand. Don't present it as a consent.
- **Step 2 of 3 is a notice, not a consent screen.** It informs (GDPR art. 13) and has one button.
  It is still a hard gate, because a notice nobody can skip is the only kind that has been read, and
  `PATCH /me` records when she was shown it and which wording — written once and never moved, since
  the patch rides an offline outbox that may deliver twice.
- **Feature flags are read, and that is load-bearing.** `chat` gates the route (so an inbox row, a
  push payload and an `ms27://` link are all covered), `strip` can take the partner bar down without
  a release, and `slides`/`recordings` default to **true** because the release time is enforced on
  the server. §11's cut order is only real while this stays true — don't un-wire one.
- The sponsored-push daily cap is enforced across all sponsors combined, not per sponsor.
- Offline is mandatory for the QR ticket, My Program, the program, and practical info.
- UI is English-first with Danish as the required second locale. Danish in the artefacts is placeholder data or the DA share-kit variant, not the default language.

## Design tokens

Font is Raleway (Google Fonts, weights 300–800). Brand colours: Summit Blue `#1E5AC8`, Summit Cyan `#009FE3`, Summit Pink `#F8C9DF`, Award Green `#A7E0D0`, Summit Purple `#A069B4`, Gold `#F2C46B`, Ink `#1A1A2E`. The README's dark background values (`#120F2B`, `#1C1840`) are the superseded v0.1 palette; the prototype uses light by default (`#F2F6FD` / `#FFFFFF`) and dark `#0D1530` / `#16214A`. Both themes must meet WCAG AA contrast.
