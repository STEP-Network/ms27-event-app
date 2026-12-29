# Media Summit '27 Event App — Requirements Specification

*Version 1.1, 7 October 2026. Owner: Ulrik Kristensen, STEP Network.*

**Changes in 1.1:** interests and personal recommendations, session reminders, live Q&A and polls, session ratings with speaker feedback, event NPS, contact exchange via QR, exhibitor lead scanning (new Exhibitor role), a rotating partner strip, profile with photo and a LinkedIn share kit, practical info, meeting improvements (mutual availability, manual time entry, meeting tables, 1:1 chat), slides and recordings, and sponsor/exhibitor reporting. The clickable prototype (`prototype/ms27-app-prototype.html`) is the reference for all v1.1 behaviour.

Developer-ready functional spec for a custom cross-platform native event app for Media Summit '27 (28 January 2027, The Hangar, Copenhagen). Covers the attendee app, organiser admin panel and sponsor portal over a shared backend. This document defines behaviour, data and acceptance criteria. The clickable prototype (`prototype/ms27-app-prototype.html`) is the primary reference for flows and behaviour; the design overview (`design/ms27-event-app-design-overview.html`) shows the original screen set and the admin and sponsor web surfaces. Where they differ, the prototype wins.

## 1. Overview & scope

A custom-built native event app for Media Summit '27, downloadable from the Apple App Store and Google Play. It serves roughly 1,000+ attendees across a one-day event with a main stage, breakout stages and masterclasses.

**In scope**

- Attendee app (iOS + Android) — program, personal agenda, masterclass signup, in-app meetings, ticket/QR check-in, notifications.
- Organiser admin — **built into the existing partner portal admin at `mediasummit.io/partner-portal/admin`**, not a separate system: content management, approvals, broadcasts.
- Sponsor features — **built into the existing partner portal at `mediasummit.io/partner-portal`**, where sponsors already have their accounts: self-service sponsored push notifications with an approval flow, plus lead and engagement reporting.
- Exhibitor lead scanning — exhibitor staff scan attendee tickets in the same app (Exhibitor role).
- Backend API and database shared by all three surfaces.
- ConferenceManager integration for ticketing and check-in.

**Out of scope (for v1)**

- Payments / ticket sales — ticketing stays in ConferenceManager.
- Post-event on-demand content or video streaming.
- Multi-event / multi-year tenancy — build for this event; keep the data model clean enough to reuse, but don't over-engineer.

**Target readiness:** app store submission buffers mean the app should be feature-complete and in review well before 28 January 2027 (see section 11).

## 2. System architecture

```mermaid
flowchart TB
    A["Attendee app<br/>iOS + Android (Flutter)"]
    B["Organiser admin<br/>mediasummit.io/partner-portal/admin"]
    C["Sponsor portal<br/>mediasummit.io/partner-portal"]
    API["Backend API<br/>REST / JSON, auth, business logic"]
    DB[("Database<br/>PostgreSQL")]
    PUSH["Push service<br/>FCM + APNs"]
    CM["ConferenceManager<br/>External API, ticketing"]
    A --> API
    B --> API
    C --> API
    API --> DB
    API --> PUSH
    API --> CM
    style CM stroke-dasharray: 5 5
```

All three clients talk to a single backend API over HTTPS; the backend owns all business logic and is the only thing that touches the database, the push service and ConferenceManager. Clients never call ConferenceManager directly.

**Stack, as built** (settled during the build; this section was a suggestion until 2026-12-16):

- **App:** **Flutter** (Dart), iOS 16+ / Android minSdk 24. Riverpod, go_router, Drift for the offline cache, an outbox for writes. Not React Native: chosen on the developer's own strengths, which is what §12 left open.
- **Admin & sponsor portals:** extend the existing partner portal on mediasummit.io (same logins, same sponsor accounts). New app modules are added as sections there, not built as standalone web apps.
- **Backend:** a Hono router mounted in a Next.js catch-all at `/api/v1`, inside the partner-portal app — one typed router for ~66 endpoints with shared middleware, deploying as an ordinary Next route.
- **Database:** PostgreSQL on Neon, the portal's own, with the app's tables in schema `app`. **Hosted in `iad1` (US), which still contradicts §10's EU requirement — see §12.**
- **Push:** Firebase Cloud Messaging (Android) + APNs (iOS), orchestrated server-side.
- **Hosting:** any managed platform; keep data in the EU for GDPR (see section 10).

## 3. Users & roles

Three roles, each on its own surface. All authenticate against the same backend; what differs is permissions.

- **Attendee** — any ticket holder. Signs in on the app by binding their ticket (see section 7). Can view the program, build a personal agenda, sign up for masterclasses, discover other attendees and request meetings, check in via QR, and receive notifications.
- **Organiser / admin** — STEP/event staff. Full control over content and moderation via `mediasummit.io/partner-portal/admin`; approves or rejects sponsor pushes; sends broadcasts. Roles can be split later (e.g. content editor vs. approver) but one admin role is fine for v1.
- **Sponsor** — a contracted sponsor given portal access. Composes push notifications and submits them for approval; sees delivery stats for their own pushes only. No access to attendee data beyond aggregate counts and leads that attendees chose to share with them.
- **Exhibitor staff** — people working a stand. Sign in to the attendee app with an exhibitor role that adds a lead-scanning screen. Only see leads scanned at their own stand.
- **Speaker** — receives an aggregated feedback report after the event (by email or a read-only link). No app role needed for v1.

