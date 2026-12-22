# Beredskab — torsdag 28. januar 2027

Til den, der sidder med portalen på dagen. Skrevet 16. december 2026.

Alt herunder sker i **mediasummit.io/partner-portal/admin/app**. Du skal bruge
admin-adgangskoden. Hver handling står med den fane, den ligger på, og hvad den
gør ude i appen — for en deltager mærker det inden for et minut.

**Først, hvis noget virker helt galt:** åbn
`https://www.mediasummit.io/api/v1/health` i en browser. Den svarer med en linje,
der siger om databasen svarer (`db`), om notifikationer faktisk kan sendes
(`push.fcm.usable`, `push.apns.usable` — står der `"mode":"dry"`, går der
ingenting ud), om ConferenceManager er sat op (`cm.configured`) og hvornår
deltagerlisten sidst blev hentet (`cm.lastSyncAt`, `cm.stale`). Den linje
besvarer de fleste "virker serveren?"-spørgsmål på fem sekunder.

---

## 1. En besked til alle, nu

**Fanen Pushes.**

1. Skriv beskeden. Vælg modtagere.
2. **Tryk "Estimate" først.** Den viser hvor mange der rent faktisk får den,
   uden at sende noget. Gør det hver gang — det er den eneste måde at opdage,
   at man har ramt 12 personer i stedet for 900.
3. Send.

**Hvis det haster — en aflysning, en evakuering, en ændring alle skal se:** sæt
flueben i **critical**. En kritisk besked går uden om deltagerens egne
notifikationsindstillinger og uden om stilletimerne. Den går *ikke* uden om en
telefon, der ikke har givet lov til notifikationer — den findes ikke.

Brug den sparsomt. Den er det eneste, der kan vække nogen, der har slået alt
fra, og den mister sin virkning hvis den bruges til almindelige beskeder.

**Sponsorernes beskeder kører af sig selv — hvis de er godkendt med tidspunkt.**
Rutinen er: godkend alle indsendte sponsorbeskeder **dagen før** (sponsorens
ønskede tidspunkt følger med ind i godkendelsen), så sender serveren dem selv
på klokkeslættet. Intet sponsoreret går nogensinde ud uden jeres godkendelse,
så en besked, en sponsor først indsender på selve dagen, bliver liggende som
*submitted* — kig derfor forbi Pushes-fanen et par gange i løbet af dagen,
eller meld en deadline ud til sponsorerne (dagen før). Kappen på 3 sponsorerede
beskeder pr. deltager pr. dag og deltagerens eget ja/nej passer sig selv.

## 2. En deltager kan ikke komme ind

**Fanen Attendees** → søg på navn eller mail → åbn personen.

- **"Har logget ind på en anden telefon"**: det er det normale. Appen tillader
  én telefon ad gangen. Tryk **Unbind**, og personen kan logge ind på ny.
- **Koden kom aldrig**: tjek **Tickets & CM** at personen overhovedet står i
  billetlisten. Gør hun ikke, tryk **Check now** — den henter listen fra
  ConferenceManager igen. Står hun der stadig ikke, er billetten ikke aktiv i
  ConferenceManager, og det er CEC's ende.
- **Revoke session** logger personen ud af den telefon, hun sidder med. Den
  sender samtidig en synlig besked til telefonen om, at der er logget ind et
  andet sted. Sig det til hende først — ellers ser det ud som et indbrud.

## 3. En masterclass er fuld, og der er plads i lokalet

**Fanen Masterclasses.**

- **Hæv antallet af pladser.** Virker med det samme i appen.
- **Du kan ikke sænke det under antallet af bookede.** Databasen afviser det,
  ikke skærmen — så fejlen ser teknisk ud. Fjern først nogen fra listen.
- **Tilføj en person i hånden** med mailadressen, også ud over loftet hvis du
  sætter flueben i force.
- **Promote next** tager den første fra ventelisten ind. Hun får en besked.

## 4. Et oplæg flytter sig, bliver aflyst, eller skal frem

**Fanen Programme** → find sessionen → åbn den.

- **Udgiv** gør en kladde synlig. **En kladde ses af ingen.** Solgte
  masterclasses og breakouts oprettes altid som kladder — de bliver ikke
  synlige af sig selv.
- **Aflys** fjerner den fra programmet uden at slette den, så I kan se hvad der
  skete.
- Ændrer du tid, scene eller rum på en **udgivet** session, laver portalen
  automatisk et **udkast** til en besked til dem, der har gemt den i deres
  program. Den sendes ikke af sig selv. Gå til **Pushes** og send den.
- **Tiden på en masterclass eller breakout sidder på det solgte felt**, ikke på
  sessionen. Retter du tiden i sessionen, flytter du kun den ene session, og den
  er derefter løsrevet fra salget for altid. Skal hele blokken flyttes, gør det
  på bloktiderne øverst i Breakouts-visningen.

