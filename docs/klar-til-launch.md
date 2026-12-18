# Klar til TestFlight og produktion

Arbejdsdokument. Opdateret **16. december 2026**. Alt herunder er målt, ikke
hentet fra et dokument — hvor noget ikke kan måles, står der hvordan vi finder
ud af det.

**Eventet er torsdag 28. januar 2027.** Indsendelse til butikkerne bør ske midt
i januar, fordi Apple og Google kan bruge dage på en gennemgang, og en afvisning
koster en runde mere. Det giver cirka **fire uger**.

Ved siden af denne fil: `beredskab-eventdagen.md` (hvad du trykker på, på
dagen) og `indhold-og-datakilder.md` (hvem retter hvad, og hvor).

---

## 1. Hvad virker i dag

| Tjek | Resultat |
|---|---|
| Appens tests | **421 grønne** |
| Appens kodeanalyse | ren |
| Portalens tests | **658 grønne** |
| Portalens typetjek | rent |
| Ende-til-ende på simulatoren mod udviklingsdatabasen | **grøn, 2 min 38 s, 23 skærmbilleder** |
| Link-revision over hele portalen | 1 kendt, allerede eksisterende fejl |
| Kravspecen §4 / §5 | 21 af 25 og 7 af 10 opfyldt med tests bag |

Ende-til-ende-kørslen går hele vejen: find billet → samtykke → opsætning →
program → tilføj → book plads → Min dag → billet → mød en anden → anmod om møde
→ accepter → chat → gem kontakt → bedøm → log ud → log ind igen.

**På udviklingsdatabasen ligger nu det rigtige program**: 27 sessioner, alle
udgivet, med rigtige tider, talere, billeder og bio. De to rigtige oplægstitler,
der er landet på hjemmesiden — Karen Nelson-Field og Alistair Dent — er med, og
deres abstracts også.

## 2. Tre fejl rettet i dag, som hver især ville have kostet en TestFlight-dag

**Appens produktionsadresse manglede `www`.** `mediasummit.io` sender et 308
videre til `www.mediasummit.io`, og Dart følger det på en hentning men ikke på
en indsendelse. Programmet ville altså være læst fint, mens login, tilmelding,
booking, møder, beskeder, lead-scanning og bedømmelser alle fejlede. Det ville
have lignet "API'et er i stykker". Rettet fire steder mere og spærret med to
tests.

**Hvert eneste talerbillede pegede på en filsti på telefonen.** Hjemmesiden
gemmer dem som `/speakers/navn.jpg`, og appens billedindlæser læser en indledende
skråstreg som "en fil på denne telefon". Ni talere, ingen fejlmeddelelse, bare
ingen ansigter.

**Partnerbjælken kunne ikke slukkes.** Samme fejltype som chat-flaget i går:
kontakten fandtes, intet læste den. Trak en sponsor sig på dagen, var der ingen
anden udvej end en ny version i App Store.

## 3. Og én, der ville have ødelagt produktionssætningen

Det her er dagens vigtigste fund, og det står i Drizzles egen kildekode:

```js
if (!lastDbMigration || Number(lastDbMigration.created_at) < migration.folderMillis)
```

En databaseændring køres **kun**, hvis dens tidsstempel er nyere end den
nyeste, der allerede er registreret. Da filerne blev omnummereret den 14.
december, flyttede filnavnene sig, men tidsstemplerne gjorde ikke — **otte af
dem står nu ældre end en fil med et lavere nummer.**

Hvad det allerede har kostet: på udviklingsdatabasen blev tre ændringer aldrig
kørt, og portalens Inventory-side har svaret med en serverfejl lige siden, mens
værktøjet hver gang meldte "gennemført". Jeg kørte det i dag, og det meldte
"gennemført" igen.

Hvad det ville have kostet på produktionen: **syv af de tolv ventende ændringer
ville være sprunget over i stilhed** — heriblandt de to, der opretter tabellerne
som de fem sidste bagefter ændrer i. Enten var kørslen stoppet halvvejs, eller
også var databasen endt i en tilstand, API'et ikke kan betjene, med en grøn log.

Rettet: `scripts/app-migrate.ts` afgør hvad der mangler ud fra **indholdets
fingeraftryk** i stedet for tidsstemplet, kører i tørkørsel som standard, og
siger højt hvor mange af dem det gamle værktøj ville have sprunget over. De tre
manglende er kørt på udviklingsdatabasen, og serverfejlen er væk.

## 4. De tre ting, der ikke kan vente

