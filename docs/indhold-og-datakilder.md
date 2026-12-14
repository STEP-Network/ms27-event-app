# Hvor kommer indholdet i appen fra?

Til jer der planlægger Media Summit '27. Kort fortalt: næsten alt i appen redigerer I selv i
partnerportalen, og ændringen er ude hos deltagerne inden for et minut. Der skal ikke laves en ny
version af appen, og I skal ikke vente på en udvikler.

Portalen ligger på mediasummit.io/partner-portal/admin. Alt nedenstående står under **App**, hvor
fanerne hedder Overview, Programme, From the shop, Masterclasses, Attendees, Tickets & CM, Content,
Check-in, Pushes, Live, Feedback, Leads, Partners, Meetings og Venue. Fanerne er på engelsk.

## 1. Det kommer fra ConferenceManager

Billetsystemet er kilden til hvem der er med. Det hentes automatisk ind i appen hver tiende minut,
og der bliver kun læst, aldrig skrevet tilbage.

| Felt | Bruges til |
|---|---|
| Navn, mail, firma, stilling | Deltagerens profil bliver udfyldt ved første login |
| Billetkategori og status | Kun aktive billetter kan logge ind |
| Samtykke til deling | Afgør om en udstiller må scanne personen som lead |
| Samtykke til foto og markedsføring | Gemmes, så I kan dokumentere det |
| Allergier | Vises kun i portalen, aldrig i appen |
| Deres egen check-in | Vises ved siden af appens check-in, så begge tal kan ses |

Billetsalget bliver i ConferenceManager. Check-in i appen er appens eget tal og sendes ikke tilbage
til ConferenceManager. Hvis CEC også scanner i deres system, viser portalen begge tal hver for sig.

## 2. Det taster I i portalen

| Det vil I ændre | Fanen under App |
|---|---|
| Program: tider, titler, beskrivelser, rum, slides, optagelser | **Programme** |
| Talere med billede og bio | **Programme**, knappen Speakers |
| Pladser, venteliste, manuel tilmelding | **Masterclasses** |
| Scenenavne og spor | **Programme**, afsnittet Stages nederst |
| Sponsorer: logo, tekst, standnummer, push-kvote | **Partners** |
| Partnerbjælken øverst i appen | **Partners**, Slots |
| Lokaleplan med etager og områder | **Venue** |
| Praktisk info: døre, garderobe, wifi, mad, kontakt | **Content**, Practical info |
| Faste tekster i appen, for eksempel tomme skærme og onboarding | **Content**, App texts |
| Teksten om databrug på første skærm, og linket til privatlivspolitikken | **Content**, App texts og Event config |
| Lister: interesser, brancher, bedømmelsesord, hurtige svar | **Content**, Lists |
| Eventdato, dørene åbner, mødetider | **Content**, Event config |
| Hvilke funktioner er tændt | **Content**, Feature flags |
| Mødelokaler og antal borde | **Meetings** |
| Notifikationer, stilletimer, loft for sponsorbeskeder | **Pushes** |
| Deltagere, roller, sletning | **Attendees** |
| Q&A og afstemninger under sessionerne | **Live** |
| Bedømmelser, NPS og talerrapporter | **Feedback** |

En ændring virker sådan: I gemmer i portalen, appen spørger serveren hvert minut om der er noget
nyt, og henter kun det der er ændret. Regn med mellem tyve og firs sekunder, og med det samme hvis
deltageren lige har åbnet appen igen.

## 3. Det sker automatisk ud fra sponsorsalget

Når en sponsor køber en masterclass eller en breakout, oprettes sessionen i appen af sig selv med
rum, tid, pladser og firma udfyldt. Den er **skjult** indtil en af jer udgiver den, så ingen ser en
halvfærdig session. Godkender I sponsorens taler-indsendelse, bliver titel, beskrivelse og taler
også skrevet ind.

Det betyder tre ting i praksis:

- **Nogen skal udgive.** En solgt masterclass bliver ikke synlig af sig selv. Den ligger som kladde
  under **From the shop**, hvor I kan se alle solgte felter og hvilken session de er blevet.
- **Retter I noget i hånden, bliver det respekteret.** Skriver I en bedre titel, overskriver salget
  den aldrig igen. Feltet er markeret som jeres, og I kan nulstille det tilbage til salgets værdi.