| Capability | Attendee | Admin | Sponsor |
| --- | --- | --- | --- |
| View program | Yes | Yes | Yes |
| Build personal agenda | Yes | — | — |
| Masterclass signup | Yes | Manages capacity | — |
| Request / accept meetings | Yes | Oversees | — |
| QR check-in | Self | Scans / monitors | — |
| Edit program & speakers | — | Yes | — |
| Compose push | — | Yes (broadcast) | Yes (submit) |
| Approve push | — | Yes | — |
| View attendee directory | Yes | Full | — |
| Export attendee data | — | Yes | — |
| View own push stats | — | All | Own only |
| Scan leads at a stand | — | — | Exhibitor staff |
| Rate sessions, give speaker feedback | Yes | Moderates | — |
| View session ratings | Own | All | Own sessions only |

## 4. Attendee app — functional requirements

Each feature below lists what it does and the acceptance criteria that mean it's done. Screen references (e.g. *Design 03*) point to frames in the design overview.

### 4.1 Onboarding & ticket binding (Design 01)

First launch binds the device to a ticket via ConferenceManager (section 7), then creates the attendee's app account.

- Attendee enters the ticket reference / email used at purchase, or scans a code from their confirmation.
- On success, the app stores a session token; the ticket is now bound to this account.
- A ticket can be bound to one active account at a time; re-binding on a new device invalidates the old session.
- **Done when:** a valid ticket binds and lands on the **data notice** (step 2 of 3), and once that is acknowledged, then "Make it yours", then home; an invalid or already-bound ticket shows a clear error. *(The consent step was added 2026-12-14 — see §12. It cannot be skipped: the programme is unreachable until it is answered.)*

### 4.2 My Ticket — QR check-in (Design 03)

The ticket lives in the centre of the tab bar and shows a QR code for venue check-in — the anchor feature.

- Displays the attendee's name, ticket type, and a QR code encoding the check-in token.
- QR works offline once loaded (cached), so entry doesn't depend on signal at the door.
- On scan at the venue, the attendee is marked checked-in (section 7).
- **Done when:** the QR renders offline and a venue scan records check-in exactly once.

### 4.3 Program (Design 04)

The full agenda, split cleanly by stage type for fast overview.

- Sessions grouped and filterable by Main Stage, Breakout Stages and Masterclasses.
- Each session shows time, stage, title, speaker(s) and description.
- Views by time (chronological) and by stage; a session detail screen links to speaker profiles.
- **Done when:** the full program loads, filters by stage type, and each session opens a detail view.

### 4.4 My Program / My day (Design 07)

A personal agenda built one tap at a time.

- Any session can be added to / removed from the personal agenda.
- My Program shows only added sessions, in time order, with clash warnings for overlaps.
- Optional: export added sessions as .ics (section 8).
- **Done when:** adding a session shows it in My Program and surfaces a clash when two overlap.

### 4.5 Masterclass signup (Design 05, 06)

Capacity-limited masterclasses booked in-app.

- Each masterclass shows remaining capacity; attendee books a seat if space remains.
- Booking is confirmed instantly and added to My Program; when full, signup closes and an optional waitlist opens.
- An attendee can cancel, which frees the seat (and promotes the next waitlisted person if waitlist is enabled).
- Capacity is enforced server-side to prevent overbooking under concurrent requests.
- **Done when:** a booking decrements capacity atomically, a full class blocks new bookings, and cancel frees a seat.

### 4.6 Meetings (Design 08, 09)

All ticket holders are discoverable and can request meetings with each other.

> **Amended 2026-12-22 (§12): speakers are not meetable.** A published speaker cannot be
> requested for a meeting — the server refuses with `speaker_not_meetable` (403) on both
> request and availability, which closes chat transitively (chat requires an accepted
> meeting). In the app, a speaker's person screen shows their bio and session(s) with an
> add-to-My-day toggle instead of the meeting block.

- Attendee browses/searches the directory (4.7) and sends a meeting request with an optional note and proposed time.
- Recipient gets a push + inbox entry and can accept, decline or propose a new time.
- Accepted meetings appear in both attendees' My Program; either can cancel.
- **Done when:** a request reaches the recipient, an accept lands in both agendas, and decline/cancel notify the other party.

### 4.7 Attendee & speaker directory (Design 08)

Browse who's there; the backbone of meetings.

- Lists every attendee, plus all speakers. **Amended 2026-12-16 (§12):** the attendee list is not opt-in — the ticket terms, which nobody can decline and still buy a ticket, cover name, company and job title. `accounts.directory_visible` survives as an organiser suppression, not an attendee choice.
- Searchable by name and company; profile shows name, title, company and photo (fields sourced from ConferenceManager / profile edits).
- Each attendee controls their own visibility and which fields show.
- **Done when:** every active attendee appears and is searchable; anyone an organiser removed never appears; and **neither party of a block** appears to, is suggested to, or can be messaged, met or scanned by the other. *(Report and block were added 2026-12-14 for App Review guideline 1.2 — not in the original spec.)*

### 4.8 Venue map (Design 12)

> **Superseded (2026-12-21, §12): the venue map was REMOVED** from the app and the admin
> panel. The organisers run without a digital floor plan; room names stay on sessions as
> plain labels.


- Static map(s) of stages and masterclass rooms, zoomable.
- Session detail can deep-link to the relevant location on the map.
- **Done when:** the map displays and session locations resolve to a map position.

### 4.9 Sponsors / partners (Design 13)

- A browsable list of sponsors/partners by tier, each with logo, blurb and link.
- **Done when:** sponsors render grouped by tier with working links.

### 4.10 Notifications (Design 10, 11)

- Push plus an in-app inbox holding meeting requests, masterclass confirmations, organiser broadcasts and sponsor messages.
- Attendee can manage notification preferences (with limits — critical organiser messages always deliver).
- **Done when:** a sent notification arrives as push and persists in the inbox; preferences suppress the categories they should.

### 4.11 Onboarding preferences & privacy

