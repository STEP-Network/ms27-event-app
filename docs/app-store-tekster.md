# App Store-tekster — Media Summit '27 (version 1.0.0, build 3)

Alt herunder kan sættes direkte ind i App Store Connect. Længdegrænserne er
Apples; hver tekst er talt efter. Primært sprog: **engelsk (UK eller US)**, med
dansk som ekstra lokalisering.

## Navn og undertitel

| Felt | EN | DA |
|---|---|---|
| Navn (≤30) | `Media Summit '27` (16) | samme |
| Undertitel (≤30) | `Your day at The Hangar` (22) | `Din dag i The Hangar` (20) |

## Promotional text (≤170, kan ændres uden ny build)

EN: `The official attendee app for Media Summit '27 — 28 January 2027, The Hangar, Copenhagen. Programme, ticket, meetings and more.` (129)

DA: `Den officielle deltager-app til Media Summit '27 — 28. januar 2027, The Hangar, København. Program, billet, møder og meget mere.` (128)

## Beskrivelse (≤4000)

EN:

```
The official app for attendees of Media Summit '27 — 28 January 2027 at The Hangar, Copenhagen.

Everything you need on the day, in your pocket:

• YOUR TICKET — your personal QR code, ready at the door, works offline.
• PROGRAMME — keynotes, breakouts and masterclasses with speakers, times and rooms. Save sessions to My day and book masterclass seats (with waitlists).
• MY DAY — your personal schedule with reminders 10 minutes before each item.
• MEET — see who's there, and request meetings with other attendees: pick a time, add a note, chat once you both say yes.
• LIVE — vote in polls while a session is on stage.
• PARTNERS — the sponsors and exhibitors behind the day.
• SHARE — ready-made LinkedIn images and texts to tell your network you're going.
• PRACTICAL — getting there, wardrobe, wifi, food and who to ask.

Signing in requires a Media Summit '27 ticket: enter the email you bought your ticket with and we send you a code. One active device per ticket.

You decide what you share: your details reach an exhibitor only when you say yes to that exhibitor's request in the app, and sponsor messages arrive only if you opt in. Everything can be changed later under Settings.

Media Summit is organised by STEP A/S. Privacy policy: https://www.mediasummit.io/privatlivs-og-cookiepolitik
```

DA:

```
Den officielle app for deltagere på Media Summit '27 — 28. januar 2027 i The Hangar, København.

Alt du skal bruge på dagen, lige ved hånden:

• DIN BILLET — din personlige QR-kode, klar ved døren, virker offline.
• PROGRAM — keynotes, breakouts og masterclasses med talere, tider og lokaler. Gem sessioner i Min dag og book masterclass-pladser (med venteliste).
• MIN DAG — dit personlige skema med påmindelser 10 minutter før hvert punkt.
• MEET — se hvem der kommer, og anmod andre deltagere om møder: vælg et tidspunkt, skriv en besked, og chat når I begge har sagt ja.
• LIVE — stem i afstemninger, mens en session er på scenen.
• PARTNERE — sponsorerne og udstillerne bag dagen.
• DEL — færdige LinkedIn-billeder og -tekster, så dit netværk ved, du kommer.
• PRAKTISK — transport, garderobe, wifi, mad og hvem du kan spørge.

Login kræver en billet til Media Summit '27: indtast den mail, du købte billet med, og vi sender dig en kode. Én aktiv enhed pr. billet.

Du bestemmer selv, hvad du deler: en udstiller får først dine oplysninger, når du siger ja til netop den udstillers anmodning i appen, og partnerbeskeder kommer kun, hvis du selv slår dem til. Alt kan ændres senere under Indstillinger.

Media Summit arrangeres af STEP A/S. Privatlivspolitik: https://www.mediasummit.io/privatlivs-og-cookiepolitik
```

## Keywords (≤100 tegn, kommasepareret, ingen mellemrum efter komma)

EN: `media,summit,conference,event,copenhagen,networking,programme,advertising,marketing,agenda` (91)

DA: `media,summit,konference,event,københavn,netværk,program,annoncering,marketing,billet` (85)

## URL'er

- Support-URL: `https://www.mediasummit.io/om`
- Marketing-URL: `https://www.mediasummit.io`
- Privacy Policy URL: `https://www.mediasummit.io/privatlivs-og-cookiepolitik`

## Kategori og aldersgrænse

- Primær kategori: **Business** (sekundær: Productivity)
- Age rating-spørgeskemaet: svar **nej/ingen** til alt (ingen vold, gambling,
  medicinsk info, brugergenereret indhold med web-adgang osv.) → **4+**.
  Bemærk: appen HAR brugergenereret indhold (chat/Q&A-frit) — Apple spørger om
  "unrestricted web access" og lignende, ikke om 1:1-chat; chatten er lukket
  (kræver accepteret møde), har anmeld + blokér og moderation, hvilket er
  Apples guideline 1.2-krav — det står i review-noterne.

## App Review-noter (indsættes i "Notes" + demo-felterne)

```
SIGN-IN FOR REVIEW
The app is for ticket holders of a real conference (28 Jan 2027, Copenhagen).
Use these review accounts — enter the email, tap "Send code", then enter the
fixed 6-digit code below (no mailbox is involved for these accounts):

  Attendee 1: applereview1@mediasummit.io
  Attendee 2: applereview2@mediasummit.io
  Exhibitor staff: applereview-stand@mediasummit.io  (use "Staff sign-in")
  Code for all three: <APP_DEMO_CODE>

NOTES
- One active device per ticket: signing the same account in on a second
  device signs the first out. Use different accounts on different devices.
- Attendee 1 and 2 already have an ACCEPTED meeting with a chat thread
  (Meet → Robin Reviewer → Message), so meetings + chat can be reviewed on
  one device. Cancelling that meeting lets you create a fresh request.
- User-generated content (guideline 1.2): chat exists only between two
  attendees who both accepted a meeting. Every profile and message can be
  reported (flag icon) and the other person can be blocked; organisers
  moderate reports from a web dashboard.
- The exhibitor account demonstrates lead scanning (More → Leads): scanning
  an attendee's ticket QR only ASKS that attendee on their own phone;
  nothing is shared until they approve.
- Push notifications are optional; the app is fully usable without them.
```

## Skærmbilleder

6,7" (obligatorisk, 1290×2796): køres fra `tool/drive_shots.sh` på en
iPhone 17 Pro Max-simulator — program, billet, session, Meet, Min dag.
Samme sæt kan genbruges til 6,5". iPad: appen er iPhone-only (ingen
iPad-skærmbilleder nødvendige, hvis "iPhone apps on iPad" accepteres).

## Øvrige indsendelsesfelter

- Copyright: `© 2027 STEP A/S`
- Export compliance: `ITSAppUsesNonExemptEncryption=false` står i Info.plist —
  spørgsmålet stilles ikke pr. build.
- Udgivelse: **Manually release this version**.
- Content rights: appen viser kun eget/licenseret indhold → "No".