- **Annulleres et salg, bliver sessionen aflyst**, ikke slettet, så I kan se hvad der skete.

Pladser findes kun på masterclasses. Antallet kommer fra rummets størrelse, altså Charlie og Merlin
49, Viper og Iceman 16, Maverick 10. Breakouts har ingen pladsbegrænsning, så dem sætter deltagerne
blot i deres eget program. Vil I alligevel have et loft på en breakout, skriver I bare et tal i
feltet Capacity, så begynder appen at vise pladser og venteliste.

Breakout-blokkene er 13:15–13:35, 13:40–14:00, 14:05–14:25 og 14:30–14:50. Flytter I en breakout til
en anden scene eller et andet tidspunkt i portalen, følger appen med inden for et minut.

**Én ting når endnu ikke frem:** en breakout eller masterclass kan nu have op til fire talere, men
appen viser kun den første. De ekstra talere gemmes et sted appen ikke læser endnu. Det er på
listen, og indtil da kan I skrive de øvrige navne i beskrivelsen, som vises fuldt ud.

## 4. Det kræver en ny version af appen

Listen er kort, og den handler om struktur, ikke om indhold:

- Hvor mange sponsorniveauer der findes. Overskrifterne kan I rette, men ikke antallet af grupper.
- Hvilke typer notifikationer der findes, altså møder, chat, påmindelser, beskeder fra jer,
  sponsorbeskeder, bedømmelser og programændringer.
- Designet selv: farver, skrift, ikoner og hvordan skærmene er bygget op.
- De indbyggede tekster, som kun bruges hvis I ikke har skrevet noget i portalen.

## 5. En fælde det er værd at kende

Scener, spor og lister fik startværdier da appens database blev sat op. De værdier ligger også i
koden, men de bruges **kun** første gang en tom database bliver fyldt op. Bagefter er det databasen
der bestemmer, og den retter I i portalen.

Derfor: da breakout-scenen i november blev omdøbt til "Insights, Growth & Innovation" i koden, slog
det igennem på hjemmesiden, men ikke i appen, for appen viser det navn der står i portalen. Den
slags omdøbning skal ske under **Programme**, i afsnittet Stages. Så er den ude i appen efter et
minut, og ingen skal ind i koden.

## 6. Hvad deltageren selv tager stilling til

Ved første åbning: om hun vil vises på deltagerlisten. Den står som **fra**, så
listen og møderne er tomme indtil folk selv slår det til. Derfor står der også
på samme skærm hvad appen bruger data til, med link til privatlivspolitikken,
og en forklaring på hvad notifikationer bruges til, inden telefonen spørger om
lov. Alle tre beslutninger er samlet på én skærm med vilje.

Senere, under Indstillinger: om titel, firma og billede skal vises, hvilke
notifikationer hun vil have, sprog og tema, og sletning af kontoen. Hun kan
også se hvilke stande der har scannet hende.

Deling med sponsorer bliver ikke besluttet i appen. Det sker ved billetkøbet i
ConferenceManager, og appen viser kun hvad der blev svaret.

**Vigtigt lige nu:** CEC fjernede spørgsmålene om foto og deling fra tilmeldingsformularen den 30.
november. Alle der har tilmeldt sig siden, har altså hverken sagt ja eller nej, og systemet
behandler i dag et manglende svar som et nej. I praksis betyder det, at en udstiller der scanner
dem ved standen, kun får et billetnummer og ingen kontaktoplysninger. Det skal afklares med CEC og
juristen, inden vi er på den anden side af dørene, og det er en beslutning, ikke en fejl i koden.

## 7. Det mangler stadig rigtigt indhold

Disse står med pladsholdere og skal udfyldes inden vi går i luften:

- Telefonnummeret til helpdesken i praktisk info.
- Dansk oversættelse af programtekster og lister. De står på engelsk i begge sprog lige nu.
- Lokaleplanen tegnet op efter den endelige plan fra CEC og The Hangar.
- Sponsorlogoer i både en lys og en mørk udgave, plus standnumre.
- Demo-programmet fra udviklingen skal slettes med knappen nederst under **From the shop**, før
  rigtige sessioner lægges ind.

Det tekniske overblik, altså API, database og hvilke filer der gør hvad, står i portalens
`docs/attendee-app.md`. Hvad der skal til for at komme i App Store og Google Play, står i
`docs/go-live.md` ved siden af denne fil.