After ticket binding, a second onboarding step asks for preferences and privacy choices. Everything can be changed later under More, Settings and privacy.

> **Superseded in part (2026-12-22, §12): interests were REMOVED entirely** — the
> onboarding picker, the Settings block, the person-card chips and the Meet matching.
> The wire fields stay, always empty, for already-shipped builds.

- **I work at** (single choice): Advertiser, Agency, Media, Tech / adtech, Other. This drives the directory filters in Meet. If the ticket purchase in ConferenceManager already asks for company type, pre-fill it from there.
- ~~Interest list (multi-select): Programmatic, Retail media, Data & measurement, AI, Creative & brand, TV & streaming, Publishing, Effectiveness, Audio & podcasts, Out of home. Sessions and attendees carry interest tags maintained in the admin panel.~~ Removed 2026-12-22.
- ~~Toggle: "Show me in the attendee list" (directory visibility).~~ **Superseded 2026-12-16 — see §12 "Where lead-sharing consent is asked".** There is no visibility toggle and no standing lead-sharing toggle. Everybody is in the attendee list under the ticket terms; a contact detail is released per stand, at the moment that stand asks (§4.22), or by accepting a meeting.
- **Done when:** company type drives the Meet filters and the suggestions (interests were removed 2026-12-22, see §4.12), and per-field visibility (title, company, photo, work type) is respected everywhere (directory, suggestions, exports).

### 4.12 Recommendations ("For you")

> **Superseded in part (2026-12-21, §12):** the programme's "For you" filter and row marker
> were REMOVED. The organisers decided no session (keynote, breakout or masterclass) will
> carry interest tags, so the filter was permanently empty. ~~Attendee interests themselves
> stay, and keep driving the Meet suggestions below.~~ **Overtaken 2026-12-22: attendee
> interests were removed too.** Suggestions rank on shared My-day sessions, then
> complementary roles.

- ~~Program gets a "For you" filter and a "For you" marker on matching sessions.~~ Removed 2026-12-21.
- Meet shows "Suggested for you": up to three attendees whom you haven't contacted, ranked by (1) sessions both have in My day and (2) complementary roles (e.g. advertisers and agencies are suggested media owners and the other way round; interests were a factor until 2026-12-22). Speakers and hidden attendees are never suggested.
- **Directory groups** (Everyone, Advertisers, Agencies, Media, Speakers) come from the attendee's company type (onboarding or ticket data). Speakers are flagged by the organisers in the admin panel.
- **Done when:** recommendations change when My day or the company type changes, and neither party of a block, nor anyone an organiser removed from the list, is ever suggested.

### 4.13 Session reminders

- Push 10 minutes before every item in My day (sessions, masterclasses, meetings), with the location in the body and a deep link to the item itself (the venue-map link was removed with §4.8, 2026-12-21).
- Can be switched off in settings.
- **Done when:** a reminder arrives 10 minutes before each item exactly once, and none arrive when switched off.

### 4.14 Live Q&A and polls

> **Superseded in part (2026-12-22, §12): the Q&A half was REMOVED.** The question
> routes answer 403 (shipped builds render that as "Q&A is closed"), `/live` serves
> `questions: []`, and the moderation levers left the dashboard.
>
> **Superseded in full (2026-12-29): polls are OFF for MS27 too.** The organiser
> decided against them in the dashboard review. Implemented as the `polls`
> feature flag published false (the app hides the section within a minute) and
> the Live tab removed from the admin subnav; all code, routes and tests stay,
> so the decision is reversible without a release.

- ~~While a session is live, its screen shows a Q&A: attendees submit questions (max 200 characters) and upvote others'. A moderator view (admin panel or a simple moderator screen) shows questions by votes and can hide or mark them answered.~~ Removed 2026-12-22.
- Organisers can attach a poll to a session. Attendees vote once and then see live results; results can be shown on the LED wall.
- **Done when:** one vote per attendee per poll, and poll results update in near real time for all attendees in the session.

### 4.15 Session ratings and speaker feedback

Every session and masterclass an attendee had in My day can be rated once it has ended.

- Prompt: a push and an in-app card ("How was X?") shortly after the session ends; rating also available from the session screen, the program row and My day.
- Rating form: 1–5 stars (required), quick tags (Inspiring, Practical, Well presented, New insight, Too long, Too salesy, Hard to hear), optional free-text feedback to the speaker, and "Send anonymously" (on by default).
- Ratings can be edited until the feedback window closes (e.g. 7 days after the event).
- Feedback is moderated (organisers can hide abusive text) and delivered to each speaker as a report after the event: average rating, tag counts and comments. Organisers see all ratings live in the admin panel.
- **Done when:** only attendees who had the session in My day can rate it, one rating per attendee per session, anonymous feedback never exposes the sender to the speaker, and speakers receive their report.

### 4.16 Event rating (NPS)

- Under More, and pushed at the end of the day: "How likely are you to recommend Media Summit to a colleague?" (0–10) plus "What should we change for next year?"
- **Done when:** one response per attendee is stored and visible in the admin panel.

### 4.17 Contact exchange (People I met)

- Each attendee has a personal contact QR code (separate from the entry ticket code). Scanning another attendee's code saves them to "People I met" with a timestamp; the other person can also be saved from their profile.
- People I met can be exported to the phone's contacts (vCard) and used to request meetings.
- **Done when:** a scan saves the contact on the scanner's side, and export produces a valid contact file.

### 4.18 Partner rotation

A slim, rotating partner strip sits at the top of the app, just below the status bar, so partners are visible throughout the day. It rotates through **groups**, not single partners: slide 1 "Presented by" with all four presenting partners' logos, slide 2 "Main sponsors" with all main sponsors' logos, slide 3 "In collaboration with" with the alliance partners (Dansk Erhverv, Dansk Annoncørforening, Kreakom). No progress bar.

