# Klar til TestFlight og produktion

Arbejdsdokument. Skrevet 15. december 2026 og afløser `docs/go-live.md`, som var fra
26. oktober og forkert fem steder. Alt herunder er **målt**, ikke hentet fra et
dokument — hvor noget ikke kan måles, står der hvordan vi finder ud af det.

**Eventet er torsdag 28. januar 2027.** Indsendelse til butikkerne bør ske midt i
januar, fordi Apple og Google kan bruge dage på en gennemgang, og en afvisning
koster en runde mere. Det giver cirka **fire uger** fra i dag.

---

## 1. Hvad der virker i dag

| Tjek | Resultat |
|---|---|
| Appens tests | **417 grønne** |
| Appens kodeanalyse | ren |
| Portalens tests | **647 grønne** |
| Portalens typetjek | rent |
| Kravspecen, deltagerdelen (§4) | 21 af 25 krav opfyldt med tests bag |
| Kravspecen, admindelen (§5) | 7 af 10 krav opfyldt |

De fire halve krav i §4 mangler tre steder **indhold**, ikke kode: lokaleplanen
(§4.8) og helpdesk-nummeret (§4.19).

Dansk er ikke et problem i appen: **593 af 593 tekster er oversat**, og de 31, der
står ens, er ord som "ok", "live" og "Masterclass". Programmet er oversat der,
hvor oversættelse betyder noget — de ni titler, der står ens, er talernes navne.
Det, der mangler dansk, er de seedede lister og indholdsdokumenter i databasen.

## 2. De tre ting der ikke kan vente

### 2.1 Få koden væk fra denne ene computer ✅ (portalen) / ❌ (appen)