### 4.1 Appen har en sikkerhedskopi ✅ *(16. december)*

Appen ligger nu på GitHub i **`STEP-Network/ms27-event-app`**, privat, med hele
historikken — 91 commits. Tjekket før den blev sendt: ingen fil med en
hemmelighed er nogensinde blevet committet, og `.gitignore` dækker `.env*`,
`*.p8`, `*.keystore`, `key.properties` og `google-services.json`.
Byggekontrollen (`.github/workflows/ci.yml`) kører nu ved hvert push, og den
er **grøn**. Den fandt tre ting, som ikke kunne ses her på maskinen:

- Flutter-versionen er nu låst til 3.47.2. Uden låsen tog CI en nyere
  udgave, hvor `package:flutter/material.dart` er markeret forældet —
  hundredvis af advarsler i hver eneste fil.
- **Riverpod-tjekket kører ikke i `flutter analyze` på denne maskine**, selv
  om `CLAUDE.md` påstod det. Det kører i CI. Fire rigtige advarsler havde
  overlevet uset; de er rettet. Tro på CI, ikke på en lokal grøn kørsel.
- To widget-tests bestod kun i Danmark: de byggede et tidspunkt i maskinens
  tidszone og sammenlignede med appens visning i eventets. Hele suiten
  kører nu også grønt under `TZ=UTC`.

Portalens kode ligger som før i `STEP-Network/v0-media-summit`.

### 4.2 Apple-tilmeldingen ❌

Apple Developer Program som organisation: 99 USD/år, **2 dage til 2 uger**,
kræver et D-U-N-S-nummer først. Det er den eneste post med uafvendelig
ventetid, og **intet på iOS kan testes før den er på plads.** Google Play
Console (25 USD, dage til 2 uger) kan vente en smule.

### 4.3 Privatlivspolitikken dækker ikke appen ❌ — udkastet ligger klar

Siden findes og er live, og appen linker allerede til den. Men teksten handler
kun om nyhedsbrevet og hjemmesiden: den nævner ikke appen, ConferenceManager,
notifikationer, deltagerlisten, deling med stande, profilbilleder, chatten,
opbevaringstid eller hvem der er dataansvarlig for appens behandling.

To problemer i ét: oplysningspligten i artikel 13, og at begge butikker får
netop det link og tjekker, at det dækker det, I har erklæret.

**Udkastet er skrevet 18. december:** `docs/privatlivspolitik-app-udkast.md`,
dansk og engelsk, holdt op mod koden afsnit for afsnit — opbevaringstiderne er
læst i `retention.ts`, ikke anslået. Syv steder er mærket **[BEKRÆFT]**: det er
dem, kun I kan svare på — databehandleraftalerne, overførselsgrundlaget til
USA, de tre års samtykkedokumentation, og hvad der gælder en deltager, der også
er udgivet taler.

Teksten skal godkendes af den, der ejer billetbetingelserne, og sættes ind på
`www.mediasummit.io/privatlivs-og-cookiepolitik`, **før appen sendes til
Apple**. Det er ikke appen, der blokerer her; det er siden.

---

## 5. Kun dig — før en TestFlight-bygning

- [ ] **Apple Developer Program**, organisation (4.2).
- [ ] **App ID** for `dk.stepnetwork.ms27App` med **Push Notifications** slået til.
- [ ] **App Store Connect-post**: navn, sprog, kategori, SKU.
- [ ] **APNs-nøgle (.p8)** og dens nøgle-id. Apple viser filen én gang.
- [ ] **De fire CM-variabler i Vercel** (Production og Preview):
      `CM_ADMIN_API_URL`, `CM_REST_API_URL`, `CM_API_USERNAME`,
      `CM_API_PASSWORD`. Uden dem kan ingen rigtig deltager logge ind.
      Du kan nu se det udefra: `/api/v1/health` svarer med `cm.configured`.
- [ ] **To hemmeligheder genereret én gang** og aldrig skiftet:
      `APP_SESSION_PEPPER` og `APP_TICKET_QR_SECRET` (mindst 32 tegn). Skifter
      du den sidste efter lancering, holder alle billet-QR-koder op med at virke.
- [ ] **`PORTAL_EMAIL_MODE=live`.** Standarden `dev` sender hver eneste
      login-kode til én postkasse.
- [ ] **Beslut datacenter-spørgsmålet.** Database og API kører i `iad1` (USA);
      kravspecen §10 kræver EU. Juridisk beslutning, og den bliver dyrere at
      træffe, når der ligger rigtige deltagerdata. Står nu som det eneste
      uafklarede punkt i kravspecens §12 om hosting.