- Shown on Program, My day, Meet, More, Inbox, Practical info, People I met and Settings. Hidden on the onboarding screens, the Ticket screen (keeps the QR clean at the door) and on session and person detail screens with a hero header.
- Each slide shows a small group label and the logos in a row, in the logo variant that fits the theme (dark logos in light mode, white logos in dark mode). It rotates every 5 seconds.
- Tapping a slot opens its target: the partner page, a session or masterclass, or an external URL (the venue-map target fell with §4.8; an old `map` slot lands on the partner list).
- The strip keeps rotating across navigation (it doesn't restart on every screen), pauses when the app is in the background, and doesn't auto-rotate when the phone has reduced motion turned on.
- **Commercials (decided):** the partner strip is not sold separately. Every sponsor who has bought a package gets a slot as part of it, alongside the presenting partners and alliance partners. 
- Slots, order, weights, labels, messages, links and active time windows are managed in the admin panel. Impressions and taps per slot are tracked and included in the sponsor report.
- **Done when:** the strip rotates on the listed screens only, weights change exposure as configured, taps open the right target, and each sponsor can see impressions and taps for their own slots.

### 4.19 Practical info

- Venue and address, getting there (metro/train to Copenhagen Airport Terminal 3, car, hotel), wardrobe, wifi, food and allergies, help desk and contact. All content editable in the admin panel.
- Linked from Ticket and More.
- **Done when:** organisers can edit every item without an app release, and the page works offline.

### 4.20 Meeting improvements

- **Mutual availability:** suggested times exclude slots that clash with either person's day (sessions and meetings).
- **Manual time:** "Other time" lets the requester type any time between 08:00 and 18:30 (5-minute steps), with a warning if it clashes for either person.
- **Meeting tables:** locations have a number of tables; the picker shows free tables for the chosen time, and full locations can't be selected. An accepted meeting holds a table for 30 minutes.
- **1:1 chat:** once a meeting is accepted, the two attendees can message each other (text plus quick replies like "On my way", "Running 5 min late"). Messages also arrive as push.
- **Done when:** a table can't be double-booked, and chat is only possible between attendees with an accepted meeting.

### 4.21 Slides and recordings

- After a session ends, its screen offers the slides (if the speaker approved sharing) and, after the event, the recording.
- **Done when:** organisers can attach slides and recording links per session, and they appear only after the session has ended.

### 4.22 Exhibitor lead scanning (Exhibitor role)

- Exhibitor staff sign in with an exhibitor account and get a "Scan leads" screen: scan an attendee's ticket QR to capture a lead.
- **Superseded 2026-12-16 (see §12): a scan asks, it does not share.** It creates a PENDING lead carrying the ticket reference and nothing else, and pushes a prompt to the attendee's own phone. Name, title, company and email are copied only when she approves that stand, in the same transaction as the decision. A decline is final for that stand; a re-scan reopens the request only when the first scan found no account to ask. The exhibitor sees three states — shared, waiting, declined — because telling a stand "no" the moment they scan somebody who has simply not looked at her phone is worse than saying nothing.
- Staff can add a note and a rating (hot/warm/cold) to each lead. Leads export as CSV from the sponsor portal.
- Attendees get an inbox note and an in-app banner for each REQUEST, and answer it under More → Requests; they can see which stands hold their details, and when they agreed, under Settings and privacy, "Shared with".
- **Done when:** no contact data reaches a stand until the attendee has approved that particular stand, each stand only sees its own leads, and the attendee's "Shared with" list matches what exhibitors received and says when she agreed.

### 4.23 Profile and LinkedIn share kit

Attendees set up a profile and get ready-made "I'm attending" posts for LinkedIn, generated in the app. Every share is free marketing for the summit.

- **Profile:** photo upload (camera or library; cropped square and downscaled on the device before upload), name, title and company. Name and company are pre-filled from the ConferenceManager ticket. The photo is also used in the directory, meetings and chat.
- **Share kit:** five image variants at 1200 × 627 px (LinkedIn's recommended size), each with a different message: "I'm attending", "See you at The Hangar", "Let's meet", "I'm there for [the server's default phrase — interests removed 2026-12-22]" and "Find me at [their first booked masterclass or session]". Each image carries the Media Summit brand (logo, gradient, Summit Vector), the attendee's photo, name, title and company, plus the date and venue.
- Each image has a matching post text that the attendee can edit in place. Danish and English versions of both images and texts.
- **Write with AI (optional):** a button generates a personal version of the post text from the profile and sessions. It follows fixed rules (50–90 words, first person, no invented facts or prices, ends with #MediaSummit27).
- **Actions:** save the image to the phone (share sheet / photo library), copy the text, and optionally open LinkedIn's share flow with the image attached where the platform allows.
- Surfaced as a dismissible card at the top of the program, under More, and from the profile screen. A good moment for a push is right after ticket binding and again when early bird is about to close.
- Templates (headlines, texts, hashtag, ticket link, colours) are managed in the admin panel, so they can change during the campaign without an app release. Shares (image saves and copies) are counted per variant.
- **Done when:** all five images render with the attendee's own data on both iOS and Android, text edits are kept, saved images are 1200 × 627 PNGs, and changing the templates in admin updates the kit without a release.

### 4.24 Appearance (light and dark)

- Light theme by default, matching the Media Summit website: light blue/white backgrounds with Summit Blue and Purple accents and the Summit gradient on hero areas (welcome, onboarding, ticket, session headers). Dark theme in Media Summit navy/blue (not purple, to keep it distinct from STEP Network). Choice under Settings: Light, Dark, Match phone.
- Partner and presenter logos switch between dark and white variants with the theme.
- **Done when:** every screen meets WCAG AA contrast in both themes, and the setting persists.

### 4.25 Navigation

- Five tabs: Program, My day, Ticket (centre), Meet, More. More holds the profile, the LinkedIn share kit, the inbox, practical info, People I met, partners, event rating, and settings and privacy. The inbox is also reachable from the Program header, and the More tab carries the unread badge.

## 5. Organiser admin panel — functional requirements

**Where:** `mediasummit.io/partner-portal/admin`. The app has **no hard-coded content**: everything attendees see that isn't their own data is read from the partner portal via the backend API and can be changed there at any time, without an app release. Changes appear in the app within a minute (and immediately on next open), and the app caches the latest version for offline use.

### 5.0 Everything that must be editable in the admin

| Area | What the organisers can change |
| --- | --- |
| Programme | Sessions (title, description, time, stage, room, speakers), stages and tracks, draft/published, reordering, last-minute changes (which also trigger an update push to attendees who saved the session) |
| Speakers | Name, title, company, photo, bio, links; "speaker" flag for the directory |
| Masterclasses | Capacity, waitlist on/off, attendee lists, manual add/remove |
| Partner strip | Slides (Presented by, Main sponsors, In collaboration with), which partners and logos sit on each slide, order, link targets, active time windows |
| Partners page | Partners per tier, logos (white and dark variants), descriptions, links, stand numbers |
| Sponsored push | Approval queue, daily cap, quiet hours |
| Organiser push | Broadcasts, critical messages, scheduling, segments |
| Practical info | Every item (getting there, parking, wardrobe, wifi, food, help desk, contact) |
| Live session tools | None for MS27: Q&A removed 2026-12-22, polls switched off 2026-12-29 (feature flag `polls` published false; code kept, reversible without a release) |
| Slides & recordings | Files and links per session, and when they are released |
| Ratings & feedback | Moderation of free text, speaker reports, NPS results |
| LinkedIn share kit | Headlines, subtitles, post texts (DA/EN), hashtag, ticket link, active period |
| Onboarding lists | "I work at" company types (the interest list left with the feature, 2026-12-22) |
| Exhibitors | Exhibitor staff accounts per stand |
| App texts | Welcome message, empty states and other fixed copy, in Danish and English |

**Done when:** every item in the table can be changed in the partner portal admin and shows up in the app without a new App Store / Google Play release.


The web control surface and the source of truth the app reads from. (Design A1, A2)

### 5.1 Program & speaker management

- Create, edit, reorder and publish sessions across all stages; set time, stage, title, description, speaker(s) and location.
- Manage speaker profiles (name, title, company, bio, photo).
- Changes propagate to the app; a session can be draft vs. published so WIP isn't visible to attendees.
- **Done when:** an admin publishes a session and it appears in the app program; a draft stays hidden.

### 5.2 Masterclass capacity

- Set capacity per masterclass; see live signup counts and the attendee list per class.
- Toggle waitlist on/off; manually add/remove attendees if needed.
- **Done when:** a capacity change is enforced immediately in the app signup flow.

### 5.3 Sponsor push approval (Design A2)

- A queue of pending sponsor pushes, each showing content, target segment, estimated reach and requesting sponsor.
- Approve (schedules/sends) or reject with a reason back to the sponsor.
- **Done when:** approving sends to the targeted segment; rejecting notifies the sponsor and sends nothing.

### 5.4 Organiser broadcasts

- Compose and send organiser push notifications to all attendees or a segment; schedule or send now.
- Mark a message critical so it bypasses attendee notification preferences (used sparingly — schedule changes, emergencies).
- **Done when:** a broadcast reaches its segment and a critical message delivers even to attendees who muted that category.

### 5.5 Meetings & signup oversight

- View meeting volume and masterclass signups; intervene if needed (remove abusive content, cancel a meeting).
- **Done when:** an admin can see signup/meeting activity and take the listed actions.

### 5.6 Engagement content

- Edit practical info, slides and recording links, polls per session, the partner rotation (slots, weights, messages, links, time windows), and the LinkedIn share-kit templates (headlines, texts, hashtag, ticket link).
- **Done when:** each item can be changed without an app release.

### 5.7 Ratings, feedback and NPS

- Live view of session ratings and NPS. Moderation queue for free-text feedback. Generate and send speaker feedback reports after the event.
- **Done when:** a hidden comment never reaches the speaker, and each speaker gets a report covering only their sessions.

### 5.8 Meeting tables

- Set meeting locations and table counts; see table occupancy per time slot.

### 5.9 Attendee data export

- Export the attendee list and relevant data (respecting consent flags) as CSV/Excel for operational use.
- **Done when:** export produces a file reflecting current data and excludes attendees who didn't consent to sharing.

## 6. Sponsor portal — functional requirements

**Where:** `mediasummit.io/partner-portal`, using the sponsor accounts that already exist there. The app features below are added as new sections of the portal.

Self-service for sponsors, and effectively a new ad product for the event: sponsored push notifications, gated by organiser approval. (Design S1, S2)

### 6.1 Access & accounts

- Sponsors use their existing partner-portal login. The organisers switch on the app features (push, leads, reporting) per sponsor package in the admin.
- A sponsor sees only their own content and stats.
- **Done when:** a provisioned sponsor can log in and sees nothing belonging to other sponsors.

### 6.2 Compose a push

- Sponsor writes a push: title, body, and a destination (in-app sponsor page, external URL, or a specific session).
- Character limits and a live preview of how it appears on device.
- **Done when:** a composed push validates against limits and shows an accurate preview.

### 6.3 Targeting

- Target all attendees, or a segment — for example everyone who added a given session to their agenda, or masterclass attendees.
- Portal shows estimated reach for the chosen segment before submitting.
- **Done when:** selecting a segment shows a reach estimate and the eventual send matches that segment.

### 6.4 Approval flow

- Submitting sends the push to the organiser approval queue (5.3); nothing sends without approval.
- Sponsor sees status: draft, submitted, approved, rejected (with reason), sent.
- **Done when:** a submitted push cannot send until an admin approves; a rejection shows the reason to the sponsor.

### 6.5 Guardrails

- A daily cap on sponsored pushes per attendee (configurable by admin) so attendees aren't spammed — enforced across all sponsors combined, not per sponsor.
- Optional quiet hours during which sponsored pushes don't deliver.
- **Done when:** once the daily cap is reached, further sponsored pushes queue or are held rather than delivered.

### 6.6 Leads and sponsor report

- Exhibitors and sponsors with stands see and export their leads (with staff notes and ratings).
- After the event, each sponsor gets a report: leads, partner-strip impressions and taps, push results, and ratings for their own sessions or masterclasses.
- **Done when:** a sponsor sees only their own leads and data.

### 6.7 Delivery stats

- After sending, the sponsor sees delivery count, and — if trackable — opens and destination taps for their own pushes.
- **Done when:** a sent push reports at least delivered count back to the sponsor.

## 7. ConferenceManager integration

ConferenceManager is STEP/CEC's ticketing platform and has a confirmed API for apps. It is the external source of truth for tickets and the foundation ticket binding, check-in and the directory all sit on. The backend is the only component that calls it.

### 7.1 Ticket binding

- On onboarding (4.1), the backend validates the attendee's ticket reference against ConferenceManager and links it to a new or existing app account.
- Pull available attendee fields (name, company, ticket type) to pre-fill the profile, subject to consent flags.
- **Done when:** a valid ConferenceManager ticket binds to exactly one app account and populates the profile.

### 7.2 Check-in

- The QR check-in token (4.2) resolves to the ticket; scanning records check-in. Decide with CEC whether check-in state is written back to ConferenceManager or held app-side and reconciled — see open decisions.
- **Done when:** a door scan marks the attendee checked-in and is idempotent (a second scan doesn't double-count).

### 7.3 Directory sync

- The attendee directory (4.7) draws its base roster from ConferenceManager, filtered by each attendee's visibility consent.
- Sync strategy (periodic pull vs. on-demand) to be confirmed against the API's capabilities.
- **Done when:** the directory reflects current ticket holders, within an agreed sync lag.

### 7.4 Consent

- **Amended 2026-12-16 (§12).** The ticket terms are accepted by every buyer and cover name, company and job title, so the attendee list needs no further consent. Contact details do, and that consent is given per stand in the app, recorded with the moment and the wording. What the app must still honour from the purchase is the marketing opt-in (section 10). The app records when the data notice was shown, so art. 13 can be demonstrated.
- **Done when:** an attendee who didn't consent to directory sharing never appears in it, in app or export.

*API specifics — endpoints, auth, rate limits, webhook vs. polling — to be filled in from ConferenceManager's API docs during build.*

## 8. Push notification system

Push is shared infrastructure used by meetings, masterclass confirmations, organiser broadcasts and the sponsor ad product. The backend owns sending; clients just register device tokens.

- **Transport:** Firebase Cloud Messaging (Android, `firebase_messaging` → `firebase-admin`) and **APNs directly** on iOS (a native `MethodChannel`, a `.p8` auth key, `node:http2` server-side). No third-party push relay, and no Firebase code in the iPhone app.
- **Device registration:** on login the app registers its push token against the attendee account; tokens refresh and stale ones are pruned.
- **Message types:** transactional (meeting request, masterclass confirmation), organiser broadcast, and sponsored. Each carries a type and an optional deep link into the app.
- **In-app inbox:** every push is also persisted so attendees can revisit messages (4.10).

**Targeting & segments** — the backend resolves a segment to a device-token set: all attendees, attendees of a given session/masterclass, checked-in attendees, etc. Used by both organiser broadcasts and sponsor targeting.

**Caps & preferences** — a global daily cap on *sponsored* pushes per attendee (across all sponsors), optional quiet hours, and attendee preferences that can mute categories. Critical organiser messages override mutes and caps.

**Sponsored-push approval flow:**

```mermaid
flowchart LR
    S1[Sponsor composes] --> S2[Submit for review]
    S2 --> D{Admin approves?}
    D -- yes --> S3["Send to segment<br/>(within daily cap)"]
    D -- no --> S4[Rejected, reason sent to sponsor]
```

Every sponsored push passes through organiser approval before it can send, and then only within the daily cap.

## 9. Data model

The core entities. The backend owns these; ConferenceManager remains the external source of truth for tickets and the base roster.

```mermaid
erDiagram
    ATTENDEE ||--|| TICKET : has
    ATTENDEE ||--o{ AGENDA_ITEM : adds
    SESSION ||--o{ AGENDA_ITEM : "appears in"
    ATTENDEE ||--o{ MEETING : "requests / receives"
    SPONSOR ||--o{ PUSH : sends
    PUSH }o--o{ ATTENDEE : targets
    ATTENDEE {
        uuid id
        string name
        string company
        string photo
        bool directory_visible
        string push_token
    }
    TICKET {
        string cm_ref
        string type
        datetime checked_in_at
    }
    SESSION {
        uuid id
        string title
        string stage
        datetime start
        datetime end
        string location
        int capacity "masterclass only"
    }
    AGENDA_ITEM {
        uuid attendee_id
        uuid session_id
        bool is_masterclass_booking
    }
    MEETING {
        uuid requester_id
        uuid recipient_id
        string status
        datetime proposed_time
        string location
    }
    SPONSOR {
        uuid id
        string name
        string tier
    }
    PUSH {
        uuid id
        string type
        string body
        string segment
        string approval_status
    }
```

- **Attendee** — an app account bound to a ticket; carries profile fields (incl. photo), visibility/consent flags and the device push token.
- **Ticket** — mirrors a ConferenceManager ticket (reference, type) plus check-in state.
- **Session** — any program item (main stage, breakout, masterclass); masterclasses add a capacity.
- **AgendaItem** — join between an attendee and a session they added (their personal program); masterclass signups are agenda items that consume capacity.
- **Meeting** — a request between two attendees with a status (requested / accepted / declined / cancelled) and a proposed time.
- **Sponsor** — a contracted sponsor with a portal account (and optionally exhibitor staff accounts).
- **Rating** — attendee, session, stars, tags, feedback text, anonymous flag, moderation status.
- **PollVote** — one poll vote per attendee per session. *(The Question entity was retired with Q&A, 2026-12-22; its tables stay dormant.)*
- **Contact** — a saved "People I met" link between two attendees.
- **Lead** — exhibitor stand, attendee, shared fields (based on consent), staff note and rating.
- **ShareTemplate** — variant, language, headline, subtitle, post text, colours; with save and copy counts.
- **PartnerSlot** — partner, label, message, logo, link target, weight, active window; with impression and tap counts.
- **ChatMessage** — messages between two attendees with an accepted meeting.
- **MeetingLocation** — location with a table count; meetings reference a location and hold a table.
- **Push** — a notification with a type, content, target segment, and (for sponsored) an approval status and originating sponsor.

The diagram covers the core v1.0 entities; the v1.1 additions above hang off Attendee and Session in the same way.

## 10. Non-functional requirements

- **Performance:** program and personal agenda feel instant; the app works smoothly on mid-range phones. Core screens cache so the app is usable with weak venue wifi.
- **Offline:** My Ticket (QR), My Program and the program itself must work offline once loaded. Writes (signups, meeting requests) queue and sync when back online.
- **Scale:** sized for 1,000+ concurrent attendees, with a spike at doors-open (check-in) and session changeovers (push + agenda).
- **Security:** ticket binding resists sharing/abuse; sponsor and admin portals are properly access-controlled; attendee data is never exposed across roles.
- **GDPR / consent:** EU data residency; exhibitor lead sharing is approved by the attendee per stand, logged per share and visible to her; speaker feedback is anonymous by default; honour the marketing opt-in from ticket purchase end to end; support data export and deletion requests. This connects to the existing billetbetingelser / markedsføringssamtykke work — legal sign-off required before launch.
- **Accessibility:** follow platform accessibility basics (contrast, text scaling, screen-reader labels).
- **Localisation:** at minimum Danish and English, given the Nordic audience.

## 11. Build phases & milestones

The hard deadline is **28 January 2027**, but the real ceiling is **app store review** — both Apple and Google can take days, and rejections cost a resubmission cycle. Treat **mid-January** as the submission target, which means feature-complete and in testing by **early January**.

The phasing planned in October 2026. Phases 1–4 are complete; as of 16 December 2026 we are in phase 5, and phase 6 is the live one:

1. **Foundation (Oct):** backend skeleton, auth, ConferenceManager integration spike to confirm endpoints, data model, app shell with navigation.
2. **Core attendee app (late Oct–Nov):** ticket binding, My Ticket/QR, program, My Program, masterclass signup. This is the must-ship core.
3. **Social & admin (Nov–early Dec):** profile and LinkedIn share kit (ship early: it drives ticket sales before the event), meetings (incl. tables, mutual availability, manual time, chat), directory, onboarding preferences, recommendations, contact exchange, practical info, the organiser admin panel (program/speaker management, capacity, broadcasts, content).
4. **Sponsor & engagement (Dec):** sponsor portal, push targeting, approval flow, caps and stats; partner rotation; exhibitor lead scanning and lead export; live Q&A and polls; ratings, speaker feedback and NPS; reminders.
5. **Hardening & content (Dec–early Jan):** real program data loaded, push at scale tested, offline tested, accessibility and localisation pass, TestFlight / internal testing.
6. **Submit & buffer (mid-Jan):** app store submission with time for a rejection-and-resubmit cycle before the event.

If timeline pressure hits, cut in this order: AI-written post texts, 1:1 chat, slides/recordings (can arrive in a post-event update), then polls (live Q&A was removed outright on 2026-12-22). **All of these are live feature flags** in `content/feature_flags` (`kitAi`, `chat`, `slides`, `recordings`, `qa`, `polls`, plus `strip` as an emergency brake), read by the app and switchable from the portal in about a minute — no code change, no resubmission. That was only made true on 2026-12-15, when `chat` and `strip` turned out to have no reader at all. Ratings with speaker feedback, reminders, lead scanning, the partner rotation and the ticket/QR, program and masterclass core should not be cut. Note that ratings, NPS and recordings mostly matter after the event, so they can ship in an update released during or just after the event day, as long as the backend is ready.

## 12. Open decisions for handover

- **2026-12-21 — venue map removed** (app + admin). No digital floor plan will be made;
  reminders deep-link to their own item, practical-info `map` actions render as plain rows,
  and the strip's old `map` slots land on the partner list. The `map_areas`/`venue_floors`
  tables and the `venue_map` content key stay server-side for older builds.
- **2026-12-21 — meetings are a time + a note.** No meeting lounges: the location picker
  left the request sheet, `locationId` became optional end-to-end, and the admin lounges
  page was removed. The table-hold machinery stays dormant.
- **2026-12-22 — the governance review closed (consent hardening).** All consent/notice
  audit actions now share the 2-year evidence rule (they fell under the 1-year log purge);
  the lead yes became an explicit contact consent (new sheet wording, version + IP stamped);
  a lead share can be WITHDRAWN (Settings → Shared with; the stand loses the row in portal
  and CSV, organisers' export marks it "withdrawn"); marketing-consent evidence snapshots
  the wording shown; push history/inbox get a 90-days-after-event rule and stale device
  tokens/sessions a 90-day rule; meetings refuse non-attendee requesters; Apple's privacy
  manifest declares push opened/tapped as linked to the user. `docs/svar-til-governance-app.md`
  answers the governance team point for point.
- **2026-12-22 — attendee interests removed entirely** (app + dashboard). The colleague's
  trimming continued: the onboarding picker, the Settings block, the person-card chips and
  the interest term of the Meet suggestions are gone — suggestions now rank on shared
  My-day sessions, then complementary roles. The wire keeps `interests` keys (always
  empty), `PATCH /me` accepts and ignores an old build's interests, `app.account_interests`
  stays (GDPR export still returns historical rows), and `GET /lists` keeps serving the
  catalogue so old builds keep their labels.
- **2026-12-22 — live Q&A removed** (app + dashboard; polls stay). Attendees no longer
  ask or upvote questions in the app, and the Live pages in the dashboard moderate only
  polls. The question routes stay registered and answer 403 — TestFlight build 2 renders
  that as "Q&A is closed" — `/live` serves `questions: []`, and the `app.questions` /
  `question_votes` tables stay (FK target of abuse reports). Flipping `qa` to false in
  the published feature flags hides the section on already-shipped builds.
- **2026-12-22 — speakers are heard, not booked.** Speakers are not meetable: the server
  rejects meeting requests and availability lookups for a published speaker
  (`speaker_not_meetable`, 403), so chat with them is closed too. Tapping a speaker on Meet
  opens their talk info — bio plus their session(s) with the usual add-to-My-day toggle.
  All other attendees can still request meetings and chat with each other.
- **2026-12-21 — programme "For you" removed.** The organisers will not tag sessions with
  interests, so the interest-based programme filter and row marker came out of the app, and
  the Interests block came off the session editor. Attendee interests and the Meet
  suggestions are unchanged. `app.session_interests` and the API field remain (empty) for
  compatibility.

Things to settle with the developer and CEC before or early in the build:

- **ConferenceManager API specifics** — endpoints, auth, rate limits, webhook vs. polling for the directory, and whether check-in writes back to CM or stays app-side and reconciles.
- **Auth model** — *settled.* Ticket binding plus a six-digit one-time code by email; no password. The code is hashed with a server pepper, single use, five attempts, rate-limited per IP and per address. One active device per ticket: re-binding revokes the old session and tells the old phone. App Review signs in with a fixed code for the addresses in `APP_DEMO_EMAILS` and no mailbox (2026-12-15).
- **Directory opt-in default** — *settled 2026-12-16: there is no opt-in.* Every ticket buyer must accept the terms to buy at all, and those terms cover name, company and job title, so the attendee list is not the attendee's to decline. `accounts.directory_visible` survives as an organiser suppression. This reverses the hidden-until-opted-in default the app shipped with between October and December.
- **Where lead-sharing consent is asked** — *settled 2026-12-16: at the stand, by her, one stand at a time.* The question was opened on 2026-12-14 when CEC removed the registration checkboxes, and answered two days later by the legal position itself: the terms cover what other attendees see, and a contact detail needs her own yes at the moment it is asked for. So a scan creates a pending lead and asks her; approving writes the snapshot; a decline is final for that stand. There is no standing answer on the account any more (migration 0049), and nothing left for CEC's API to reconcile with — a purchase-time checkbox could not consent to a stand she has not met.

  Two things still want a signature from whoever owns the billetbetingelser:
  1. **the notice wording** (`consent.*` in `app_texts`, versioned by `CONSENT_VERSIONS`). It is now an art. 13 notice rather than a consent, but it is still the text the record names, so a changed meaning has to bump the version;
  2. **whether a declined scan may be re-asked later in the day.** Today it may not: the unique index is (company, ticket) and a refusal is final, which is the safe reading and may be stricter than the terms require.

  Not a question for legal, but recorded here: approving cannot be undone. The snapshot is taken at approval so a sponsor keeps what it lawfully received, and the "Shared with" screen says so in both languages.
- **Meetings scheduling depth** — *settled: the full version shipped.* Real slot booking against `event_config.meetingHours`, mutual availability from both agendas, a manual time, locations with table counts and an exclusion constraint so a table cannot be double-booked, accept / decline / propose another time, and chat once a meeting is accepted.
- **Lead scanning commercials** — included in Main/Premium Expo packages, or a paid add-on for Small Expo?
- **Speaker feedback** — how long the rating window stays open, and whether speakers see comments verbatim or summarised.
- **Recordings** — which sessions are recorded, and are recordings public or ticket-holders only?
- **Partner portal integration** — *settled.* Next.js App Router, Drizzle, Neon, Vercel. The app backend **extends the portal directly**: the same database with the app's tables in schema `app`, the API as a route inside the same deployment, and the admin modules of §5.0 as sections at `/partner-portal/admin/app/*`.
- **Sponsored-push commercials** — price per push or per campaign, how many sponsors get portal access, and the daily cap value.
- **Backend stack & hosting** — stack settled (above). **EU residency is not**: the Neon database and the Vercel functions both run in `iad1` (US), deliberately, so the API sits next to the database. §10 requires EU. This is a legal decision, it is a launch gate, and it gets harder once real attendee data exists.
- **Native tech confirmation** — *settled: Flutter*, not React Native. This is the confirmation §2 left to the developer.
- **Final visual design** — *overtaken by the build.* The app is the design; the prototype remains the behavioural reference. The live design work is now the admin dashboard.
