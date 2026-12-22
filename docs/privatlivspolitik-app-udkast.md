# Privatlivspolitik — app-afsnittet (udkast, kort)

**Status: udkast.** Skrevet 18. december 2026 ud fra billetteksten
(`Media Summit 2027_Samtykketekst.pdf`) og holdt op mod koden — opbevaringstiderne er læst i
`retention.ts`, ikke anslået. Skal godkendes af den, der ejer billetbetingelserne, og sættes
ind på `www.mediasummit.io/privatlivs-og-cookiepolitik` **før** appen sendes til Apple.
Butikkerne åbner linket og tjekker, at det dækker appen.

**Fire ting kun I kan afgøre, før det udgives:**

1. **Databehandleraftaler og SCC'er** med hosting- og databaseleverandøren skal være på
   plads — appen kører i USA (us-east-1). Overvej samtidig, om databasen skal flyttes til
   EU inden eventet; det bliver sværere, når der ligger rigtige deltagerdata.
2. ~~3 års opbevaring af samtykkedokumentation~~ **Afgjort 18. dec af governance: 2 år,
   automatisk sletning.** Implementeret i `retention.ts` og dækket af en test.
3. **Taler-reglen**: en deltager, der også er udgivet taler, bliver i programmet og
   talerlisten, selv om hun beder om at stå af deltagerlisten. Bekræft formuleringen.
4. **Leverandørlisten** skal gennemgås og suppleres.

Dansk først, engelsk nederst.

---

# DANSK

## Media Summit '27-appen

STEP A/S, CVR-nr. 25506227, Banegårdspladsen 1A, 5000 Odense C, er dataansvarlig for
behandlingen af personoplysninger i Media Summit '27-appen. Spørgsmål, rettigheder og
tilbagekaldelse af samtykke: **info@mediasummit.io**. Appen er et tilbud til billetholdere;
du kan deltage uden den. Afsnittene ovenfor om tilmelding, fotografering og nyhedsbreve
gælder uændret.

### Hvad appen behandler

| Hvad | Oplysninger | Hvem ser det | Grundlag |
|---|---|---|---|
| Login | e-mail, engangskode (hashet), IP, enheds-id | kun os | aftale; sikkerhed (art. 6(1)(b) og (f)) |
| Billet og indgang | navn, mail, firma, titel og billetnr. fra Conference Manager; tid og sted for dørscanning | dørpersonalet ser navn, firma, billettype og evt. dit profilbillede | aftale (b) |
| Deltagerliste | navn, titel, firma | alle deltagere, sponsorer og udstillere | legitim interesse (f) — **du kan frabede dig, se nedenfor** |
| Dit eget kort | profilbillede, branche — kun hvis du selv skriver dem; hvert felt har sin egen kontakt | andre deltagere | din egen handling |
| Dit program | tilføjede sessioner, masterclass-pladser og ventelister | kun dig; andre ser alene jeres **fælles** sessioner | aftale (b) |
| Møder | tid, sted, din korte besked; dine optagne tidsrum vises som optaget/ledig | den anden part; **takker I ja, udveksles jeres e-mailadresser** | legitim interesse (f); udvekslingen sker ved din accept |
| Chat | beskeder, når et møde er accepteret | jer to; arrangørerne kun ved en anmeldelse | legitim interesse (f) |
| Standscanning | en stand, der scanner dit badge, ser kun "afventer". **Først ved dit ja** får den navn, titel, firma og e-mail — og må kontakte dig pr. mail om sin deltagelse på eventet; alt andet kræver et særskilt ja til den. Et nej er endeligt; **et ja kan trækkes tilbage** under Mere → Indstillinger → Delt med, hvorefter standen mister dine oplysninger i portalen (en allerede hentet kopi skal den selv slette) | den stand, du siger ja til | **dit samtykke (a)**, pr. stand — vi gemmer hvornår, til hvilken tekst og fra hvilken IP |
| Praktiske beskeder | påmindelser, programændringer, møder, chat, beskeder fra arrangørerne — kan slås fra enkeltvis; kritiske beskeder kommer altid igennem | — | aftale og legitim interesse |
| **Partnerbeskeder** | betalte beskeder fra sponsorer, afsenderen navngivet, højst få om dagen — **kun hvis du siger ja**; vi gemmer hvornår og til hvilken tekst | — | **dit samtykke (a)** og markedsføringslovens § 10 |
| Afstemninger | stemmer vises kun som tal (Q&A fra salen blev fjernet 22. dec. 2026) | salen / arrangørerne | legitim interesse (f) |
| Bedømmelser | "Send anonymt" er slået til som standard — anonymt betyder, at **hverken taler eller arrangører** ser dit navn | taler og arrangører, kun hvis du vælger det | legitim interesse (f) |
| Slutevaluering (NPS) | **ikke anonym** — ét svar pr. deltager, og det står på skærmen | arrangørerne | legitim interesse (f) |
| Statistik | partnerbanner og delte opslag tælles **uden** din identitet; åbning/tryk på notifikationer logges **på din konto**. Ingen tredjeparts reklame- eller sporings-SDK'er | kun os | legitim interesse (f) |
| Anmeld og blokér | hvem, hvorfor og det anmeldte indhold. **Den anmeldte får det aldrig at vide** | kun os | legitim interesse (f) |
| Notifikationsteknik | push-token, platform, sprog, appversion; levering via Apple (APNs) og Google (FCM) | leverandørerne som databehandlere | aftale (b) |