- [ ] **Godkend privatlivsmærkaterne** til App Store (`app/README.md`).
- [ ] **Vælg en adresse og en sekscifret kode** til Apples anmelder. Mekanikken
      er bygget: adressen i `APP_DEMO_EMAILS`, koden i `APP_DEMO_CODE`, ingen
      postkasse. `/api/v1/health` viser `demoSignIn`, så ingen glemmer at slukke
      den igen.

## 6. Kun dig — før en offentlig udgivelse

- [ ] **Google Play Console**, organisation.
- [ ] **Play-post og Play App Signing.** Opret upload-nøglen og gem den et sted,
      der overlever en død computer.
- [ ] **En supportkontakt** — mail eller side.
- [ ] **Butikstekster**: kort og lang beskrivelse og søgeord, på engelsk **og**
      dansk.
- [ ] **Aldersvurdering** på begge butikker, og Googles "Data safety" underskrevet.
- [ ] **Firebase-projekt** under STEPs Google-konto; Android-appen registreret
      som `dk.stepnetwork.ms27_app`; service-konto-nøglen hentet. Kun til
      Android-notifikationer — iOS taler direkte med Apple.
- [ ] **Beslut om der skal være fejlrapportering** (Sentry). Der er ingen i dag,
      hverken i appen eller API'et. At udgive uden er et valg, men bør være et
      bevidst et.

## 7. Mig — hvad der er lavet i dag

- De tre fejl i afsnit 2 og migrationsfælden i afsnit 3.
- **Det rigtige program ind i appen** på udviklingsdatabasen: rigtige titler
  hvor de findes, abstracts, billeder, bio — og de 10 solgte kladder udgivet, så
  Masterclass-fanen ikke er tom, når du prøver appen. Sporet `pm` hedder nu
  "Insights, Growth & Innovation" i appen, som på hjemmesiden.
- **Ende-til-ende-testen er grøn igen.** Den fejlede på to ting, der begge var
  rigtige fejl: fixtur-scriptet fortalte aldrig appen, at det havde oprettet
  noget, og en efterladt blokering fra en tidligere manuel test gjorde to
  testdeltagere usynlige for hinanden for altid.
- **Byggekontrol i begge repoer.** Der var ingen, fire uger før en fast dato, og
  portalens typetjek kan ikke fejle en bygning (den indstilling er slået fra med
  vilje). Kontrollerne kræver ingen hemmeligheder.
- **Link-revisionen fejlede kun på 404 og lod en serverfejl passere.** Nu fejler
  den på alt fra 400 og op — det var sådan Inventory-fejlen blev fundet — og den
  gennemgår nu appens 20 adminsider, som intet nogensinde havde hentet.
- **`/health` fortæller nu om ConferenceManager**, `.env.example` er komplet, og
  `cm-setup.ts` nægter at køre: dens adresse har aldrig eksisteret, og en kørsel
  ville have omstillet den rigtige ConferenceManager-konto til at sende
  tilmeldinger ind i en 404.
- **Beredskabsplanen** til eventdagen er skrevet (`beredskab-eventdagen.md`), og
  hver handling i den er efterprøvet mod koden.
- **Dokumentationen passer med koden igen.** 57 steder henviste til
  databaseændringer med numre, der i dag peger på andre filer; `CLAUDE.md`
  modsagde sig selv om hvilket sprog appen er skrevet i; kravspecen sagde React
  Native tre steder; `app/README.md` tilbød Apples anmelder en kode, der ikke
  findes i en butiksbygning. `KRAVSPEC.pdf` er slettet — den var fra 8. oktober
  og modsagde Markdown-filen.

## 8. Mig — hvad der er tilbage

- [ ] **Læg API-grenen sammen med `main` og udgiv den.** Den hårde blokering:
      `mediasummit.io/api/v1/health` svarer stadig med hjemmesidens HTML, så
      **API'et findes ikke i produktion**, og en TestFlight-bygning peger derhen.
      Grenen er konfliktfri mod `main` (efterprøvet).
- [ ] **Kør de ventende migrationer på produktionen** — med det nye værktøj, ikke
      med `drizzle-kit`. Se afsnit 3 og afsnit 9.
- [ ] **Skift `aps-environment` til `production`**, sammen med
      `APNS_ENV=production`. Allersidst før første upload: det ødelægger
      notifikationer på en telefon i kabel.
