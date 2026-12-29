# Google Play-tekster — Media Summit '27 (version 1.0.0, build 3)

Alt til Play Console, klar til at kopiere. Grænserne er Googles; teksterne er
talt efter. Standardsprog: **engelsk**, med dansk som ekstra oversættelse.
Grafik: `app/assets/brand/play-feature-1024x500.png` (feature graphic) og
`play-icon-512.png` (butiksikon). Skærmbilleder: genbrug telefonsættet fra
`app/build/prod-store-shots` og tablet-sættet fra `ipad-store-shots`.

## App-navn (≤30)

EN/DA: `Media Summit '27` (16)

## Kort beskrivelse (≤80)

EN: `The official attendee app — programme, ticket, meetings and more.` (66)

DA: `Den officielle deltager-app — program, billet, møder og meget mere.` (69)

## Fuld beskrivelse (≤4000)

Brug den fulde beskrivelse fra `docs/app-store-tekster.md` (EN og DA) — samme
tekst gælder uændret; den holder sig langt under grænsen.

## Kategori og kontakt

- App-kategori: **Business** (evt. Events, hvis den tilbydes)
- Kontakt-mail: info@mediasummit.io · Website: https://www.mediasummit.io
- Privacy Policy URL: `https://www.mediasummit.io/privatlivs-og-cookiepolitik`

## App access (demo-logins til Googles reviewere)

"All or some functionality is restricted" → tilføj instruktioner:

```
The app is for ticket holders of a real conference (28 Jan 2027, Copenhagen).
Review accounts (no mailbox involved — a fixed 6-digit code):
  Attendee 1: applereview1@mediasummit.io
  Attendee 2: applereview2@mediasummit.io
  Exhibitor staff: applereview-stand@mediasummit.io (use "Staff sign-in")
  Code for all three: <APP_DEMO_CODE — samme som hos Apple>
One active device per ticket. Attendee 1 and 2 share an accepted meeting with
a chat thread (Meet -> Robin Reviewer -> Message). Chat requires a mutually
accepted meeting; every profile/message can be reported and blocked.
```

## Data safety-skemaet (samme fakta som Apples labels)

- **Collects data:** Yes · **Shares data:** kun udstillere deltageren selv har
  godkendt i appen (erklæres som "data shared with third parties" for
  Name/Email med formål "App functionality", brugerstyret)
- Indsamlet, alle "linked to user", ingen tracking, kryptering i transit: ja,
  sletning kan anmodes (i appen: Settings → Delete my account):
  - **Personal info:** Name, Email address
  - **Photos:** Profilbillede (valgfrit, brugerens eget valg)
  - **Messages:** In-app-beskeder (chat, mødebeskeder)
  - **App activity:** App interactions (push åbnet/trykket på kontoen;
    partnerbanner-tal er aggregerede)
  - **Device or other IDs:** Device ID (push-token, én-enhed-pr.-billet)
- **Ikke indsamlet:** position, kontakter, filer, browserhistorik, økonomi,
  sundhed

## Content rating (IARC-spørgeskemaet)

Svar nej/ingen til alt (vold, sex, stoffer, gambling, had). **Undtagelser —
svar ærligt JA til:** "users can communicate/interact" (1:1-chat med
moderation/anmeld/blokér) og "shares user-provided personal info with third
parties under user control" hvis spurgt (lead-delingen). Resultat bliver
typisk PEGI 3/Everyone eller let forhøjet pga. chat — begge fint.

## Øvrigt

- **Ads:** No · **In-app purchases:** No
- **Target audience:** 18+ (fagkonference) — vælg ældste gruppe, IKKE børn
- **Play App Signing:** sig JA ved første upload (Google holder app-nøglen;
  vores `signing/ms27-upload.jks` er kun upload-nøglen)
- Udrulning: **Production** med "managed publishing"/manuel udgivelse, så
  godkendelsen ligger klar, og I selv trykker udgiv — som hos Apple
