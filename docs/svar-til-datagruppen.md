# Udkast: svar til data-gruppen (Tina) — klar til at sætte ind i mailen

**Vedhæft disse 4 skærmbilleder** (ligger i `app/build/e2e-shots/`):

| Fil | Viser |
|---|---|
| `e2e-lead-request.png` | Spørgsmålet på hendes telefon efter en scanning ("Share your details?" med præcis hvad standen får) |
| `e2e-shared-with.png` | Listen over stande hun har sagt ja til (Settings → Shared with) |
| `e2e-withdraw-dialog.png` | "Take it back"-dialogen — tilbagetrækningen |
| `app-settings-notifications.png` (ligger i `app/build/store-shots/`) | Partnerbesked-kontakten: fra som standard, kræver aktivt ja |

---

Hej Tina

Tak for svaret! Her er eksemplet på lead-delingen, du bad om, og en opfølgning på de andre punkter.

**Eksempel på lead-deling (vedhæftet):** Når en stand scanner et badge, får standen kun billetnummeret. Deltageren får samtidig spørgsmålet på sin egen telefon (billede 1): den viser præcis, hvad standen får (navn, titel, firma, mail), og at et ja betyder, at standen må kontakte hende pr. mail om deres tilstedeværelse på Media Summit — intet andet uden et separat ja til dem. Siger hun nej, får standen ingenting. Teksten, versionen, tidspunktet og IP gemmes som dokumentation.

**Tilbagetrækning:** Hun kan altid trække et ja tilbage i appen (billede 2 og 3). Rækken forsvinder med det samme fra standens liste og CSV, og vi har en opfølgningsliste i vores admin, hvor vi markerer, at standen har fået besked om at slette en eventuelt allerede eksporteret kopi.

**Automatisk sletning:** Dokumentationen for samtykker og tilbagetrækninger slettes automatisk 2 år efter eventet. Selve lead-oplysningerne og billetkopien slettes allerede 90 dage efter eventet, chatbeskeder efter 30 dage. Der udsendes ingen nyhedsbreve fra appen, så "ikke flere nyhedsbreve efter tilbagetrækning" er dækket af, at delingen og partnerbeskederne stopper øjeblikkeligt.

**Sponsorer / elektronisk kontakt:** Vi har indbygget det specifikke samtykke, du nævner, to steder: (1) standens mail-kontakt dækkes af hendes eget ja på lead-skærmen, hvis tekst udtrykkeligt nævner kontakt pr. mail, og (2) partnerbeskeder i appen kræver sit eget aktive tilvalg (kontakten står på "fra" som standard, billede 4) og kan slås fra igen når som helst. Begge dele dokumenteres med den viste tekst, version, tidspunkt og IP.

**Apple/Google:** Der er ingen tracking, ingen annoncer og ingen analyse-SDK'er i appen, så vi går videre uden Didomi. Det eneste, Apple og Google modtager, er selve push-beskederne (titel og tekst passerer deres push-tjenester som databehandlere) og enhedens push-token. Tokens slettes, når kontoen slettes, og efter 90 dages inaktivitet.

Sig til, hvis I vil se mere — vi kan også give jer et testlogin.

Mvh
Maria
