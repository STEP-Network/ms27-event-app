# Hvor kommer indholdet i appen fra?

Til jer der planlægger Media Summit '27. Kort fortalt: næsten alt i appen redigerer I selv i
partnerportalen, og ændringen er ude hos deltagerne inden for et minut. Der skal ikke laves en ny
version af appen, og I skal ikke vente på en udvikler.

Portalen ligger på mediasummit.io/partner-portal/admin. Alt nedenstående står under **App**, hvor
fanerne hedder Overview, Programme, From the shop, Masterclasses, Attendees, Tickets & CM, Content,
Check-in, Pushes, Live, Feedback, Leads, Partners, Meetings, Venue og Moderation — seksten i alt.
Fanerne er på engelsk.

## 1. Det kommer fra ConferenceManager

Billetsystemet er kilden til hvem der er med. Det hentes automatisk ind i appen hver tiende minut,
og der bliver kun læst, aldrig skrevet tilbage.

| Felt | Bruges til |
|---|---|
| Navn, mail, firma, stilling | Deltagerens profil bliver udfyldt ved første login |
| Billetkategori og status | Kun aktive billetter kan logge ind |
| Samtykke til deling | Afgør om en udstiller må scanne personen som lead — men kun hvis feltet har et svar; se afsnit 6 |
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
| Ordlyden på samtykkeskærmen (`consent.*`) | **Content**, App texts — ret gerne en stavefejl, men ændrer I hvad der siges ja til, skal samtykkeversionen også rettes; se afsnit 6 |
| Lister: interesser, brancher, bedømmelsesord, hurtige svar | **Content**, Lists |
| Eventdato, dørene åbner, mødetider | **Content**, Event config |
| Hvilke funktioner er tændt | **Content**, Feature flags |
| Mødelokaler og antal borde | **Meetings** |
| Notifikationer, stilletimer, loft for sponsorbeskeder | **Pushes** |
| Deltagere, roller, sletning | **Attendees** |
| Q&A og afstemninger under sessionerne | **Live** |
| Bedømmelser, NPS og talerrapporter | **Feedback** |
| Anmeldelser fra deltagere | **Moderation** |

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

**Om flere talere på én session:** appen læser dem alle og skriver deres navne sammen på linjen
under titlen. Det er kun selve sessionssiden, der stadig viser ét billede og én bio — den førstes.
Og har nogen skrevet talerlinjen i hånden i portalen, er det den, der vises, uanset hvem der ellers
er knyttet til sessionen.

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

*Skrevet om 16. december 2026, efter at den juridiske afklaring kom.*

Første gang appen åbnes, er der tre trin: find din billet, **hvad du deler**, og
gør den til din. Midtertrinnet er en **oplysningsskærm** — ikke en
samtykkeskærm. Den stiller ingen spørgsmål og har én knap.

**Hvorfor der ikke bliver spurgt.** Alle der køber en billet, skal acceptere
betingelserne for overhovedet at kunne købe, og de betingelser dækker **navn,
firma og stilling**. Så deltagerlisten er ikke deltagerens valg — det ville
være et skinvalg at præsentere den som ét. Det, der kræver hendes eget ja, er
**kontaktoplysningerne**, og det ja hører til det øjeblik, nogen beder om dem.

Skærmen siger derfor fire ting, og de kan rettes i portalen under
**Content → App texts** (nøglerne `consent.*`):

- Billetbetingelserne dækker, hvad de andre deltagere kan se.
- Alle deltagere står på deltagerlisten med navn, titel og firma.
- Mailadressen gør ikke. En stand, der scanner badget, **spørger først**, og
  intet sendes, før hun siger ja til netop den stand.
- Hun kan altid se, hvem der har hendes oplysninger, og hvornår hun sagde ja.

**Ændrer I meningen i de tekster — ikke bare formuleringen — skal
samtykkeversionen også rettes.** Ellers peger den gemte kvittering på en
ordlyd, ingen har set. Det er den eneste faldgrube på den skærm.

Når hun trykker **Forstået**, gemmes tidspunktet og hvilken ordlyd hun så. Det
er den dokumentation, databeskyttelsesforordningens artikel 13 beder om, og den
kan trækkes frem i portalen under Attendees. Den skrives én gang og flytter sig
aldrig — svaret kan ligge timer i appens kø, hvis hun står et sted uden signal.

### Hvad der sker, når en stand scanner hende

Scanningen **deler ingenting**. Den opretter en forespørgsel, og standen har
hendes billetnummer og intet andet.

1. Hendes telefon spørger: *"X vil gerne have dine oplysninger."* Beskeden
   ligger i indbakken, og der står en bjælke øverst i appen, indtil hun svarer
   — for en notifikation kan være slået fra eller forsvinde i en travl hal.
2. Hun åbner **Mere → Forespørgsler**, ser præcis hvilke felter standen ville
   få, og trykker **Ja, del dem** eller **Nej tak**. De to knapper er lige
   store.
