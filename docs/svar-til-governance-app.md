# Svar til governance — deltager-appen (Media Summit '27)

22. december 2026. Punkt-for-punkt-svar på jeres fem punkter, efterprøvet i koden samme
dag; de tre huller, gennemgangen fandt, er lukket (markeret ✦). Skærmbilleder af
lead-flowet er vedlagt separat.

## 1. Tracking / Didomi

**Ingen CMP er nødvendig.** Appen har ingen tredjeparts tracking-, analyse- eller
reklame-SDK'er; der sættes ingen cookies. Al statistik er førsteparts og lander i vores
egen database: partnerbanner-visninger tælles aggregeret uden identitet; åbning/tryk på
notifikationer logges på kontoen (og slettes 90 dage efter eventet).

**Hvad Apple og Google modtager:** kun push-leveringen. Begge får enhedens push-token og
selve beskedteksten i klartekst (titel/brødtekst + et link ind i appen) som
databehandlere — Apple APNs på iOS, Google Firebase/FCM på Android. Badge-scanning sker
på enheden (Google ML Kit) uden dataafgivelse. Apples privacy-manifest og butiksetiketter
er bragt i overensstemmelse (notifikations-interaktion deklareres som knyttet til bruger;
ingen tracking).

## 2. Markedsføringssamtykke (partnerbeskeder)

Et ægte tilvalg, adskilt fra de praktiske beskeder:

- **Spørges** på onboarding-trin 3 med en kontakt, der starter slået FRA.
- **Gemmes** som hvem (konto-id), hvad (ja/nej), hvornår (både enhedens og serverens
  tidsstempel), hvilken tekst (versions-id ✦ og selve ordlyden, snapshottet i
  revisionsrækken) og fra hvilken IP — skrevet i samme databasetransaktion som selve
  flaget.
- **Trækkes tilbage** under Mere → Indstillinger → Notifikationer; tilbagetrækningen
  stemples og auditeres på samme måde, og ingen sponsoreret besked sendes derefter
  (filteret ligger i selve udsendelsen, pr. modtager).
- Portrætfoto/interview er ikke en app-funktion og indhentes separat på dagen, som
  betingelserne siger. Nyhedsbreve håndteres på sitet, ikke i appen.

## 3. Lead-deling (eksempel)

Flowet, som skærmbillederne viser: standen scanner badgen → der deles INTET; deltageren
får anmodningen på sin egen telefon (Mere → Requests) → arket navngiver standen og
lister præcis, hvad et ja udleverer (navn, titel, firma, e-mail), og siger nu også ✦, at
standen må kontakte hende pr. mail om sin deltagelse på eventet — det specifikke
samtykke til elektronisk kontakt. Et nej er endeligt for den stand.

## 4. Opbevaring, tilbagetrækning og 2 år

- Samtykkerne gemmes i vores egen database med hvem/hvad/med hvem/hvornår/hvilken tekst
  (se punkt 2), og **slettes automatisk 2 år efter eventet** af det natlige
  oprydningsjob. ✦ Gennemgangen fandt, at kun én af samtykke-rækketyperne var omfattet
  af 2-års-reglen, mens resten fulgte driftsloggens 1 år — det er rettet, med en
  integrationstest der ser forskellen.
- **Tilbagetrækning i løsningen:** partnerbeskeder (kontakten i Indstillinger) og ✦ nu
  også lead-delingen: "Træk tilbage" under Indstillinger → Delt med fjerner standens
  adgang til oplysningerne i portal og CSV med det samme; en kopi, standen allerede har
  eksporteret, er dens egen at slette — arrangørernes eget udtræk markerer rækken
  "withdrawn", så I kan følge op.
- Ingen yderligere udsendelser efter tilbagetrækning: filtrene ligger pr. modtager i
  selve udsendelsesøjeblikket.

## 5. Sponsorernes elektroniske kontakt

Sponsorer kan ikke kontakte deltagere i appen (møder/chat er deltager-til-deltager, og
standpersonale afvises nu også teknisk ✦). De to lovlige kanaler er begge
samtykkebårne: sponsorerede push-beskeder (punkt 2 — godkendes desuden af arrangørerne
før hver udsendelse, max 3 pr. deltager pr. dag) og e-mail til deltagere, der har sagt ja
ved standen (punkt 3 — formålsbegrænset til deres deltagelse på eventet, og
sponsor-portalen siger det nu eksplicit sammen med sletteinstruksen ved
tilbagetrækning).

---

*Dokumentation: retention-reglerne står i `lib/app/domain/retention.ts` (API-repoet) og
spejles i privatlivspolitik-udkastets "Hvor længe"; samtlige påstande ovenfor er dækket af
automatiske tests (enheds-, integrations- og ende-til-ende-kørsler).*
