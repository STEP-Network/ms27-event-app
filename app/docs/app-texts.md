# `app_texts`: copy you can change during the event

`content/app_texts` is an editable content document in the partner-portal admin.
Publishing a new version bumps the content manifest, every running app picks it
up on its next sync tick, and the new wording appears without a store release.

The five `consent.*` keys are a special case: they are the wording of a legal
consent, so changing what they *mean* is not a copy edit. Fix a typo or a
clumsy sentence freely; if the change alters what the attendee is agreeing to,
the consent version has to be bumped as well (`kConsentVersion` in the app and
`CONSENT_VERSIONS` in the portal), or the stored record will name a wording
nobody saw.

It covers the strings most likely to need a last-minute change: the first screens
a new attendee sees, the empty states people hit before the data arrives, the
instruction on the ticket pass, the two "not published yet" notes, and the two
programme notes that name real places ("1st floor", "a room like Charlie") and
would otherwise need a release when the venue changes — and the wording of the
**consent screen**, which is the most consequential thing in the document,
because it is what the attendee is agreeing to.

## How a value is read

- Each key below is a path: `onboarding.findTicket` means `{"onboarding": {"findTicket": …}}`.
- A value is either a plain string or a per-language object: `{"en": "…", "da": "…"}`.
  The app reads the attendee's UI language, then English.
- **Anything the app cannot read is ignored silently** — an unknown key, a
  missing language, a wrong shape (a number, a list, an empty string) or an
  unpublished document. The app then shows its own translated string, which is
  what ships in the binary. So a half-finished document never blanks a screen,
  and you only need to write the keys you actually want to change.
- Keys the app does not know are kept in the document and ignored. Removing a key
  restores the built-in wording.

## The keys

| Key | Where it shows | Built-in English |
| --- | --- | --- |
| `onboarding.findTicket` | Heading on the first screen and on the email step | Find your ticket |
| `onboarding.scanHint` | Line under that heading | Point the camera at the QR code on your ticket confirmation. |
| `onboarding.codeTitle` | Heading of the 6-digit code step | Enter your code |
| `onboarding.staffLink` | Link to the exhibitor / organiser sign-in | I'm exhibitor staff / organiser |
| `empty.program` | Programme tab with no sessions | Nothing here yet. |
| `empty.myDayTitle` | My day, nothing added yet (heading) | Nothing planned yet |
| `empty.myDayBody` | My day, nothing added yet (body) | Tap the plus on any session in the program to build your day. |
| `empty.meet` | Meet tab with no attendee list yet | The attendee list arrives once you're online. |
| `empty.inboxTitle` | Empty inbox (heading) | Nothing here yet |
| `empty.inboxBody` | Empty inbox (body) | Reminders, seat updates and messages from the organisers land here. |
| `empty.peopleIMetTitle` | People I met, nobody scanned yet (heading) | No one yet |
| `empty.peopleIMetBody` | People I met, nobody scanned yet (body) | Scan someone's contact code to save them here. Faster than swapping cards. |
| `program.masterclassNote` | Note above the masterclass filter | On the 1st floor, with limited seats. Book to secure your place. |
| `program.noMatchHint` | Under "No results" when a search finds nothing | Try a speaker name, a room like Charlie, or a stage. |
| `ticket.showAtEntrance` | Line under the summit pass | Show this at the entrance. We turn up your brightness. |
| `info.empty` | Practical info before it is published | Practical info arrives closer to the day. |
| `map.noFloors` | Venue map before a floor plan is published | The venue map arrives with the final floor plan. |
| `legal.notice` | Setup screen, above the button, and Settings | Your name and company come from your ticket. Nothing is shared with sponsors unless you have said yes — at ticket purchase or here in the app. |
| `legal.policyLink` | The tappable link under that notice | Privacy policy |
| `consent.intro` | The consent screen (step 2 of 3), under the heading | Two things are yours to decide. Both are off until you turn them on, and you can change them any time under More → Settings. |
| `consent.introOne` | The same line when the ticket already answered the lead question, so only one switch is shown | One thing is yours to decide. It is off until you turn it on, and you can change it any time under More → Settings. |
| `consent.directory` | Under "Show me in the attendee list", on the consent screen and in Settings | Your name, title, company and photo are shown to the other attendees, so they can find you and ask for a meeting. |
| `consent.leads` | Under "Share my details with stands I visit", same two places | When a stand scans your ticket they get your name, title, company and email. Turning it off later stops new stands; it does not take back what a stand already has. |
| `consent.footnote` | The line under the two switches | The app works in full either way. Nothing here is needed to see the programme, your ticket or your sessions. |

## Example

```json
{
  "onboarding": {
    "findTicket": { "en": "Find your ticket", "da": "Find din billet" }
  },
  "empty": {
    "meet": { "en": "The attendee list opens on 27 January.", "da": "Deltagerlisten åbner 27. januar." }
  },
  "ticket": {
    "showAtEntrance": "Show this at the entrance — door staff scan it."
  }
}
```

`app/assets/mock/app_texts.json` is the same document with every key filled in,
and is what the mock backend serves.

## Not here

Anything with a number or a name in it (`We sent a code to {email}`, `Met at
09:28`, plural forms) stays in the app's translation files: the placeholders have
to line up with code. Programme, partners, practical info and the venue map are
their own content documents, not `app_texts`.