Portalens gren lå **158 commits** foran sin kopi på GitHub, hvis seneste var fra
16. oktober. Alt siden da lå ét sted. **Det er sendt op nu, og repoet er privat**
(både siden og API'et svarer 404 til en anonym bruger).

**Appen har stadig ingen sikkerhedskopi overhovedet.** `MS27-event-app` har ingen
GitHub-forbindelse — hele produktet, 398 kodefiler, findes på denne disk alene.
Det skal løses. Du bestemmer hvordan: et privat GitHub-repo under STEP-Network,
eller noget helt andet.

→ **Tjek samtidig i Vercel:** om der er bygget en preview-version af grenen, og om
`DATABASE_URL` på "Preview"-miljøet peger på produktionsdatabasen. Gør den det,
kan en preview-version nå rigtige data.

### 2.2 Start Apple-tilmeldingen i dag ❌

Apple Developer Program som **organisation** koster 99 USD om året og tager **2
dage til 2 uger**, fordi det kræver et D-U-N-S-nummer først. Det er den eneste
post på hele listen med uafvendelig ventetid, og **intet på iOS kan testes før
den er på plads** — ikke én signeret bygning.

Google Play Console (organisation, 25 USD én gang, dage til 2 uger) kan vente en
smule, men ikke meget.

### 2.3 Privatlivspolitikken dækker ikke appen ❌

Siden **findes og er live** — `mediasummit.io/privatlivs-og-cookiepolitik` svarer
200, og appen linker allerede til den fra samtykkeskærmen. Det punkt kan streges
fra den gamle liste.

Men teksten handler kun om nyhedsbrevet og hjemmesiden. Den nævner ikke med ét
ord: appen, ConferenceManager, notifikationer, deltagerlisten, deling med stande,
profilbilleder, chatten, hvor længe noget gemmes, eller hvem der er dataansvarlig
for appens behandling.

Det er to problemer på én gang: oplysningspligten i artikel 13, og at begge
butikker får netop det link og tjekker, at det dækker det, I har erklæret. **Jeg
kan skrive udkastet til afsnittet om appen** — hvad der indsamles, hvorfor, hvor
længe og hvem der er ansvarlig. Det skal derefter godkendes af den, der ejer
billetbetingelserne.

---

## 3. Kun dig — før en TestFlight-bygning

- [ ] **Apple Developer Program**, organisation. Se 2.2.
- [ ] **App ID** for `dk.stepnetwork.ms27App` med **Push Notifications** slået til.
- [ ] **App Store Connect-post** oprettet: navn, sprog, kategori, SKU.
- [ ] **APNs-nøgle (.p8)** og dens nøgle-id. Apple viser filen én gang. Gem den.
- [ ] **De fire CM-variabler i Vercel** (Production og Preview):
      `CM_ADMIN_API_URL`, `CM_REST_API_URL`, `CM_API_USERNAME`, `CM_API_PASSWORD`.
      Uden dem kan ingen rigtig deltager logge ind — testerne ser en tom app.
- [ ] **To hemmeligheder genereret én gang** og aldrig skiftet bagefter:
      `APP_SESSION_PEPPER` og `APP_TICKET_QR_SECRET` (mindst 32 tegn).
      Skifter du den sidste efter lancering, holder alle billet-QR-koder op med
      at virke på de telefoner, de allerede ligger på.
- [ ] **`PORTAL_EMAIL_MODE=live`.** Standardværdien er `dev`, som sender hver
      eneste login-kode til én postkasse.
- [ ] **Beslut datacenter-spørgsmålet.** Både databasen og API'et kører i `iad1`
      (USA). Kravspecen §10 kræver EU. Det er en juridisk beslutning, og den
      bliver dyrere at træffe, når der ligger rigtige deltagerdata.
- [ ] **Godkend privatlivsmærkaterne** til App Store. De er allerede skrevet
      (`app/README.md`); du skal læse dem igennem og stå inde for dem.

**Afgjort 15. december:** anmelderen logger ind med en **fast demokode**, ikke en
postkasse. Den er bygget nu (se 5.1) — du skal bare vælge en adresse og en
sekscifret kode, når tiden kommer.

## 4. Kun dig — før en offentlig udgivelse

- [ ] **Google Play Console**, organisation.
- [ ] **Play-post oprettet og Play App Signing slået til.** Opret
      upload-nøglen og gem den et sted, der overlever en død computer.
- [ ] **En supportkontakt** — mail eller side.
- [ ] **Butikstekster**: kort og lang beskrivelse samt søgeord, **på både engelsk
      og dansk** (begge sprog ligger i appen, så begge sider bør findes).
- [ ] **Aldersvurdering** på begge butikker, og Googles "Data safety"-formular
      underskrevet.
- [ ] **Firebase-projekt** under STEPs Google-konto, Android-appen registreret med
      `dk.stepnetwork.ms27_app`, og service-konto-nøglen hentet. Kun til
      Android-notifikationer; iOS taler direkte med Apple.
- [ ] **Beslut om der skal være fejlrapportering** (Sentry). Der er ingen i dag —
      hverken i appen eller i API'et. At udgive uden er et valg, men det bør være
      et bevidst valg.

## 5. Mig — kode og konfiguration

### 5.1 Lavet i dag

- **Chat kan slukkes fra portalen igen.** Kravspec §11 nævner 1:1-chat som det
  andet, der skæres, "feature flags, no code change" — men intet læste flaget.
  Rammer man tiden i januar, var det blevet en kodeændring og en ny indsendelse.
  Nu sidder låsen på ruten, så den også dækker et notifikations-tryk og et dybt
  link, ikke kun knappen.
- **En fejl fundet undervejs:** trykkede man "Besked" på en person, man var gået
  ind på fra Min dag, fandtes ruten ikke, og man blev smidt ud i programmet.
- **Slides og optagelser blev skjult, selv når de var udgivet** — standardværdien
  i appen var "fra", mens serveren udgiver "til". Udgivelsestidspunktet styres
  alligevel på serveren, så flaget er en nødbremse, ikke en port.
- **Samtykket kan nu fremvises.** Registreringen har virket siden 24. november,
  men ingen læste den tilbage: den var ikke i deltagerens eget dataudtræk, der var
  ingen adminvisning, og en kontosletning slukkede synligheden helt uden et spor.
  Det er den halvdel af artikel 7 der tæller. Samtykkebeviset har nu også sin egen
  opbevaringsregel — tre år efter eventet, mens driftslogfilerne ryger efter ét.
- **Apples anmelder kan logge ind uden en postkasse.** En fast kode, der kun
  virker for de adresser, du sætter på listen. Alt andet er uændret: udløb,
  engangsbrug, fem forsøg og hastighedsgrænsen gælder stadig. `/api/v1/health`
  viser `demoSignIn`, så ingen behøver huske, at den stadig er tændt.
- **Den røde ende-til-ende-test er rettet.** Den talte 24 demosessioner, der ikke
  findes mere. Værre endnu: en af dens kontroller gik igennem på en **tom** liste
  og ville have meldt grønt over ingenting. Den hviler nu på sine egne data.

### 5.2 Tilbage, og det største først

- [ ] **Læg API-grenen sammen med `main` og udgiv den.** Dette er den hårde
      blokering: `mediasummit.io/api/v1/health` svarer med hjemmesidens HTML, ikke
      JSON — **API'et findes ikke i produktion**. En TestFlight-bygning peger
      derhen, så testerne ville få en tom app. Grenen er 100 commits foran og 3
      bagud, **uden én overlappende fil**, så sammenlægningen er næsten
      konfliktfri. (Den gamle liste sagde 61 commits. Det var forkert.)
- [ ] **Kør migrationerne 0035–0046 på produktionsdatabasen** — tolv stykker, alle
      kun tilføjende. Se afsnit 7: tallet skal bekræftes, ikke tros.
- [ ] **Skift `aps-environment` til `production`.** Én linje, men den skal ske
      *sammen med* `APNS_ENV=production` på serveren, og den ødelægger
      notifikationer på en telefon i kabel — så det er det allersidste før den
      første upload.
- [ ] **`FCM_MODE=live` og `APNS_MODE=live`.** Begge står på `dry`, som melder
      notifikationer sendt, mens intet forlader serveren.
- [ ] **Opret `android/key.properties`.** Indtil den findes, signerer
      `flutter build appbundle --release` **med fejlnøglen** og skriver kun en
      advarsel. Play afviser filen ved upload.
- [ ] **Afgør app-id'et endeligt.** `build.gradle.kts:32` kalder stadig
      Android-id'et en pladsholder, mens `go-live.md` kaldte det permanent. Den
      første upload til en af butikkerne fryser det for altid.
- [ ] **Hæv versionsnummeret** før hver upload. Det står stadig på `1.0.0+1`, og
      App Store Connect afviser et nummer, der er brugt før.
- [ ] **Firebase-værdierne ind i `app/env/prod.json`**, når projektet findes. Uden
      dem registrerer Android slet ingen notifikationer — og appen **fejler
      stille**, uden en eneste fejlmeddelelse.
- [ ] **Tjek signeringen på det første arkiv.** Projektet har ingen eksplicit
      signeringsindstilling og arver `iPhone Developer`; et distributionsarkiv vil
      have `Apple Distribution`.
- [ ] **Skærmbilleder** til begge butikker, når det rigtige program er inde.
      Værktøjet findes; billederne gør ikke. Google mangler desuden et
      **1024×500 forsidegrafik** og et 512×512 ikon, som intet værktøj laver, og
      som ikke står på nogen gammel tjekliste.
- [ ] **Svar for Firebase i Apples spørgsmål om tredjeparts-SDK'er**, eller fjern
      Firebase fra iOS-bygningen. Koden er med i iPhone-appen, selv om den aldrig
      bruges der.
- [ ] **Overvej `USE_EXACT_ALARM` i stedet for `SCHEDULE_EXACT_ALARM`.** Google
      kigger ekstra på den sidste.

### 5.3 Ting jeg ville tage, hvis der bliver tid

- [ ] **§5.3: en afvist sponsorbesked siger det ikke til sponsoren.** Begrundelsen
      kan læses, hvis sponsoren selv logger ind. Der sendes ingen mail.
- [ ] **§5.5: en arrangør kan ikke aflyse et møde** eller skjule en chatbesked.
      Eneste vej er at slette hele kontoen.
- [ ] **Intet overvåger noget.** Ingen fejlrapportering, ingen oppetidsovervågning,
      ingen vagtplan, og ingen `runbook-event-day.md`. `/api/v1/health` er godt
      bygget og ingen kigger på det.
- [ ] **Belastningstesten findes ikke.** Spidsbelastningen når dørene åbner er
      aldrig simuleret. Og Neons "skrue ned til nul" skal slås fra inden januar,
      ellers rammer den første forespørgsel om morgenen en kold start.
- [ ] **`flutter test` fra rodmappen skriver "Test directory not found" og
      afslutter med kode 0.** Kører en automatisk bygning den fra det forkerte
      sted, melder den en grøn testkørsel, der aldrig fandt sted.

## 6. Indhold — fra dem der planlægger eventet

Intet herunder kræver en ny app-version. En rettelse i portalen er ude hos
deltagerne på under et minut.

- [ ] **Udgiv de solgte masterclasses og breakouts.** De oprettes automatisk som
      **kladder**, og en kladde er usynlig. Lige nu er der **ingen udgivet
      masterclass**, så fanen Masterclass er tom for en deltager. Nogen skal
      trykke udgiv.
- [ ] **Oplægstitler.** De findes ikke på Monday-tavlen, så appen viser talerens
      navn som titel, præcis som hjemmesiden. **To rigtige titler er netop landet**
      på hjemmesiden — Karen Nelson-Field og Alistair Dent, sidstnævnte med både
      billede og bio. De skal hentes ind i appen (se afsnit 8).
- [ ] **Jakob Ellemann-Jensen mangler stadig en bio.** De otte andre har.
- [ ] **Lokaleplanen** tegnet op efter den endelige plan fra CEC og The Hangar.
- [ ] **Mødelokaler.** `meeting_locations` er tom, og **indtil der står ét lokale,
      kan ingen bede om et møde.**
- [ ] **Sponsorlogoer** i en lys og en mørk udgave, plus standnumre.
- [ ] **Det rigtige helpdesk-nummer.** Der står `+45 12 34 56 78` i dag, og det er
      et trykbart telefonlink — en deltager kan ringe til et opdigtet nummer.
- [ ] **Praktisk info**: døre, garderobe, wifi, mad, kontakter.
- [ ] **Dansk oversættelse af de seedede lister og indholdsdokumenter.** Det er
      redaktionelt arbejde uden teknisk blokering — og det eneste punkt på listen
      uden en ejer.

## 7. Det vi ikke ved

**Hvad produktionsdatabasen allerede har kørt.** Alle dokumenter er forkerte om
det, inklusive den gamle `go-live.md`, fordi migrationerne blev omnummereret den
14. december. Mit bedste bud er, at 0000–0034 er kørt og **0035–0046 mangler** —
tolv stykker. Men Drizzle genkender en migration på **indholdets fingeraftryk**,
ikke på filnavnet, så det eneste rigtige svar står i tabellen
`drizzle.__drizzle_migrations` på produktionsdatabasen. **Det skal læses, før der
køres noget** — og det gør vi sammen, fordi `DATABASE_URL` peger på produktion.

**Om der kører en preview-version af API-grenen i Vercel.** Se 2.1.

## 8. Rækkefølge

**Denne uge (15.–19. december)**
1. Appen får en sikkerhedskopi (2.1).
2. Apple-tilmeldingen sat i gang (2.2) — ventetiden løber imens.
3. Jeg skriver udkastet til privatlivspolitikkens app-afsnit (2.3).
4. Vi læser `drizzle.__drizzle_migrations` på produktion sammen (7).
5. Jeg henter de to nye oplægstitler og Alistairs billede og bio ind i appen.

**Ugen efter (22.–31. december)**
6. API-grenen lægges sammen med `main`, migrationerne køres, API'et udgives — og
   `mediasummit.io/api/v1/health` svarer med JSON. Alt iOS afhænger af det.
7. Variablerne ind i Vercel (afsnit 3), inklusive de tre, der fejler stille.
8. Indholdet lægges ind, og de solgte sessioner udgives (6).

**Første uge af januar**
9. Første signerede bygning, `aps-environment` skiftet, TestFlight internt.
10. Skærmbilleder af det rigtige program, butikstekster, aldersvurdering.
11. Notifikationer afprøvet på en rigtig telefon, begge platforme.

**Midt i januar**
12. Indsendelse, med plads til én afvisning før eventet.

---

Det tekniske overblik — API, database, og hvilke filer der gør hvad — står i
portalens `docs/attendee-app.md`. Hvor appens indhold kommer fra, og hvem der
retter hvad i portalen, står i `docs/indhold-og-datakilder.md` ved siden af denne
fil.