Oplysninger om kosthensyn behandles kun af arrangørerne og vises **aldrig** i appen.

### Deltagerlisten — frabed dig

Du kan altid bede om ikke at stå på listen: **Mere → Indstillinger → Privatliv → "Tag mig
af deltagerlisten"** eller en mail til info@mediasummit.io. Du forsvinder straks, vi
underretter de sponsorer, der allerede har fået listen, og du kan stadig bruge appen.
Er du også udgivet taler, bliver du stående i programmet og talerlisten.

### Hvor længe

Chat: 30 dage efter eventet · billetspejl og standscanninger: 90 dage efter eventet ·
notifikationshistorik (sendte beskeder, åbnet/trykket) og indbakke: 90 dage efter eventet ·
statistik: 90 dage · push-tokens og enheds-sessioner, der ikke er set i 90 dage: slettes ·
login-koder: 7 dage · mislykkede loginforsøg: 30 dage · driftslog: 1 år ·
samtykkedokumentation (alle samtykker, tilbagetrækninger og notits-kvitteringer): 2 år efter
eventet (slettes automatisk) · slettet konto: anonymiseres efter 30 dage.

### Leverandører og overførsel uden for EU/EØS

Vi bruger leverandører til drift (Vercel), database (Neon), filopbevaring (Vercel Blob),
mailudsendelse (Resend) og push-levering (Apple APNs og Google Firebase/FCM — de modtager
push-token og beskedens tekst som databehandlere); badge-scanning sker på enheden (Google
ML Kit, uden dataafgivelse); billetdata kommer fra Conference Manager. Appens database og
serverfunktioner kører i USA (us-east-1);
overførslen hviler på EU-Kommissionens standardkontraktbestemmelser med nødvendige
supplerende foranstaltninger.

### Dine rettigheder

Indsigt, berigtigelse, sletning, begrænsning, dataportabilitet og indsigelse — og ethvert
samtykke kan trækkes tilbage uden at påvirke det, der er sket inden. I appen under
**Mere → Indstillinger**: hent alle dine data, slet din konto, stå af deltagerlisten, slå
partnerbeskeder fra, se hvilke stande der har dine oplysninger — og trække et ja til en stand tilbage. Alt andet:
info@mediasummit.io. Du kan klage til Datatilsynet.

---

# ENGLISH

## The Media Summit '27 app

STEP A/S, CVR no. 25506227, Banegårdspladsen 1A, 5000 Odense C, Denmark, is the data
controller for personal data processed in the Media Summit '27 app. Questions, rights,
withdrawal of consent: **info@mediasummit.io**. The app is offered to ticket holders; you can
attend without it. The sections above on registration, photography and newsletters apply
unchanged.

### What the app processes