3. Først dér kopieres navn, titel, firma og mail over til standen.

**Et svar er endeligt for den stand.** Et nej bliver ikke spurgt om igen, og et
ja kan ikke fortrydes — standen har lovligt fået oplysningerne. Det står på
skærmen, før hun trykker.

Én undtagelse: har hun ikke installeret appen, da hun blev scannet, er der
ingen at spørge. Scanner standen hende igen, efter hun har hentet appen, bliver
hun spurgt da.

**Det andet sted en mailadresse bliver delt** er, når hun takker ja til et
møde. Så får de to hinandens.

### I portalen

Under **Leads** står der tre tilstande, ikke to: *delt*, *venter* og *sagde
nej*. Forskellen betyder noget på dagen — "venter" er den eneste, nogen kan
gøre noget ved, nemlig bede hende kigge på telefonen.

På en deltagers egen side står listen over de stande, der har scannet hende, og
hvad hun svarede hver enkelt. Der er ikke længere ét felt der hedder "share
consent": det kunne ikke beskrive en beslutning, hun tager én stand ad gangen.

**"In the list"** på deltagerlisten er ikke hendes valg. Står der nej, er
kontoen slettet eller taget ud i hånden af en arrangør.

Under **Indstillinger → Privatliv** i appen: om titel, firma og billede skal
vises, hvilke notifikationer hun vil have, sprog og tema, hvem hun har
blokeret, sletning af kontoen, og listen over hvem der har hendes oplysninger.

To ting mangler stadig en underskrift fra den, der ejer billetbetingelserne, og
de står i KRAVSPEC §12: den præcise ordlyd på oplysningsskærmen, og om en stand
må spørge igen senere på dagen, hvis hun først sagde nej.

## 6b. Anmeld og blokér

Appen har chat mellem to deltagere, spørgsmål alle i salen kan se, og fri tekst
i mødeanmodninger. Derfor kan man nu anmelde og blokere en anden deltager — fra
hendes profil, fra chatten, og ved at holde fingeren på en besked for at anmelde
netop den besked. Apples retningslinje 1.2 kræver begge dele; med tusind
mennesker i én hal er det under alle omstændigheder det rigtige at have.

- **At blokere** er gensidigt i virkning: bagefter kan ingen af de to se, møde,
  skrive til eller scanne den anden, og aftalte møder bliver aflyst. Den anden
  får en helt almindelig aflysning at se og får aldrig at vide, at en blokering
  er årsagen.
- **At anmelde** går til arrangørerne og ingen andre steder. Den anmeldte får
  det aldrig at vide — ingen besked, ingen notifikation, intet i appen.
- I portalen ligger køen under **App → Moderation**: ældste ubehandlede først,
  med hvem, hvorfor, deltagerens egne ord og den anmeldte besked eller det
  anmeldte spørgsmål. Man kan markere som behandlet eller afvist, og skjule et
  anmeldt spørgsmål. Ved siden af står to tal: hvor mange anmeldelser der er om
  personen, og hvor mange der har blokeret hende — det sidste er det samme
  signal uden en klage bundet til sig.

## 7. Det mangler stadig rigtigt indhold

Disse står med pladsholdere og skal udfyldes inden vi går i luften:

- Telefonnummeret til helpdesken i praktisk info. Det står som `+45 12 34 56 78` og er et trykbart
  telefonlink, så en deltager kan komme til at ringe til et opdigtet nummer.
- Dansk oversættelse af listerne og indholdsdokumenterne. Appens egne tekster og det rigtige
  program **er** oversat; det er de seedede lister, der står på engelsk i begge sprog.
- Lokaleplanen tegnet op efter den endelige plan fra CEC og The Hangar.
- Mødelokaler under **Meetings**. Listen er tom, og indtil der står ét lokale, kan ingen bede om
  et møde.
- Sponsorlogoer i både en lys og en mørk udgave, plus standnumre.
- Oplægstitler. De findes ikke på Monday-tavlen, så appen viser talerens navn som titel, præcis
  som hjemmesiden gør. Kommer der rigtige titler, skrives de ind under **Programme**.
- **De solgte masterclasses og breakouts skal udgives.** De oprettes som kladder, og en kladde er
  usynlig — lige nu er der ingen udgivet masterclass, så fanen er tom for en deltager.

Demo-programmet fra udviklingen er fjernet (15. december 2026), så knappen nederst under
**From the shop** har ikke mere at gøre.

Det tekniske overblik, altså API, database og hvilke filer der gør hvad, står i portalens
`docs/attendee-app.md`. Hvad der skal til for at komme i App Store og Google Play, står i
`docs/klar-til-launch.md` ved siden af denne fil. Hvad I trykker på, på selve dagen, står i
`docs/beredskab-eventdagen.md`.
