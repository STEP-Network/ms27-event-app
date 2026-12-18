# Svar til governance-gennemgangen (18. december 2026)

Punkt for punkt, med hvad der allerede er bygget, hvad der er ændret på baggrund af svaret,
og hvad der ligger hos os. Hver påstand her er efterprøvet i koden, ikke i hensigten.

## 1. Tracking / Didomi

**Appen behøver ikke Didomi.** Den er en native app uden cookies, og den indeholder **ingen
tredjeparts reklame- eller sporings-SDK'er** — eneste eksterne komponent er Firebase
Messaging, som alene er push-levering (efterprøvet i `pubspec.yaml`). Vores egen statistik:
visninger/tryk på partnerbanneret og brug af delingsopslag tælles **uden** identitet; åbning
og tryk på notifikationer logges på kontoen og slettes efter 90 dage.

**Hvad Apple og Google modtager:**

| Leverandør | Modtager | Hvorfor |
|---|---|---|
| Apple (APNs) | enhedens push-token samt notifikationens indhold under levering | push til iPhones |
| Google (Firebase Cloud Messaging) | registrerings-token, installations-id samt notifikationens indhold under levering | push til Android |

Begge optræder som databehandlere for selve leveringen; vi sender ingen deltageridentitet med
ud over selve tokenet. Dertil indsamler App Store og Google Play deres egen platformsstatistik
ved installation — det ligger hos platformene og er beskrevet i butikkernes egne vilkår.

*(Hjemmesidens cookies er en separat vurdering og er ikke omfattet af dette svar.)*

## 2. Markedsføringssamtykke og portrætfoto

E-mail-markedsføringssamtykket indhentes ved billetkøbet som beskrevet i samtykketeksten —
appen sender ingen nyhedsbreve og rører ikke dét samtykke. Portrætfoto: enig, separat
samtykke indhentet på dagen, hvis det bliver aktuelt; appens egen orienteringsskærm nævner
netop, at man bliver spurgt først ved tætte optagelser.

Appens orienteringstekst er skrevet ud fra den samtykketekst, deltagerne accepterer ved
billetkøbet (`Media Summit 2027_Samtykketekst.pdf`) — det er den accepterede tekst, der er
den gældende for appen. Skulle teksten på et tidspunkt blive opdateret, opdateres appens
orientering med, og versionsnummeret hæves, hvorefter alle brugere automatisk får den nye at
se — mekanikken findes og er testet.

## 3. Lead-deling — eksempel vedlagt

Tre skærmbilleder ligger i `docs/eksempler/` (taget fra den automatiske testkørsel):

1. **`e2e-lead-bar.png`** — bjælken på deltagerens egen telefon: "En stand har spurgt".
2. **`e2e-lead-request.png`** — selve spørgsmålet: standen er navngivet, og **præcis** de
   fire felter, den ville få (navn, titel, firma, e-mail), er listet. Ja og nej er
   ligeværdige knapper.
3. **`e2e-settings.png`** — "Delt med" under Indstillinger: hvem der har hendes
   oplysninger, og hvornår hun sagde ja.

Indtil hun svarer, ser standen kun "afventer" — hverken navn eller e-mail. Et nej er
endeligt for den stand. Et ja frigiver et øjebliksbillede af netop de fire felter og logges
med tidspunkt; standen behandler dem derefter under egen politik.

## 4. Opbevaring af accepter — 2 år, automatisk

Vi gemmer hvem, hvad, hvornår og hvilken tekst deltageren så — og på baggrund af jeres svar
er opbevaringen nu sat til **2 år med automatisk sletning** (natligt oprydningsjob; ændringen
er implementeret og dækket af en test, der fejler, hvis fejningen ikke sker ved to år).

Tilbagetrækning i løsningen: samtykket til partnerbeskeder slås fra i appen under
Indstillinger, og tilbagekaldelsen logges på samme måde som ja'et. Nyhedsbrevene udsendes
ikke fra appen — at en tilbagetrækning også standser nyhedsbreve, skal sikres i
udsendelsesleddet på sitet/CRM, ikke i appen. Det punkt ligger uden for appen og bør
bekræftes dér.

## 5. Sponsorers elektroniske kontakt — specifikt samtykke findes

Netop dette er bygget og i drift siden 17.–18. december:

- En sponsorbesked i appen kan **kun** nå en deltager, der aktivt har sagt ja — spørgsmålet
  stilles uafkrydset ved profiloprettelsen, og standard er **nej** for alle.
- Ja'et gemmes med tidspunkt og den ordlyd, der blev vist; tilbagekaldelse gemmes på samme
  måde. Begge dele skrives i samme transaktion som selve valget.
- Afsenderen (sponsoren) er navngivet i beskeden.
- Håndhævelsen ligger i udsendelseskæden på serveren og er dækket af automatiske tests —
  en deltager uden ja springes over, uanset hvad en sponsor vælger som målgruppe.

Sponsorer har i øvrigt aldrig direkte adgang til at kontakte deltagere: de skriver et udkast,
arrangøren godkender, og systemet leverer kun til dem, der har sagt ja.