| What | Data | Who sees it | Basis |
|---|---|---|---|
| Sign-in | email, one-time code (hashed), IP, device id | us only | contract; security (art. 6(1)(b), (f)) |
| Ticket and admission | name, email, company, title and ticket no. from Conference Manager; time and place of the door scan | door staff see name, company, ticket type and your profile photo if any | contract (b) |
| Attendee list | name, title, company | all attendees, sponsors and exhibitors | legitimate interest (f) — **you can opt out, see below** |
| Your own card | photo, trade — only if you add them yourself; each has its own switch | other attendees | your own act |
| Your programme | added sessions, masterclass seats and waiting lists | you only; others see only the sessions you **share** | contract (b) |
| Meetings | time, place, your short message; your busy slots shown as busy/free | the other party; **on acceptance your email addresses are exchanged** | legitimate interest (f); the exchange happens by your acceptance |
| Chat | messages once a meeting is accepted | the two of you; organisers only if a message is reported | legitimate interest (f) |
| Badge scanning | a stand that scans you sees only "waiting". **Only on your yes** does it get name, title, company and email — and may contact you by email about its presence at the event; anything else needs a separate yes to them. A no is final; **a yes can be taken back** under More → Settings → Shared with, after which the stand loses your details in the portal (a copy it already exported is its own to delete) | the stand you say yes to | **your consent (a)**, per stand — we keep when, which wording and from which IP |
| Practical messages | reminders, programme changes, meetings, chat, organiser messages — each can be switched off; critical messages always arrive | — | contract and legitimate interest |
| **Partner messages** | paid messages from sponsors, sender named, a few a day at most — **only if you say yes**; we record when and to which wording | — | **your consent (a)** and s. 10 of the Danish Marketing Practices Act |
| Polls | votes shown as numbers only (floor Q&A was removed 22 Dec 2026) | the room / the organisers | legitimate interest (f) |
| Ratings | "Send anonymously" is on by default — anonymous means **neither speaker nor organisers** see your name | speaker and organisers only if you choose | legitimate interest (f) |
| Closing survey (NPS) | **not anonymous** — one answer per attendee, and the screen says so | the organisers | legitimate interest (f) |
| Statistics | partner strip and shared posts counted **without** your identity; notification opens/taps logged **against your account**. No third-party advertising or tracking SDKs | us only | legitimate interest (f) |
| Report and block | who, why, and the reported content. **The person reported is never told** | us only | legitimate interest (f) |
| Notification plumbing | push token, platform, language, app version; delivery via Apple (APNs) and Google (FCM) | the providers as processors | contract (b) |

Dietary information is handled by the organisers only and **never** appears in the app.

### The attendee list — opting out

You can always ask to be left off: **More → Settings → Privacy → "Take me off the attendee
list"**, or email info@mediasummit.io. You disappear at once, we notify the sponsors who
already received the list, and you can keep using the app. If you are also a published
speaker, you remain in the programme and the speaker list.

### How long

Chat: 30 days after the event · ticket mirror and badge scans: 90 days after the event ·
notification history (sent messages, opened/tapped) and inbox: 90 days after the event ·
statistics: 90 days · push tokens and device sessions not seen for 90 days: deleted ·
sign-in codes: 7 days · failed sign-in attempts: 30 days · operational log: 1 year ·
consent records (every consent, withdrawal and notice receipt): 2 years after the event
(deleted automatically) · a deleted account: anonymised after 30 days.

### Providers and transfers outside the EU/EEA

We use providers for hosting (Vercel), database (Neon), file storage (Vercel Blob), email
(Resend) and push delivery (Apple APNs and Google Firebase/FCM — they receive the push token
and the message text as processors); badge scanning runs on the device (Google ML Kit, no
data leaves it); ticket data comes from Conference Manager. The app's database and server
functions run in the United States (us-east-1); the transfer rests on the European Commission's standard contractual clauses
with the necessary supplementary measures.

### Your rights

Access, rectification, erasure, restriction, portability and objection — and any consent can
be withdrawn without affecting what happened before. In the app under **More → Settings**:
download all your data, delete your account, leave the attendee list, switch partner messages
off, and see which stands hold your details — and take a yes to a stand back. Anything else: info@mediasummit.io. You may
complain to the Danish Data Protection Agency (Datatilsynet).