## 5. Noget i appen skal slukkes

**Fanen Content → Feature flags.**

Hver af disse kan slås fra, og appen retter sig inden for et minut, uden en ny
version i App Store:

| Kontakt | Hvad den slukker |
|---|---|
| `chat` | Beskeder mellem to deltagere. Knappen forsvinder, og links dertil fører ingen steder. |
| `strip` | Partnerbjælken øverst. Brug den hvis et logo er forkert, eller en sponsor trækker sig. |
| `qa`, `polls` | Afstemninger under sessionerne (`qa` er død: Q&A blev fjernet 22. dec — lad den stå på false). |
| `ratings`, `nps` | Bedømmelser og den afsluttende tilfredshedsmåling. |
| `slides`, `recordings` | Slides og optagelser på sessionssiderne. |
| `leads` | Lead-scanning for udstillere. |
| `kit` | Del-på-LinkedIn-kortene. |

**Den vigtigste knap på hele siden er Rollback.** Har nogen udgivet noget
forkert — en forkert tekst, en ødelagt liste, en forkert indstilling — så ruller
Rollback tilbage til en tidligere version, og det tager under et minut. Du
behøver ikke finde ud af hvad der gik galt først.

**En advarsel:** `minAppVersion` er ikke en kontakt som de andre. Sætter du den
højere end den version, folk har installeret, bliver **alle** sendt til en
"opdatér appen"-skærm og kan ikke komme videre. Rør den ikke på dagen.

## 6. Nogen opfører sig dårligt

**Fanen Moderation.** Køen ligger med den ældste ubehandlede øverst, og viser
hvem der er anmeldt, hvorfor, anmelderens egne ord, og den besked det handler
om. Ved siden af står to tal: hvor mange anmeldelser der er om personen, og
hvor mange der har blokeret hende.

- **Den anmeldte får det aldrig at vide.** Ingen besked, ingen notifikation,
  intet i appen. Det er med vilje, og det skal det blive ved med at være.
- Markér som **behandlet** eller **afvist**.
- En grov bedømmelseskommentar skjules på **Feedback**. En skjult kommentar
  tæller ikke med i gennemsnittet og kommer ikke med i talerens rapport.

## 6b. En deltager har trukket en lead-deling tilbage

Deltageren kan selv trække et ja til en stand tilbage (Indstillinger → Delt med).
Standen mister øjeblikkeligt oplysningerne i portalen og i sin CSV — det klarer
systemet. Jeres opgave er kun opfølgningen: har standen allerede hentet sin CSV,
skal den have besked om at slette kopien. Træk **Admin → App → Export →
app-leads**; tilbagetrukne rækker står som "withdrawn" med tidspunkt.

## 7. Døren

**Fanen Check-in.** Scan med kameraet, eller find personen og tjek hende ind i
hånden. **Undo** fortryder. Appens check-in er vores eget tal og sendes ikke
tilbage til ConferenceManager; scanner CEC også i deres eget system, viser
portalen begge tal hver for sig.

## 8. Afstemninger på scenen

**Fanen Live** → vælg sessionen.

Åbn og luk afstemninger. Der er et link til en storskærmsvisning af
resultaterne; `Rotate token` laver et nyt link, hvis det gamle er havnet et
forkert sted. (Q&A fra salen blev fjernet 22. dec.)

## 9. Udtræk til CEC og til jer selv

Under **Attendees** og **Tickets & CM** ligger CSV-udtræk: deltagere, billetter,
check-ins. Et udtræk respekterer samtykket — en deltager, der har sagt nej til
at være synlig, er ikke med. Vil du have hele listen alligevel, skal du skrive
en begrundelse, filen hedder noget andet, og det står i første linje af den.

## 10. Hvem gør hvad

Udfyld inden dagen:

| Rolle | Hvem | Telefon |
|---|---|---|
| Portalen og beskederne | | |
| Døren og check-in | | |
| Moderation | | |
| Hvis serveren er nede | | |

---

## Det er værd at vide, men kan ikke ordnes på dagen

- **Ingen overvåger noget automatisk.** Der er ingen fejlrapportering og ingen
  oppetidsovervågning. `/api/v1/health` er godt bygget, og nogen skal huske at
  kigge på det. Aftal hvem, og hvor ofte.
- **Spidsbelastningen når dørene åbner er aldrig afprøvet.** Databasen bør have
  slået "skru ned til nul" fra inden januar, ellers rammer den første
  forespørgsel om morgenen en kold start.
- En ændring i portalen når ud til en telefon på mellem tyve og firs sekunder,
  og med det samme hvis deltageren lige har åbnet appen igen.