- [ ] **`FCM_MODE=live` og `APNS_MODE=live`.** Begge står på `dry` og melder
      notifikationer sendt, mens intet forlader serveren.
- [ ] **Opret `android/key.properties`.** Indtil den findes, signerer
      udgivelsesbygningen med fejlnøglen og skriver kun en advarsel.
- [ ] **Hæv versionsnummeret** før hver upload (`1.0.0+1` i dag).
- [ ] **Firebase-værdierne ind i `app/env/prod.json`**, når projektet findes.
- [ ] **Tjek signeringen på det første arkiv** — projektet arver
      `iPhone Developer`; et distributionsarkiv vil have `Apple Distribution`.
- [ ] **Skærmbilleder** til begge butikker, og Googles 1024×500 forsidegrafik og
      512×512 ikon, som intet værktøj laver.
- [ ] **Svar for Firebase** i Apples spørgsmål om tredjeparts-SDK'er, eller fjern
      Firebase fra iOS-bygningen.

## 9. Indhold — fra dem der planlægger eventet

Intet herunder kræver en ny app-version.

- [ ] **Jakob Ellemann-Jensen mangler en bio.** De ti andre har. (Billeder: 11 af 11.)
- [ ] **Oplægstitler.** To af ni findes. De kommer ind i appen, når de står på
      hjemmesiden — ikke ved at skrive dem i portalen, se nedenfor.
- [ ] **Lokaleplanen** tegnet op efter den endelige plan fra CEC og The Hangar.
- [ ] **Mødelokaler** under Meetings. Listen er tom, og **indtil der står ét
      lokale, kan ingen bede om et møde.**
- [ ] **Sponsorlogoer** i lys og mørk udgave, plus standnumre.
- [ ] **Det rigtige helpdesk-nummer.** `+45 12 34 56 78` i dag, og det er et
      trykbart telefonlink.
- [ ] **Praktisk info**: døre, garderobe, wifi, mad, kontakter.
- [ ] **Dansk oversættelse af de seedede lister.** Appens egne tekster og
      programmet er oversat; listerne er ikke. Det eneste punkt uden en ejer.
- [ ] **Dansk navn til sporet `pm`,** hvis "Insights, Growth & Innovation" ikke
      skal stå på engelsk i den danske udgave. De tre andre spor er oversat.

**Ét forbehold om oplægstitler:** de 17 hovedscene- og pauserækker styres af en
fil i koden, og en titel skrevet i portalen overlever ikke næste kørsel af
importen. Den rigtige titel hører hjemme på hjemmesiden. De solgte masterclasses
og breakouts er omvendt helt jeres — dem rører importen ikke.

## 10. Det vi ikke ved

**Hvad produktionsdatabasen allerede har kørt.** Det eneste rigtige svar står i
tabellen `drizzle.__drizzle_migrations` på produktionen. Det nye værktøj kan
læse det uden at skrive noget, men `DATABASE_URL` peger på produktion, så det
gør vi sammen. Efter afsnit 3 er det ikke længere en formalitet: det er den
tabel, der afgør om sætningen i produktion lykkes eller ødelægger databasen.

**Om der kører en preview-version af API-grenen i Vercel**, og om `DATABASE_URL`
på Preview-miljøet peger på produktionsdatabasen. Det kan du se under
Deployments og Settings → Environment Variables.

## 11. Rækkefølge

**Resten af denne uge**
1. Appen får en sikkerhedskopi (4.1).
2. Apple-tilmeldingen sat i gang (4.2) — ventetiden løber imens.
3. Jeg skriver udkastet til privatlivspolitikkens app-afsnit (4.3).
4. Vi læser `drizzle.__drizzle_migrations` på produktionen sammen (10).

**Ugen efter**
5. API-grenen lægges sammen med `main`, migrationerne køres med det nye værktøj,
   API'et udgives — og `mediasummit.io/api/v1/health` svarer med JSON. Alt iOS
   afhænger af det.
6. Variablerne ind i Vercel (afsnit 5), inklusive de tre, der fejler stille.
7. Indholdet lægges ind (afsnit 9).

**Første uge af januar**
8. Første signerede bygning, `aps-environment` skiftet, TestFlight internt.
9. Skærmbilleder af det rigtige program, butikstekster, aldersvurdering.
10. Notifikationer afprøvet på en rigtig telefon, begge platforme.

**Midt i januar**
11. Indsendelse, med plads til én afvisning før eventet.

---

Det tekniske overblik — API, database, adminsider og vedligeholdelsesscripts —
står i portalens `docs/attendee-app.md`.
