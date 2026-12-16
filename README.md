# Media Summit '27 — Event App: developer handover

Event: Media Summit '27, Thursday 28 January 2027, The Hangar, Copenhagen.
Owner: Ulrik Kristensen, STEP Network.

## What's in this package

| File | What it is |
| --- | --- |
| `KRAVSPEC.md` | The requirements specification (source of truth). Markdown with Mermaid diagrams — renders on GitHub, GitLab and in VS Code. |
| `KRAVSPEC.pdf` | Same spec as a print-ready PDF with the diagrams rendered. |
| `prototype/ms27-app-prototype.html` | **Clickable prototype of the attendee app (v1.1).** Open in a mobile browser. The reference for all flows; the More tab has an event clock to jump through the day. |
| `design/ms27-event-app-design-overview.html` | Original design overview (v0.1). Open in a browser. Shows the organiser admin and sponsor portal web screens plus the style guide. Where it differs from the prototype, the prototype wins. |

## How the two fit together

The spec (v1.1) defines behaviour, data and acceptance criteria. The prototype shows how the attendee app should behave; the design overview covers the web surfaces. "Design NN" references in the spec point to frames in the design overview.

Content in the design (attendee names, session titles, times, counts) is placeholder. Stage names, masterclass rooms (Charlie, Merlin, Viper, Iceman, Maverick) and speakers follow the event facts. The venue map is illustrative until the final floor plan arrives.

## Brand basics used in the design

- Font: Raleway (Google Fonts).
- Summit Blue `#1E5AC8` (Main Stage), Summit Cyan `#009FE3` (breakouts), Summit Pink `#F8C9DF` (masterclasses), Award Green `#A7E0D0` (meetings), Summit Purple `#A069B4`.
- App background `#120F2B`, card surface `#1C1840` — **the superseded v0.1 palette.** The app ships the prototype's: light `#F2F6FD` / `#FFFFFF`, dark `#0D1530` / `#16214A` (`app/lib/app/theme/ms_colors.dart`). Hero gradient: `#1E5AC8 → #5B4DB8 → #A069B4`.

## Start here

For where the project actually stands, read `docs/klar-til-launch.md` (what is left before the stores) and `docs/indhold-og-datakilder.md` (who edits what, and where). `KRAVSPEC.md` §12 is the list of what is still genuinely undecided — the ConferenceManager integration and the auth model named here were settled long ago.
