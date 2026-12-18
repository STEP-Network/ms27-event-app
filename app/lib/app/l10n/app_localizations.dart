import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_da.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('da'),
    Locale('en'),
  ];

  /// No description provided for @suggestionSharedSessions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 session in common} other{{count} sessions in common}}'**
  String suggestionSharedSessions(int count);

  /// No description provided for @suggestionWorksIn.
  ///
  /// In en, this message translates to:
  /// **'Works in {workType}'**
  String suggestionWorksIn(String workType);

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Media Summit \'27'**
  String get appTitle;

  /// No description provided for @tabProgram.
  ///
  /// In en, this message translates to:
  /// **'Program'**
  String get tabProgram;

  /// No description provided for @tabMyDay.
  ///
  /// In en, this message translates to:
  /// **'My day'**
  String get tabMyDay;

  /// No description provided for @tabTicket.
  ///
  /// In en, this message translates to:
  /// **'Ticket'**
  String get tabTicket;

  /// No description provided for @tabMeet.
  ///
  /// In en, this message translates to:
  /// **'Meet'**
  String get tabMeet;

  /// No description provided for @tabMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get tabMore;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get undo;

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @partners.
  ///
  /// In en, this message translates to:
  /// **'Partners'**
  String get partners;

  /// No description provided for @partnersStripLabel.
  ///
  /// In en, this message translates to:
  /// **'Partners'**
  String get partnersStripLabel;

  /// No description provided for @onboardFindYourTicket.
  ///
  /// In en, this message translates to:
  /// **'Find your ticket'**
  String get onboardFindYourTicket;

  /// No description provided for @onboardEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email used for your ticket'**
  String get onboardEmailLabel;

  /// No description provided for @onboardEmailPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'name@company.dk'**
  String get onboardEmailPlaceholder;

  /// No description provided for @onboardTicketNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Ticket number'**
  String get onboardTicketNumberLabel;

  /// No description provided for @onboardEmailError.
  ///
  /// In en, this message translates to:
  /// **'Enter the email you bought your ticket with.'**
  String get onboardEmailError;

  /// No description provided for @onboardFindMyTicket.
  ///
  /// In en, this message translates to:
  /// **'Find my ticket'**
  String get onboardFindMyTicket;

  /// No description provided for @onboardFinding.
  ///
  /// In en, this message translates to:
  /// **'Finding your ticket…'**
  String get onboardFinding;

  /// No description provided for @onboardScanConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Scan ticket confirmation'**
  String get onboardScanConfirmation;

  /// No description provided for @onboardMockNote.
  ///
  /// In en, this message translates to:
  /// **'Development build: any email works. In the real app we look up your ticket in ConferenceManager.'**
  String get onboardMockNote;

  /// No description provided for @onboardScanSoonTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanning arrives in the next phase'**
  String get onboardScanSoonTitle;

  /// No description provided for @onboardScanSoonBody.
  ///
  /// In en, this message translates to:
  /// **'For now, use the email you bought your ticket with.'**
  String get onboardScanSoonBody;

  /// No description provided for @ticketFoundWelcome.
  ///
  /// In en, this message translates to:
  /// **'Ticket found. Welcome, {firstName}'**
  String ticketFoundWelcome(String firstName);

  /// No description provided for @setupStep.
  ///
  /// In en, this message translates to:
  /// **'Step 3 of 3'**
  String get setupStep;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get setupTitle;

  /// No description provided for @setupIntro.
  ///
  /// In en, this message translates to:
  /// **'Tell us a bit about you. We\'ll flag sessions and people for you. Change it any time under More.'**
  String get setupIntro;

  /// No description provided for @setupWorkAt.
  ///
  /// In en, this message translates to:
  /// **'I work at'**
  String get setupWorkAt;

  /// No description provided for @setupInterestedIn.
  ///
  /// In en, this message translates to:
  /// **'I\'m interested in'**
  String get setupInterestedIn;

  /// No description provided for @setupPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Your privacy'**
  String get setupPrivacy;

  /// No description provided for @visibleTitle.
  ///
  /// In en, this message translates to:
  /// **'Show me in the attendee list'**
  String get visibleTitle;

  /// No description provided for @visibleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Others can find you and request meetings.'**
  String get visibleSubtitle;

  /// No description provided for @fieldTitleTitle.
  ///
  /// In en, this message translates to:
  /// **'Show my job title'**
  String get fieldTitleTitle;

  /// No description provided for @fieldTitleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your title appears on your directory card.'**
  String get fieldTitleSubtitle;

  /// No description provided for @fieldCompanyTitle.
  ///
  /// In en, this message translates to:
  /// **'Show my company'**
  String get fieldCompanyTitle;

  /// No description provided for @fieldCompanySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your company appears on your directory card.'**
  String get fieldCompanySubtitle;

  /// No description provided for @fieldPhotoTitle.
  ///
  /// In en, this message translates to:
  /// **'Show my photo'**
  String get fieldPhotoTitle;

  /// No description provided for @fieldPhotoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Without it others see your initials.'**
  String get fieldPhotoSubtitle;

  /// No description provided for @fieldWorkTypeTitle.
  ///
  /// In en, this message translates to:
  /// **'Show what I work with'**
  String get fieldWorkTypeTitle;

  /// No description provided for @fieldWorkTypeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Also how others find you when they filter the attendee list by trade.'**
  String get fieldWorkTypeSubtitle;

  /// No description provided for @fieldInterestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Show my interests'**
  String get fieldInterestsTitle;

  /// No description provided for @fieldInterestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'They appear on your card and help the app suggest people worth meeting.'**
  String get fieldInterestsSubtitle;

  /// No description provided for @directoryObjectTitle.
  ///
  /// In en, this message translates to:
  /// **'Take me off the attendee list'**
  String get directoryObjectTitle;

  /// No description provided for @directoryObjectSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You stay in the app and can still use everything. Other attendees, sponsors and exhibitors stop seeing you.'**
  String get directoryObjectSubtitle;

  /// No description provided for @directoryObjectConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Take you off the attendee list?'**
  String get directoryObjectConfirmTitle;

  /// No description provided for @directoryObjectConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'You disappear from the list straight away. We will also tell the sponsors who already received it — that part is done by a person, so it can take a day or two.\n\nThis cannot be undone from the app. Write to info@mediasummit.io if you change your mind.'**
  String get directoryObjectConfirmBody;

  /// No description provided for @directoryObjectConfirm.
  ///
  /// In en, this message translates to:
  /// **'Take me off'**
  String get directoryObjectConfirm;

  /// No description provided for @directoryObjectDone.
  ///
  /// In en, this message translates to:
  /// **'You asked to be left off the attendee list.'**
  String get directoryObjectDone;

  /// No description provided for @directoryObjectDoneBody.
  ///
  /// In en, this message translates to:
  /// **'You are off it now. We are telling the sponsors who already had it.'**
  String get directoryObjectDoneBody;

  /// No description provided for @fieldsHiddenNote.
  ///
  /// In en, this message translates to:
  /// **'You are hidden from the attendee list, so these make no difference until you switch it back on.'**
  String get fieldsHiddenNote;

  /// No description provided for @setupShowMyProgram.
  ///
  /// In en, this message translates to:
  /// **'Show my program'**
  String get setupShowMyProgram;

  /// No description provided for @setupSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get setupSkip;

  /// No description provided for @toastVisible.
  ///
  /// In en, this message translates to:
  /// **'You\'re visible to attendees'**
  String get toastVisible;

  /// No description provided for @toastHidden.
  ///
  /// In en, this message translates to:
  /// **'You\'re not in the attendee list'**
  String get toastHidden;

  /// No description provided for @programTitle.
  ///
  /// In en, this message translates to:
  /// **'Program'**
  String get programTitle;

  /// No description provided for @venueMap.
  ///
  /// In en, this message translates to:
  /// **'Venue map'**
  String get venueMap;

  /// No description provided for @inbox.
  ///
  /// In en, this message translates to:
  /// **'Inbox'**
  String get inbox;

  /// No description provided for @programSearchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search sessions, speakers, rooms'**
  String get programSearchPlaceholder;

  /// No description provided for @programSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search the program'**
  String get programSearchLabel;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAll;

  /// No description provided for @filterForYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get filterForYou;

  /// No description provided for @filterMain.
  ///
  /// In en, this message translates to:
  /// **'Main'**
  String get filterMain;

  /// No description provided for @filterBreakouts.
  ///
  /// In en, this message translates to:
  /// **'Breakouts'**
  String get filterBreakouts;

  /// No description provided for @filterMasterclass.
  ///
  /// In en, this message translates to:
  /// **'Masterclass'**
  String get filterMasterclass;

  /// No description provided for @programMasterclassNote.
  ///
  /// In en, this message translates to:
  /// **'On the 1st floor, with limited seats. Book to secure your place.'**
  String get programMasterclassNote;

  /// No description provided for @programForYouNote.
  ///
  /// In en, this message translates to:
  /// **'Matched to {interests}.'**
  String programForYouNote(String interests);

  /// No description provided for @programNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No sessions match \"{query}\"'**
  String programNoMatch(String query);

  /// No description provided for @programNoMatchHint.
  ///
  /// In en, this message translates to:
  /// **'Try a speaker name, a room like Charlie, or a stage.'**
  String get programNoMatchHint;

  /// No description provided for @programEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet.'**
  String get programEmpty;

  /// No description provided for @nextInYourDay.
  ///
  /// In en, this message translates to:
  /// **'Next in your day, in {minutes} min'**
  String nextInYourDay(int minutes);

  /// No description provided for @live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get live;

  /// No description provided for @liveUntil.
  ///
  /// In en, this message translates to:
  /// **'{place}, until {time}. Q&A open'**
  String liveUntil(String place, String time);

  /// No description provided for @forYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get forYou;

  /// No description provided for @mainStage.
  ///
  /// In en, this message translates to:
  /// **'Main Stage'**
  String get mainStage;

  /// No description provided for @masterclass.
  ///
  /// In en, this message translates to:
  /// **'Masterclass'**
  String get masterclass;

  /// No description provided for @masterclassRoom.
  ///
  /// In en, this message translates to:
  /// **'Masterclass, {room}'**
  String masterclassRoom(String room);

  /// No description provided for @breakTag.
  ///
  /// In en, this message translates to:
  /// **'Break'**
  String get breakTag;

  /// No description provided for @meetingTag.
  ///
  /// In en, this message translates to:
  /// **'Meeting'**
  String get meetingTag;

  /// No description provided for @youreBooked.
  ///
  /// In en, this message translates to:
  /// **'You\'re booked'**
  String get youreBooked;

  /// No description provided for @fullWaitlistOpen.
  ///
  /// In en, this message translates to:
  /// **'Full, waitlist open'**
  String get fullWaitlistOpen;

  /// No description provided for @fullYoureWaiting.
  ///
  /// In en, this message translates to:
  /// **'Full, you\'re on the waitlist'**
  String get fullYoureWaiting;

  /// No description provided for @seatsLeftOf.
  ///
  /// In en, this message translates to:
  /// **'{left} of {capacity} seats left'**
  String seatsLeftOf(int left, int capacity);

  /// No description provided for @overlapsYourDay.
  ///
  /// In en, this message translates to:
  /// **'Overlaps your day'**
  String get overlapsYourDay;

  /// No description provided for @book.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get book;

  /// No description provided for @booked.
  ///
  /// In en, this message translates to:
  /// **'Booked'**
  String get booked;

  /// No description provided for @full.
  ///
  /// In en, this message translates to:
  /// **'Full'**
  String get full;

  /// No description provided for @waiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get waiting;

  /// No description provided for @addToMyDay.
  ///
  /// In en, this message translates to:
  /// **'Add to My day'**
  String get addToMyDay;

  /// No description provided for @removeFromMyDay.
  ///
  /// In en, this message translates to:
  /// **'Remove from My day'**
  String get removeFromMyDay;

  /// No description provided for @addToMyDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Add to My day: {title}'**
  String addToMyDayLabel(String title);

  /// No description provided for @removeFromMyDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Remove from My day: {title}'**
  String removeFromMyDayLabel(String title);

  /// No description provided for @inMyDay.
  ///
  /// In en, this message translates to:
  /// **'In My day'**
  String get inMyDay;

  /// No description provided for @programDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Sample programme. Event clock: {clock}. Change it under More.'**
  String programDemoNote(String clock);

  /// No description provided for @afterTheEvent.
  ///
  /// In en, this message translates to:
  /// **'after the event'**
  String get afterTheEvent;

  /// No description provided for @toastAddedToMyDay.
  ///
  /// In en, this message translates to:
  /// **'Added to My day'**
  String get toastAddedToMyDay;

  /// No description provided for @toastAddedOverlaps.
  ///
  /// In en, this message translates to:
  /// **'Added. Overlaps {title}'**
  String toastAddedOverlaps(String title);

  /// No description provided for @toastRemovedFromMyDay.
  ///
  /// In en, this message translates to:
  /// **'Removed from My day'**
  String get toastRemovedFromMyDay;

  /// No description provided for @toastSeatBooked.
  ///
  /// In en, this message translates to:
  /// **'Seat booked'**
  String get toastSeatBooked;

  /// No description provided for @toastSeatBookedOverlaps.
  ///
  /// In en, this message translates to:
  /// **'Seat booked. Overlaps {title}'**
  String toastSeatBookedOverlaps(String title);

  /// No description provided for @toastSeatCancelled.
  ///
  /// In en, this message translates to:
  /// **'Seat cancelled'**
  String get toastSeatCancelled;

  /// No description provided for @toastOnWaitlist.
  ///
  /// In en, this message translates to:
  /// **'You\'re on the waitlist'**
  String get toastOnWaitlist;

  /// No description provided for @toastMeetingCancelled.
  ///
  /// In en, this message translates to:
  /// **'Meeting cancelled'**
  String get toastMeetingCancelled;

  /// No description provided for @toastSessionFull.
  ///
  /// In en, this message translates to:
  /// **'Sorry, that session just filled up'**
  String get toastSessionFull;

  /// No description provided for @sessionOverlaps.
  ///
  /// In en, this message translates to:
  /// **'Overlaps'**
  String get sessionOverlaps;

  /// No description provided for @sessionWouldOverlap.
  ///
  /// In en, this message translates to:
  /// **'Would overlap'**
  String get sessionWouldOverlap;

  /// No description provided for @sessionOverlapsDetail.
  ///
  /// In en, this message translates to:
  /// **'{verb} {title} ({from}–{to}){more} in your day.'**
  String sessionOverlapsDetail(
    String verb,
    String title,
    String from,
    String to,
    String more,
  );

  /// No description provided for @andNMore.
  ///
  /// In en, this message translates to:
  /// **' and {count} more'**
  String andNMore(int count);

  /// No description provided for @yourSeatIsBooked.
  ///
  /// In en, this message translates to:
  /// **'Your seat is booked'**
  String get yourSeatIsBooked;

  /// No description provided for @seatsLeft.
  ///
  /// In en, this message translates to:
  /// **'{left, plural, =1{1 seat left} other{{left} seats left}}'**
  String seatsLeft(int left);

  /// No description provided for @bookedOfCapacity.
  ///
  /// In en, this message translates to:
  /// **'{booked} of {capacity} booked'**
  String bookedOfCapacity(int booked, int capacity);

  /// No description provided for @cancelMySeat.
  ///
  /// In en, this message translates to:
  /// **'Cancel my seat'**
  String get cancelMySeat;

  /// No description provided for @cancelFreesSeat.
  ///
  /// In en, this message translates to:
  /// **'Cancelling frees the seat for the waitlist.'**
  String get cancelFreesSeat;

  /// No description provided for @bookASeat.
  ///
  /// In en, this message translates to:
  /// **'Book a seat'**
  String get bookASeat;

  /// No description provided for @bookingAddsToMyDay.
  ///
  /// In en, this message translates to:
  /// **'Booking adds it to My day.'**
  String get bookingAddsToMyDay;

  /// No description provided for @leaveWaitlist.
  ///
  /// In en, this message translates to:
  /// **'Leave waitlist'**
  String get leaveWaitlist;

  /// No description provided for @waitlistPushNote.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send a push if a seat opens.'**
  String get waitlistPushNote;

  /// No description provided for @joinWaitlist.
  ///
  /// In en, this message translates to:
  /// **'Join waitlist'**
  String get joinWaitlist;

  /// No description provided for @peopleWaiting.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person is waiting.} other{{count} people are waiting.}}'**
  String peopleWaiting(int count);

  /// No description provided for @about.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get about;

  /// No description provided for @showOnMap.
  ///
  /// In en, this message translates to:
  /// **'Show on map'**
  String get showOnMap;

  /// No description provided for @placeMasterclass.
  ///
  /// In en, this message translates to:
  /// **'{room}, 1st floor'**
  String placeMasterclass(String room);

  /// No description provided for @placeMainStage.
  ///
  /// In en, this message translates to:
  /// **'Main Stage, Hall A'**
  String get placeMainStage;

  /// No description provided for @placeTrackStage.
  ///
  /// In en, this message translates to:
  /// **'{track} stage'**
  String placeTrackStage(String track);

  /// No description provided for @myDayTitle.
  ///
  /// In en, this message translates to:
  /// **'My day'**
  String get myDayTitle;

  /// No description provided for @myDayItemsPlanned.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing planned yet} =1{1 item planned} other{{count} items planned}}'**
  String myDayItemsPlanned(int count);

  /// No description provided for @myDayNext.
  ///
  /// In en, this message translates to:
  /// **'. Next: {title} at {time}'**
  String myDayNext(String title, String time);

  /// No description provided for @addToCalendar.
  ///
  /// In en, this message translates to:
  /// **'Add to calendar'**
  String get addToCalendar;

  /// No description provided for @addToCalendarStub.
  ///
  /// In en, this message translates to:
  /// **'In the real app this adds your day to your calendar'**
  String get addToCalendarStub;

  /// No description provided for @myDayEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing planned yet'**
  String get myDayEmptyTitle;

  /// No description provided for @myDayEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Tap the plus on any session in the program to build your day.'**
  String get myDayEmptyBody;

  /// No description provided for @openTheProgram.
  ///
  /// In en, this message translates to:
  /// **'Open the program'**
  String get openTheProgram;

  /// No description provided for @itemsOverlap.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item overlaps} other{{count} items overlap}}'**
  String itemsOverlap(int count);

  /// No description provided for @itemsOverlapHint.
  ///
  /// In en, this message translates to:
  /// **'Remove the one you\'ll skip, right in the list below.'**
  String get itemsOverlapHint;

  /// No description provided for @remindersOnNote.
  ///
  /// In en, this message translates to:
  /// **'Reminders on: we nudge you 10 min before each item.'**
  String get remindersOnNote;

  /// No description provided for @nowLabel.
  ///
  /// In en, this message translates to:
  /// **'Now {time}'**
  String nowLabel(String time);

  /// No description provided for @overlaps.
  ///
  /// In en, this message translates to:
  /// **'Overlaps'**
  String get overlaps;

  /// No description provided for @meetingWith.
  ///
  /// In en, this message translates to:
  /// **'Meeting, {where}'**
  String meetingWith(String where);

  /// No description provided for @ticketSummitPass.
  ///
  /// In en, this message translates to:
  /// **'Summit pass'**
  String get ticketSummitPass;

  /// No description provided for @ticketWorksOffline.
  ///
  /// In en, this message translates to:
  /// **'Works offline'**
  String get ticketWorksOffline;

  /// No description provided for @ticketDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get ticketDate;

  /// No description provided for @ticketDoors.
  ///
  /// In en, this message translates to:
  /// **'Doors'**
  String get ticketDoors;

  /// No description provided for @ticketShowAtEntrance.
  ///
  /// In en, this message translates to:
  /// **'Show this at the entrance. We turn up your brightness.'**
  String get ticketShowAtEntrance;

  /// No description provided for @ticketFindYourWay.
  ///
  /// In en, this message translates to:
  /// **'Find your way: venue map'**
  String get ticketFindYourWay;

  /// No description provided for @practicalInfo.
  ///
  /// In en, this message translates to:
  /// **'Practical info'**
  String get practicalInfo;

  /// No description provided for @appleWallet.
  ///
  /// In en, this message translates to:
  /// **'Apple Wallet'**
  String get appleWallet;

  /// No description provided for @walletStub.
  ///
  /// In en, this message translates to:
  /// **'Wallet pass comes with the real app'**
  String get walletStub;

  /// No description provided for @moreTitle.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTitle;

  /// No description provided for @editProfile.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get editProfile;

  /// No description provided for @addPhotoToProfile.
  ///
  /// In en, this message translates to:
  /// **'Add a photo to your profile'**
  String get addPhotoToProfile;

  /// No description provided for @shareOnLinkedIn.
  ///
  /// In en, this message translates to:
  /// **'Share on LinkedIn'**
  String get shareOnLinkedIn;

  /// No description provided for @shareOnLinkedInSub.
  ///
  /// In en, this message translates to:
  /// **'5 ready-made posts with your photo'**
  String get shareOnLinkedInSub;

  /// No description provided for @unreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String unreadCount(int count);

  /// No description provided for @allCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get allCaughtUp;

  /// No description provided for @practicalInfoSub.
  ///
  /// In en, this message translates to:
  /// **'Getting there, wifi, wardrobe'**
  String get practicalInfoSub;

  /// No description provided for @venueMapSub.
  ///
  /// In en, this message translates to:
  /// **'Stages and rooms'**
  String get venueMapSub;

  /// No description provided for @peopleIMet.
  ///
  /// In en, this message translates to:
  /// **'People I met'**
  String get peopleIMet;

  /// No description provided for @savedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} saved'**
  String savedCount(int count);

  /// No description provided for @partnersSub.
  ///
  /// In en, this message translates to:
  /// **'Sponsors and exhibitors'**
  String get partnersSub;

  /// No description provided for @rateSummit.
  ///
  /// In en, this message translates to:
  /// **'Rate Media Summit \'27'**
  String get rateSummit;

  /// No description provided for @rateSummitSub.
  ///
  /// In en, this message translates to:
  /// **'Takes 20 seconds'**
  String get rateSummitSub;

  /// No description provided for @settingsAndPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Settings and privacy'**
  String get settingsAndPrivacy;

  /// No description provided for @settingsSub.
  ///
  /// In en, this message translates to:
  /// **'Appearance, interests, visibility, reminders'**
  String get settingsSub;

  /// No description provided for @prototypeControls.
  ///
  /// In en, this message translates to:
  /// **'Prototype controls'**
  String get prototypeControls;

  /// No description provided for @eventClock.
  ///
  /// In en, this message translates to:
  /// **'Event clock'**
  String get eventClock;

  /// No description provided for @eventClockHint.
  ///
  /// In en, this message translates to:
  /// **'Jump through the day to see live rows, next-up and post-event states.'**
  String get eventClockHint;

  /// No description provided for @clockSetTo.
  ///
  /// In en, this message translates to:
  /// **'Clock set to {label}'**
  String clockSetTo(String label);

  /// No description provided for @signOutAndReset.
  ///
  /// In en, this message translates to:
  /// **'Sign out and reset'**
  String get signOutAndReset;

  /// No description provided for @designGallery.
  ///
  /// In en, this message translates to:
  /// **'Design-system gallery'**
  String get designGallery;

  /// No description provided for @appearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get appearance;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'Match phone'**
  String get themeSystem;

  /// No description provided for @interests.
  ///
  /// In en, this message translates to:
  /// **'Interests'**
  String get interests;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @sessionReminders.
  ///
  /// In en, this message translates to:
  /// **'Session reminders'**
  String get sessionReminders;

  /// No description provided for @sessionRemindersSub.
  ///
  /// In en, this message translates to:
  /// **'10 minutes before each item in My day.'**
  String get sessionRemindersSub;

  /// No description provided for @privacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy'**
  String get privacy;

  /// No description provided for @meetTitle.
  ///
  /// In en, this message translates to:
  /// **'Meet'**
  String get meetTitle;

  /// No description provided for @scanAPerson.
  ///
  /// In en, this message translates to:
  /// **'Scan a person'**
  String get scanAPerson;

  /// No description provided for @speakerToBeAnnounced.
  ///
  /// In en, this message translates to:
  /// **'Speaker to be announced'**
  String get speakerToBeAnnounced;

  /// No description provided for @galleryTitle.
  ///
  /// In en, this message translates to:
  /// **'Design gallery'**
  String get galleryTitle;

  /// No description provided for @onboardScanPrimary.
  ///
  /// In en, this message translates to:
  /// **'Scan ticket confirmation'**
  String get onboardScanPrimary;

  /// No description provided for @onboardScanHint.
  ///
  /// In en, this message translates to:
  /// **'Point the camera at the QR code on your ticket confirmation.'**
  String get onboardScanHint;

  /// No description provided for @onboardFindByEmail.
  ///
  /// In en, this message translates to:
  /// **'Find my ticket by email'**
  String get onboardFindByEmail;

  /// No description provided for @onboardEmailIntro.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send a 6-digit code to the email you bought your ticket with.'**
  String get onboardEmailIntro;

  /// No description provided for @onboardSendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get onboardSendCode;

  /// No description provided for @onboardSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get onboardSending;

  /// No description provided for @onboardCodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your code'**
  String get onboardCodeTitle;

  /// No description provided for @onboardCodeIntro.
  ///
  /// In en, this message translates to:
  /// **'We sent a 6-digit code to {email}. It expires in 10 minutes.'**
  String onboardCodeIntro(String email);

  /// No description provided for @onboardCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'6-digit code'**
  String get onboardCodeLabel;

  /// No description provided for @onboardVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get onboardVerify;

  /// No description provided for @onboardVerifying.
  ///
  /// In en, this message translates to:
  /// **'Checking…'**
  String get onboardVerifying;

  /// No description provided for @onboardResend.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get onboardResend;

  /// No description provided for @onboardResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {seconds} s'**
  String onboardResendIn(int seconds);

  /// No description provided for @onboardCodeResent.
  ///
  /// In en, this message translates to:
  /// **'We sent a new code'**
  String get onboardCodeResent;

  /// No description provided for @onboardUseDifferentEmail.
  ///
  /// In en, this message translates to:
  /// **'Use a different email'**
  String get onboardUseDifferentEmail;

  /// No description provided for @onboardErrorInvalidCode.
  ///
  /// In en, this message translates to:
  /// **'That code is not right. Check the email and try again.'**
  String get onboardErrorInvalidCode;

  /// No description provided for @onboardErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Request a new code.'**
  String get onboardErrorRateLimited;

  /// No description provided for @onboardErrorTicketNotFound.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find a ticket for that confirmation. Try the email you bought it with.'**
  String get onboardErrorTicketNotFound;

  /// No description provided for @onboardErrorRebind.
  ///
  /// In en, this message translates to:
  /// **'This ticket is already in use on another phone. We sent a code to {email}. Enter that email to continue.'**
  String onboardErrorRebind(String email);

  /// No description provided for @onboardErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'No connection. Check your internet and try again.'**
  String get onboardErrorNetwork;

  /// No description provided for @onboardErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get onboardErrorGeneric;

  /// No description provided for @onboardDevNote.
  ///
  /// In en, this message translates to:
  /// **'Development build: any email works, the code is {code}.'**
  String onboardDevNote(String code);

  /// No description provided for @scanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan your ticket confirmation'**
  String get scanTitle;

  /// No description provided for @scanHint.
  ///
  /// In en, this message translates to:
  /// **'Hold the QR code from your confirmation email or PDF inside the frame.'**
  String get scanHint;

  /// No description provided for @scanCameraDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Camera access is off'**
  String get scanCameraDeniedTitle;

  /// No description provided for @scanCameraDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'Allow the camera in Settings to scan your ticket, or find it by email instead.'**
  String get scanCameraDeniedBody;

  /// No description provided for @scanOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get scanOpenSettings;

  /// No description provided for @scanCameraUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No camera available on this device. Find your ticket by email instead.'**
  String get scanCameraUnavailable;

  /// No description provided for @scanTorch.
  ///
  /// In en, this message translates to:
  /// **'Torch'**
  String get scanTorch;

  /// No description provided for @toastSignedInElsewhere.
  ///
  /// In en, this message translates to:
  /// **'Signed in on another device'**
  String get toastSignedInElsewhere;

  /// No description provided for @toastSessionEnded.
  ///
  /// In en, this message translates to:
  /// **'Your session ended. Find your ticket again to continue.'**
  String get toastSessionEnded;

  /// No description provided for @toastSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your changes. We\'ll keep what\'s on your phone.'**
  String get toastSaveFailed;

  /// No description provided for @toastWaitlistedInstead.
  ///
  /// In en, this message translates to:
  /// **'That seat just went. You\'re on the waitlist.'**
  String get toastWaitlistedInstead;

  /// No description provided for @toastBookingClosed.
  ///
  /// In en, this message translates to:
  /// **'Booking for this session has closed'**
  String get toastBookingClosed;

  /// No description provided for @offlineCachedProgramme.
  ///
  /// In en, this message translates to:
  /// **'Offline, showing cached programme'**
  String get offlineCachedProgramme;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageDanish.
  ///
  /// In en, this message translates to:
  /// **'Dansk'**
  String get languageDanish;

  /// No description provided for @sharedWith.
  ///
  /// In en, this message translates to:
  /// **'Shared with'**
  String get sharedWith;

  /// No description provided for @sharedWithEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stands have your details yet. Scans at partner stands appear here.'**
  String get sharedWithEmpty;

  /// No description provided for @sharedWithNote.
  ///
  /// In en, this message translates to:
  /// **'A stand gets your details only when you say yes to that stand, in the app. Saying yes cannot be undone afterwards — exhibitors handle your details under their own privacy policy.'**
  String get sharedWithNote;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get deleteAccount;

  /// No description provided for @deleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete your account?'**
  String get deleteAccountTitle;

  /// No description provided for @exportMyData.
  ///
  /// In en, this message translates to:
  /// **'Download my data'**
  String get exportMyData;

  /// No description provided for @exportMyDataSub.
  ///
  /// In en, this message translates to:
  /// **'Everything the app holds about you, as a file you can keep.'**
  String get exportMyDataSub;

  /// No description provided for @exportMyDataSubject.
  ///
  /// In en, this message translates to:
  /// **'My Media Summit \'27 data'**
  String get exportMyDataSubject;

  /// No description provided for @exportMyDataFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not build the file. Try again when you are online.'**
  String get exportMyDataFailed;

  /// No description provided for @deleteAccountBody.
  ///
  /// In en, this message translates to:
  /// **'Your profile, agenda, meetings and messages are removed from the app right away and erased within 30 days. Your ticket stays valid.'**
  String get deleteAccountBody;

  /// No description provided for @deleteAccountConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete account'**
  String get deleteAccountConfirm;

  /// No description provided for @deleteAccountDone.
  ///
  /// In en, this message translates to:
  /// **'Your account has been deleted'**
  String get deleteAccountDone;

  /// No description provided for @deleteAccountFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t delete your account. Try again later.'**
  String get deleteAccountFailed;

  /// No description provided for @versionFooter.
  ///
  /// In en, this message translates to:
  /// **'Media Summit \'27 app {version} ({build})'**
  String versionFooter(String version, String build);

  /// No description provided for @waitlistClosed.
  ///
  /// In en, this message translates to:
  /// **'The waitlist is closed for this session'**
  String get waitlistClosed;

  /// No description provided for @calendarShared.
  ///
  /// In en, this message translates to:
  /// **'Your day is ready to add to your calendar'**
  String get calendarShared;

  /// No description provided for @calendarEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add something to My day first'**
  String get calendarEmpty;

  /// No description provided for @icsTitle.
  ///
  /// In en, this message translates to:
  /// **'Media Summit \'27'**
  String get icsTitle;

  /// No description provided for @kitCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Tell your network you\'re going'**
  String get kitCardTitle;

  /// No description provided for @kitCardSub.
  ///
  /// In en, this message translates to:
  /// **'5 LinkedIn posts with your photo, ready to share'**
  String get kitCardSub;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @rateCardTitle.
  ///
  /// In en, this message translates to:
  /// **'How was \"{title}\"?'**
  String rateCardTitle(String title);

  /// No description provided for @rateCardMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 session to rate. } other{{count} sessions to rate. }}'**
  String rateCardMore(int count);

  /// No description provided for @ticketNumberPending.
  ///
  /// In en, this message translates to:
  /// **'Ticket number arrives with your pass'**
  String get ticketNumberPending;

  /// No description provided for @reminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Starting in {minutes} min: {title}'**
  String reminderTitle(int minutes, String title);

  /// No description provided for @reminderChannelName.
  ///
  /// In en, this message translates to:
  /// **'Session reminders'**
  String get reminderChannelName;

  /// No description provided for @reminderChannelDescription.
  ///
  /// In en, this message translates to:
  /// **'10 minutes before each item in My day'**
  String get reminderChannelDescription;

  /// No description provided for @reminderInboxTitle.
  ///
  /// In en, this message translates to:
  /// **'Starting soon'**
  String get reminderInboxTitle;

  /// No description provided for @signedInElsewhere.
  ///
  /// In en, this message translates to:
  /// **'Signed in on another device'**
  String get signedInElsewhere;

  /// No description provided for @pushChannelMeetingsName.
  ///
  /// In en, this message translates to:
  /// **'Meetings'**
  String get pushChannelMeetingsName;

  /// No description provided for @pushChannelMeetingsDescription.
  ///
  /// In en, this message translates to:
  /// **'Meeting requests, replies and changes'**
  String get pushChannelMeetingsDescription;

  /// No description provided for @pushChannelChatName.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get pushChannelChatName;

  /// No description provided for @pushChannelChatDescription.
  ///
  /// In en, this message translates to:
  /// **'Messages from people you meet'**
  String get pushChannelChatDescription;

  /// No description provided for @pushChannelBroadcastsName.
  ///
  /// In en, this message translates to:
  /// **'Organiser updates'**
  String get pushChannelBroadcastsName;

  /// No description provided for @pushChannelBroadcastsDescription.
  ///
  /// In en, this message translates to:
  /// **'Programme changes and announcements from the organisers'**
  String get pushChannelBroadcastsDescription;

  /// No description provided for @pushChannelSponsoredName.
  ///
  /// In en, this message translates to:
  /// **'Partner messages'**
  String get pushChannelSponsoredName;

  /// No description provided for @pushChannelSponsoredDescription.
  ///
  /// In en, this message translates to:
  /// **'Occasional messages from event partners'**
  String get pushChannelSponsoredDescription;

  /// No description provided for @pushChannelRatingPromptsName.
  ///
  /// In en, this message translates to:
  /// **'Rating prompts'**
  String get pushChannelRatingPromptsName;

  /// No description provided for @pushChannelRatingPromptsDescription.
  ///
  /// In en, this message translates to:
  /// **'Rate a session after it ends'**
  String get pushChannelRatingPromptsDescription;

  /// No description provided for @pushChannelSystemName.
  ///
  /// In en, this message translates to:
  /// **'Account and system'**
  String get pushChannelSystemName;

  /// No description provided for @pushChannelSystemDescription.
  ///
  /// In en, this message translates to:
  /// **'Sign-in, ticket and service notices'**
  String get pushChannelSystemDescription;

  /// No description provided for @inboxEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing here yet'**
  String get inboxEmpty;

  /// No description provided for @inboxEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Reminders, seat updates and messages from the organisers land here.'**
  String get inboxEmptyBody;

  /// No description provided for @markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get markAllRead;

  /// No description provided for @kitIntro.
  ///
  /// In en, this message translates to:
  /// **'Five ready-made images with your photo, each with a post text you can edit. Save the image, copy the text, and post it on LinkedIn.'**
  String get kitIntro;

  /// No description provided for @kitAddPhotoFirst.
  ///
  /// In en, this message translates to:
  /// **'Add your photo first'**
  String get kitAddPhotoFirst;

  /// No description provided for @kitAddPhotoFirstSub.
  ///
  /// In en, this message translates to:
  /// **'The images look much better with your face on them'**
  String get kitAddPhotoFirstSub;

  /// No description provided for @kitLangEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get kitLangEnglish;

  /// No description provided for @kitLangDanish.
  ///
  /// In en, this message translates to:
  /// **'Dansk'**
  String get kitLangDanish;

  /// No description provided for @kitCreating.
  ///
  /// In en, this message translates to:
  /// **'Creating image…'**
  String get kitCreating;

  /// No description provided for @kitRenderFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create this image'**
  String get kitRenderFailed;

  /// No description provided for @kitSaveImage.
  ///
  /// In en, this message translates to:
  /// **'Save image'**
  String get kitSaveImage;

  /// No description provided for @kitSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get kitSaving;

  /// No description provided for @kitCopyText.
  ///
  /// In en, this message translates to:
  /// **'Copy text'**
  String get kitCopyText;

  /// No description provided for @kitWriteWithAi.
  ///
  /// In en, this message translates to:
  /// **'Write a personal version with AI'**
  String get kitWriteWithAi;

  /// No description provided for @kitAiStub.
  ///
  /// In en, this message translates to:
  /// **'AI suggestions arrive in a later phase'**
  String get kitAiStub;

  /// No description provided for @kitImageSaved.
  ///
  /// In en, this message translates to:
  /// **'Image saved to your photos'**
  String get kitImageSaved;

  /// No description provided for @kitSaveDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow photo access in Settings to save images'**
  String get kitSaveDenied;

  /// No description provided for @kitSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the image'**
  String get kitSaveFailed;

  /// No description provided for @kitTextCopied.
  ///
  /// In en, this message translates to:
  /// **'Text copied'**
  String get kitTextCopied;

  /// No description provided for @kitFooterNote.
  ///
  /// In en, this message translates to:
  /// **'On LinkedIn: start a post, add the image, paste the text. Images are 1200 × 627, LinkedIn\'s recommended size.'**
  String get kitFooterNote;

  /// No description provided for @kitNoTemplates.
  ///
  /// In en, this message translates to:
  /// **'The share kit is on its way. Check back when you\'re online.'**
  String get kitNoTemplates;

  /// No description provided for @kitImageLabel.
  ///
  /// In en, this message translates to:
  /// **'LinkedIn image {n}: {label}'**
  String kitImageLabel(int n, String label);

  /// No description provided for @kitPostLabel.
  ///
  /// In en, this message translates to:
  /// **'Post text {n}'**
  String kitPostLabel(int n);

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get profileTitle;

  /// No description provided for @profilePhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Upload a profile photo'**
  String get profilePhotoLabel;

  /// No description provided for @profileTapToChange.
  ///
  /// In en, this message translates to:
  /// **'Tap the photo to change it'**
  String get profileTapToChange;

  /// No description provided for @profileAddPhotoHint.
  ///
  /// In en, this message translates to:
  /// **'Add a photo so people recognise you'**
  String get profileAddPhotoHint;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get profileName;

  /// No description provided for @profileTitleField.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get profileTitleField;

  /// No description provided for @profileTitlePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'e.g. Head of Media'**
  String get profileTitlePlaceholder;

  /// No description provided for @profileCompany.
  ///
  /// In en, this message translates to:
  /// **'Company'**
  String get profileCompany;

  /// No description provided for @profileNote.
  ///
  /// In en, this message translates to:
  /// **'Name and company come from your ticket. This is what other attendees see.'**
  String get profileNote;

  /// No description provided for @photoSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile photo'**
  String get photoSheetTitle;

  /// No description provided for @photoTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get photoTakePhoto;

  /// No description provided for @photoChooseLibrary.
  ///
  /// In en, this message translates to:
  /// **'Choose from library'**
  String get photoChooseLibrary;

  /// No description provided for @photoSample.
  ///
  /// In en, this message translates to:
  /// **'Use a sample photo (dev)'**
  String get photoSample;

  /// No description provided for @photoRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get photoRemove;

  /// No description provided for @photoCropTitle.
  ///
  /// In en, this message translates to:
  /// **'Crop your photo'**
  String get photoCropTitle;

  /// No description provided for @photoUse.
  ///
  /// In en, this message translates to:
  /// **'Use photo'**
  String get photoUse;

  /// No description provided for @photoCropping.
  ///
  /// In en, this message translates to:
  /// **'Cropping…'**
  String get photoCropping;

  /// No description provided for @photoUpdated.
  ///
  /// In en, this message translates to:
  /// **'Photo updated'**
  String get photoUpdated;

  /// No description provided for @photoRemoved.
  ///
  /// In en, this message translates to:
  /// **'Photo removed'**
  String get photoRemoved;

  /// No description provided for @photoUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t upload your photo. Try again.'**
  String get photoUploadFailed;

  /// No description provided for @photoPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow camera or photo access in Settings to add a photo.'**
  String get photoPermissionDenied;

  /// No description provided for @photoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open that picture'**
  String get photoUnavailable;

  /// No description provided for @venueTitle.
  ///
  /// In en, this message translates to:
  /// **'Venue'**
  String get venueTitle;

  /// No description provided for @mapNoFloors.
  ///
  /// In en, this message translates to:
  /// **'The venue map arrives with the final floor plan.'**
  String get mapNoFloors;

  /// No description provided for @mapFloorLabel.
  ///
  /// In en, this message translates to:
  /// **'Floor plan: {floor}'**
  String mapFloorLabel(String floor);

  /// No description provided for @infoDoorsAndStart.
  ///
  /// In en, this message translates to:
  /// **'Doors open {doors}. Programme starts {start}.'**
  String infoDoorsAndStart(String doors, String start);

  /// No description provided for @infoDoorsOnly.
  ///
  /// In en, this message translates to:
  /// **'Doors open {doors}.'**
  String infoDoorsOnly(String doors);

  /// No description provided for @infoEmpty.
  ///
  /// In en, this message translates to:
  /// **'Practical info arrives closer to the day.'**
  String get infoEmpty;

  /// No description provided for @partnersEmpty.
  ///
  /// In en, this message translates to:
  /// **'Partners are announced as contracts sign.'**
  String get partnersEmpty;

  /// No description provided for @partnerVisitWebsite.
  ///
  /// In en, this message translates to:
  /// **'Visit website'**
  String get partnerVisitWebsite;

  /// No description provided for @partnerStand.
  ///
  /// In en, this message translates to:
  /// **'Stand {stand}'**
  String partnerStand(String stand);

  /// No description provided for @rateSummitThanks.
  ///
  /// In en, this message translates to:
  /// **'Thanks, you gave {score}/10'**
  String rateSummitThanks(int score);

  /// No description provided for @rateSummitOneMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You rated 1 session. One last question} other{You rated {count} sessions. One last question}}'**
  String rateSummitOneMore(int count);

  /// No description provided for @meetSearchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search name or company'**
  String get meetSearchPlaceholder;

  /// No description provided for @meetSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search attendees'**
  String get meetSearchLabel;

  /// No description provided for @hiddenWarning.
  ///
  /// In en, this message translates to:
  /// **'The organisers have taken you out of the attendee list. Ask at the help desk if that is wrong.'**
  String get hiddenWarning;

  /// No description provided for @suggestedForYou.
  ///
  /// In en, this message translates to:
  /// **'Suggested for you'**
  String get suggestedForYou;

  /// No description provided for @savedContacts.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 saved contact} other{{count} saved contacts}}'**
  String savedContacts(int count);

  /// No description provided for @speaker.
  ///
  /// In en, this message translates to:
  /// **'Speaker'**
  String get speaker;

  /// No description provided for @request.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get request;

  /// No description provided for @wantsToMeet.
  ///
  /// In en, this message translates to:
  /// **'Wants to meet'**
  String get wantsToMeet;

  /// No description provided for @requested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get requested;

  /// No description provided for @met.
  ///
  /// In en, this message translates to:
  /// **'Met'**
  String get met;

  /// No description provided for @meetNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No one matches \"{query}\".'**
  String meetNoMatch(String query);

  /// No description provided for @groupEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get groupEveryone;

  /// No description provided for @meetEmpty.
  ///
  /// In en, this message translates to:
  /// **'The attendee list arrives once you\'re online.'**
  String get meetEmpty;

  /// No description provided for @requestAMeeting.
  ///
  /// In en, this message translates to:
  /// **'Request a meeting'**
  String get requestAMeeting;

  /// No description provided for @meetingConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Meeting confirmed'**
  String get meetingConfirmed;

  /// No description provided for @message.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get message;

  /// No description provided for @cancelMeeting.
  ///
  /// In en, this message translates to:
  /// **'Cancel meeting'**
  String get cancelMeeting;

  /// No description provided for @wantsToMeetNamed.
  ///
  /// In en, this message translates to:
  /// **'{firstName} wants to meet'**
  String wantsToMeetNamed(String firstName);

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get accept;

  /// No description provided for @otherTime.
  ///
  /// In en, this message translates to:
  /// **'Other time'**
  String get otherTime;

  /// No description provided for @meetingAcceptSharesEmail.
  ///
  /// In en, this message translates to:
  /// **'Accepting gives them your email address.'**
  String get meetingAcceptSharesEmail;

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @requestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get requestSent;

  /// No description provided for @requestSentBody.
  ///
  /// In en, this message translates to:
  /// **'{time}, {place}. Waiting for {firstName} to reply.'**
  String requestSentBody(String time, String place, String firstName);

  /// No description provided for @inPeopleIMetSince.
  ///
  /// In en, this message translates to:
  /// **'In People I met since {at}'**
  String inPeopleIMetSince(String at);

  /// No description provided for @saveToPeopleIMet.
  ///
  /// In en, this message translates to:
  /// **'Save to People I met'**
  String get saveToPeopleIMet;

  /// No description provided for @toastSavedToPeopleIMet.
  ///
  /// In en, this message translates to:
  /// **'Saved to People I met'**
  String get toastSavedToPeopleIMet;

  /// No description provided for @toastSavedNamed.
  ///
  /// In en, this message translates to:
  /// **'Saved {name} to People I met'**
  String toastSavedNamed(String name);

  /// No description provided for @toastContactRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from People I met'**
  String get toastContactRemoved;

  /// No description provided for @toastMeetingConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Meeting confirmed. Added to My day'**
  String get toastMeetingConfirmed;

  /// No description provided for @toastDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get toastDeclined;

  /// No description provided for @toastRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent to {firstName}'**
  String toastRequestSent(String firstName);

  /// No description provided for @toastPairHasOpenMeeting.
  ///
  /// In en, this message translates to:
  /// **'You already have a meeting with {firstName}'**
  String toastPairHasOpenMeeting(String firstName);

  /// No description provided for @toastTableUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No table left there at that time. Pick another place or time.'**
  String get toastTableUnavailable;

  /// No description provided for @toastSlotUnavailable.
  ///
  /// In en, this message translates to:
  /// **'That time is no longer available.'**
  String get toastSlotUnavailable;

  /// No description provided for @toastRequestFailed.
  ///
  /// In en, this message translates to:
  /// **'The request could not be sent'**
  String get toastRequestFailed;

  /// No description provided for @toastChatNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Chat opens once the meeting is accepted'**
  String get toastChatNotAllowed;

  /// No description provided for @pickATime.
  ///
  /// In en, this message translates to:
  /// **'Pick a time'**
  String get pickATime;

  /// No description provided for @slotYouBusy.
  ///
  /// In en, this message translates to:
  /// **'{time}, you are busy'**
  String slotYouBusy(String time);

  /// No description provided for @slotThemBusy.
  ///
  /// In en, this message translates to:
  /// **'{time}, they are busy'**
  String slotThemBusy(String time);

  /// No description provided for @slotBothFree.
  ///
  /// In en, this message translates to:
  /// **'{time}, you are both free'**
  String slotBothFree(String time);

  /// No description provided for @customTimeLabel.
  ///
  /// In en, this message translates to:
  /// **'Type a time between {from} and {to}'**
  String customTimeLabel(String from, String to);

  /// No description provided for @slotsHint.
  ///
  /// In en, this message translates to:
  /// **'Times when you\'re both free. Struck-out times clash with your day or {firstName}\'s.'**
  String slotsHint(String firstName);

  /// No description provided for @warnOutsideWindow.
  ///
  /// In en, this message translates to:
  /// **'Pick a time between {from} and {to}.'**
  String warnOutsideWindow(String from, String to);

  /// No description provided for @warnOffStep.
  ///
  /// In en, this message translates to:
  /// **'Times go in {step}-minute steps.'**
  String warnOffStep(int step);

  /// No description provided for @warnOverlapsDay.
  ///
  /// In en, this message translates to:
  /// **'Overlaps \"{title}\" ({start}–{end}) in your day. You can still send it.'**
  String warnOverlapsDay(String title, String start, String end);

  /// No description provided for @warnTheyLookBusy.
  ///
  /// In en, this message translates to:
  /// **'{firstName} looks busy then. You can still send it.'**
  String warnTheyLookBusy(String firstName);

  /// No description provided for @chooseATimeFirst.
  ///
  /// In en, this message translates to:
  /// **'Choose a time first.'**
  String get chooseATimeFirst;

  /// No description provided for @where.
  ///
  /// In en, this message translates to:
  /// **'Where'**
  String get where;

  /// No description provided for @tablesFree.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 table free} other{{count} tables free}}'**
  String tablesFree(int count);

  /// No description provided for @fullLabel.
  ///
  /// In en, this message translates to:
  /// **'full'**
  String get fullLabel;

  /// No description provided for @tablesHeldNote.
  ///
  /// In en, this message translates to:
  /// **'Tables are held for 30 minutes once the meeting is accepted.'**
  String get tablesHeldNote;

  /// No description provided for @noteLabel.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get noteLabel;

  /// No description provided for @optional.
  ///
  /// In en, this message translates to:
  /// **'optional'**
  String get optional;

  /// No description provided for @notePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'What would you like to talk about?'**
  String get notePlaceholder;

  /// No description provided for @sendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get sendRequest;

  /// No description provided for @noMeeting.
  ///
  /// In en, this message translates to:
  /// **'No meeting'**
  String get noMeeting;

  /// No description provided for @chatEmpty.
  ///
  /// In en, this message translates to:
  /// **'Say hi, or let {firstName} know where you are.'**
  String chatEmpty(String firstName);

  /// No description provided for @send.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get send;

  /// No description provided for @exchangeContacts.
  ///
  /// In en, this message translates to:
  /// **'Exchange contacts'**
  String get exchangeContacts;

  /// No description provided for @exchangeContactsSub.
  ///
  /// In en, this message translates to:
  /// **'Scan their code, or let them scan yours'**
  String get exchangeContactsSub;

  /// No description provided for @scanTab.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get scanTab;

  /// No description provided for @myCodeTab.
  ///
  /// In en, this message translates to:
  /// **'My code'**
  String get myCodeTab;

  /// No description provided for @pointAtContactCode.
  ///
  /// In en, this message translates to:
  /// **'Point at a contact code'**
  String get pointAtContactCode;

  /// No description provided for @simulateScanLabel.
  ///
  /// In en, this message translates to:
  /// **'Prototype: tap to simulate a scan'**
  String get simulateScanLabel;

  /// No description provided for @metEveryoneSample.
  ///
  /// In en, this message translates to:
  /// **'You have met everyone in the sample list.'**
  String get metEveryoneSample;

  /// No description provided for @myCodeShares.
  ///
  /// In en, this message translates to:
  /// **'{company}. Shares your name, title, company and email.'**
  String myCodeShares(String company);

  /// No description provided for @myCodeSharesNoCompany.
  ///
  /// In en, this message translates to:
  /// **'Shares your name, title, company and email.'**
  String get myCodeSharesNoCompany;

  /// No description provided for @myCodePending.
  ///
  /// In en, this message translates to:
  /// **'Your code arrives once you\'re online.'**
  String get myCodePending;

  /// No description provided for @scanUnknownCode.
  ///
  /// In en, this message translates to:
  /// **'That code doesn\'t belong to an attendee'**
  String get scanUnknownCode;

  /// No description provided for @scanOwnCode.
  ///
  /// In en, this message translates to:
  /// **'That\'s your own code'**
  String get scanOwnCode;

  /// No description provided for @scanFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the contact. Try again.'**
  String get scanFailed;

  /// No description provided for @scanNotAContactCode.
  ///
  /// In en, this message translates to:
  /// **'That\'s not a contact code'**
  String get scanNotAContactCode;

  /// No description provided for @noOneYet.
  ///
  /// In en, this message translates to:
  /// **'No one yet'**
  String get noOneYet;

  /// No description provided for @noOneYetBody.
  ///
  /// In en, this message translates to:
  /// **'Scan someone\'s contact code to save them here. Faster than swapping cards.'**
  String get noOneYetBody;

  /// No description provided for @exportAllToContacts.
  ///
  /// In en, this message translates to:
  /// **'Export all to contacts'**
  String get exportAllToContacts;

  /// No description provided for @metAt.
  ///
  /// In en, this message translates to:
  /// **'Met at {time}'**
  String metAt(String time);

  /// No description provided for @metAtTheSummit.
  ///
  /// In en, this message translates to:
  /// **'Met at the summit'**
  String get metAtTheSummit;

  /// No description provided for @theSummit.
  ///
  /// In en, this message translates to:
  /// **'the summit'**
  String get theSummit;

  /// No description provided for @meetButton.
  ///
  /// In en, this message translates to:
  /// **'Meet'**
  String get meetButton;

  /// No description provided for @vcardTitle.
  ///
  /// In en, this message translates to:
  /// **'Media Summit \'27 contacts'**
  String get vcardTitle;

  /// No description provided for @vcardEmpty.
  ///
  /// In en, this message translates to:
  /// **'No contacts to export yet'**
  String get vcardEmpty;

  /// No description provided for @sponsoredBy.
  ///
  /// In en, this message translates to:
  /// **'Sponsored by {name}'**
  String sponsoredBy(String name);

  /// No description provided for @yesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get yesterday;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'now'**
  String get justNow;

  /// No description provided for @personNotFound.
  ///
  /// In en, this message translates to:
  /// **'This profile is hidden or no longer available.'**
  String get personNotFound;

  /// No description provided for @rateHowWasIt.
  ///
  /// In en, this message translates to:
  /// **'How was it?'**
  String get rateHowWasIt;

  /// No description provided for @rateRatingLabel.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get rateRatingLabel;

  /// No description provided for @rateNStars.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 star} other{{count} stars}}'**
  String rateNStars(int count);

  /// No description provided for @rateTapAStar.
  ///
  /// In en, this message translates to:
  /// **'Tap a star'**
  String get rateTapAStar;

  /// No description provided for @rateStar1.
  ///
  /// In en, this message translates to:
  /// **'Not for me'**
  String get rateStar1;

  /// No description provided for @rateStar2.
  ///
  /// In en, this message translates to:
  /// **'Below expectations'**
  String get rateStar2;

  /// No description provided for @rateStar3.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get rateStar3;

  /// No description provided for @rateStar4.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get rateStar4;

  /// No description provided for @rateStar5.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get rateStar5;

  /// No description provided for @rateWhatStoodOut.
  ///
  /// In en, this message translates to:
  /// **'What stood out?'**
  String get rateWhatStoodOut;

  /// No description provided for @rateFeedbackTo.
  ///
  /// In en, this message translates to:
  /// **'Feedback to {who}'**
  String rateFeedbackTo(String who);

  /// No description provided for @rateFeedbackPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'What worked, and what would make it even better?'**
  String get rateFeedbackPlaceholder;

  /// No description provided for @rateSendAnonymously.
  ///
  /// In en, this message translates to:
  /// **'Send anonymously'**
  String get rateSendAnonymously;

  /// No description provided for @rateWontSeeYourName.
  ///
  /// In en, this message translates to:
  /// **'Neither {name} nor the organisers see your name.'**
  String rateWontSeeYourName(String name);

  /// No description provided for @rateTheyWontSeeYourName.
  ///
  /// In en, this message translates to:
  /// **'Neither they nor the organisers see your name.'**
  String get rateTheyWontSeeYourName;

  /// No description provided for @rateReportNote.
  ///
  /// In en, this message translates to:
  /// **'Speakers get feedback in a report after the event. The organisers screen out anything abusive.'**
  String get rateReportNote;

  /// No description provided for @ratePickStarFirst.
  ///
  /// In en, this message translates to:
  /// **'Pick a star rating first.'**
  String get ratePickStarFirst;

  /// No description provided for @rateSend.
  ///
  /// In en, this message translates to:
  /// **'Send rating'**
  String get rateSend;

  /// No description provided for @rateUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update rating'**
  String get rateUpdate;

  /// No description provided for @rateTheSpeaker.
  ///
  /// In en, this message translates to:
  /// **'the speaker'**
  String get rateTheSpeaker;

  /// No description provided for @rateTheSpeakers.
  ///
  /// In en, this message translates to:
  /// **'the speakers'**
  String get rateTheSpeakers;

  /// No description provided for @rateThePanel.
  ///
  /// In en, this message translates to:
  /// **'the panel'**
  String get rateThePanel;

  /// No description provided for @rateTheHosts.
  ///
  /// In en, this message translates to:
  /// **'the hosts'**
  String get rateTheHosts;

  /// No description provided for @rateYourRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get rateYourRating;

  /// No description provided for @rateYourRatingEdit.
  ///
  /// In en, this message translates to:
  /// **'Your rating, edit'**
  String get rateYourRatingEdit;

  /// No description provided for @rateEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get rateEdit;

  /// No description provided for @rateButton.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get rateButton;

  /// No description provided for @rateCta.
  ///
  /// In en, this message translates to:
  /// **'Rate it and give {who} feedback'**
  String rateCta(String who);

  /// No description provided for @rateSentTo.
  ///
  /// In en, this message translates to:
  /// **'Sent to {who} after the event'**
  String rateSentTo(String who);

  /// No description provided for @rateSentToAnonymously.
  ///
  /// In en, this message translates to:
  /// **'Sent to {who} anonymously after the event'**
  String rateSentToAnonymously(String who);

  /// No description provided for @rateSending.
  ///
  /// In en, this message translates to:
  /// **'Sending…'**
  String get rateSending;

  /// No description provided for @rateCardSubNamed.
  ///
  /// In en, this message translates to:
  /// **'Rate it and send {who} feedback'**
  String rateCardSubNamed(String who);

  /// No description provided for @ratePromptTitle.
  ///
  /// In en, this message translates to:
  /// **'How was {title}?'**
  String ratePromptTitle(String title);

  /// No description provided for @ratePromptBody.
  ///
  /// In en, this message translates to:
  /// **'Rate it and send {who} feedback. Takes 10 seconds.'**
  String ratePromptBody(String who);

  /// No description provided for @toastThanksMoreToRate.
  ///
  /// In en, this message translates to:
  /// **'Thanks! {count} more to rate'**
  String toastThanksMoreToRate(int count);

  /// No description provided for @toastThanksForFeedback.
  ///
  /// In en, this message translates to:
  /// **'Thanks for the feedback'**
  String get toastThanksForFeedback;

  /// No description provided for @toastRatingNotInAgenda.
  ///
  /// In en, this message translates to:
  /// **'Only sessions in your day can be rated'**
  String get toastRatingNotInAgenda;

  /// No description provided for @toastRatingWindowClosed.
  ///
  /// In en, this message translates to:
  /// **'Ratings are closed for this session'**
  String get toastRatingWindowClosed;

  /// No description provided for @myDayToRate.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 to rate.} other{{count} to rate.}}'**
  String myDayToRate(int count);

  /// No description provided for @myDayToRateSub.
  ///
  /// In en, this message translates to:
  /// **'Your feedback goes to the speakers.'**
  String get myDayToRateSub;

  /// No description provided for @livePoll.
  ///
  /// In en, this message translates to:
  /// **'Live poll'**
  String get livePoll;

  /// No description provided for @pollVoteToSee.
  ///
  /// In en, this message translates to:
  /// **'Vote to see results.'**
  String get pollVoteToSee;

  /// No description provided for @pollVotesLed.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 vote. Results show on the LED wall.} other{{count} votes. Results show on the LED wall.}}'**
  String pollVotesLed(int count);

  /// No description provided for @pollClosed.
  ///
  /// In en, this message translates to:
  /// **'The poll is closed.'**
  String get pollClosed;

  /// No description provided for @qaTitle.
  ///
  /// In en, this message translates to:
  /// **'Q&A'**
  String get qaTitle;

  /// No description provided for @qaQuestionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 question} other{{count} questions}}'**
  String qaQuestionCount(int count);

  /// No description provided for @qaYourQuestion.
  ///
  /// In en, this message translates to:
  /// **'Your question'**
  String get qaYourQuestion;

  /// No description provided for @qaSendQuestion.
  ///
  /// In en, this message translates to:
  /// **'Send question'**
  String get qaSendQuestion;

  /// No description provided for @qaAskAQuestion.
  ///
  /// In en, this message translates to:
  /// **'Ask a question'**
  String get qaAskAQuestion;

  /// No description provided for @npsNotAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Your answer is not anonymous — the organisers can see it is from you.'**
  String get npsNotAnonymous;

  /// No description provided for @qaNotAnonymous.
  ///
  /// In en, this message translates to:
  /// **'The room sees the question, not your name. The organisers can see who asked.'**
  String get qaNotAnonymous;

  /// No description provided for @qaAskNamed.
  ///
  /// In en, this message translates to:
  /// **'Ask {name} a question'**
  String qaAskNamed(String name);

  /// No description provided for @qaUpvote.
  ///
  /// In en, this message translates to:
  /// **'Upvote'**
  String get qaUpvote;

  /// No description provided for @qaYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get qaYou;

  /// No description provided for @qaAnonymous.
  ///
  /// In en, this message translates to:
  /// **'Anonymous'**
  String get qaAnonymous;

  /// No description provided for @qaAnswered.
  ///
  /// In en, this message translates to:
  /// **'Answered'**
  String get qaAnswered;

  /// No description provided for @qaPinned.
  ///
  /// In en, this message translates to:
  /// **'Pinned'**
  String get qaPinned;

  /// No description provided for @qaModeratorNote.
  ///
  /// In en, this message translates to:
  /// **'The moderator picks the top-voted questions.'**
  String get qaModeratorNote;

  /// No description provided for @toastQuestionSent.
  ///
  /// In en, this message translates to:
  /// **'Question sent'**
  String get toastQuestionSent;

  /// No description provided for @toastQaRateLimited.
  ///
  /// In en, this message translates to:
  /// **'One question every 20 seconds, please'**
  String get toastQaRateLimited;

  /// No description provided for @toastQaTooLong.
  ///
  /// In en, this message translates to:
  /// **'Keep it under 200 characters'**
  String get toastQaTooLong;

  /// No description provided for @toastQaClosed.
  ///
  /// In en, this message translates to:
  /// **'Q&A is closed for this session'**
  String get toastQaClosed;

  /// No description provided for @toastPollAlreadyVoted.
  ///
  /// In en, this message translates to:
  /// **'You already voted'**
  String get toastPollAlreadyVoted;

  /// No description provided for @toastPollClosed.
  ///
  /// In en, this message translates to:
  /// **'The poll has closed'**
  String get toastPollClosed;

  /// No description provided for @materialsSlides.
  ///
  /// In en, this message translates to:
  /// **'Slides'**
  String get materialsSlides;

  /// No description provided for @materialsWatchRecording.
  ///
  /// In en, this message translates to:
  /// **'Watch recording'**
  String get materialsWatchRecording;

  /// No description provided for @materialsRecordingLater.
  ///
  /// In en, this message translates to:
  /// **'Recording after the event'**
  String get materialsRecordingLater;

  /// No description provided for @materialsOpenFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the link'**
  String get materialsOpenFailed;

  /// No description provided for @npsTitle.
  ///
  /// In en, this message translates to:
  /// **'Rate Media Summit \'27'**
  String get npsTitle;

  /// No description provided for @npsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Helps us make MS28 better'**
  String get npsSubtitle;

  /// No description provided for @npsQuestion.
  ///
  /// In en, this message translates to:
  /// **'How likely are you to recommend Media Summit to a colleague?'**
  String get npsQuestion;

  /// No description provided for @npsNotLikely.
  ///
  /// In en, this message translates to:
  /// **'Not likely'**
  String get npsNotLikely;

  /// No description provided for @npsVeryLikely.
  ///
  /// In en, this message translates to:
  /// **'Very likely'**
  String get npsVeryLikely;

  /// No description provided for @npsChangeQuestion.
  ///
  /// In en, this message translates to:
  /// **'What should we change for next year?'**
  String get npsChangeQuestion;

  /// No description provided for @npsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Programme, venue, networking, anything'**
  String get npsPlaceholder;

  /// No description provided for @npsPickNumberFirst.
  ///
  /// In en, this message translates to:
  /// **'Pick a number first.'**
  String get npsPickNumberFirst;

  /// No description provided for @toastNpsThanks.
  ///
  /// In en, this message translates to:
  /// **'Thank you, see you at Media Summit \'28'**
  String get toastNpsThanks;

  /// No description provided for @prefMeetings.
  ///
  /// In en, this message translates to:
  /// **'Meetings'**
  String get prefMeetings;

  /// No description provided for @prefMeetingsSub.
  ///
  /// In en, this message translates to:
  /// **'Requests, replies and changes to your meetings.'**
  String get prefMeetingsSub;

  /// No description provided for @prefChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get prefChat;

  /// No description provided for @prefChatSub.
  ///
  /// In en, this message translates to:
  /// **'New messages from people you meet.'**
  String get prefChatSub;

  /// No description provided for @prefBroadcasts.
  ///
  /// In en, this message translates to:
  /// **'Organiser updates'**
  String get prefBroadcasts;

  /// No description provided for @prefBroadcastsSub.
  ///
  /// In en, this message translates to:
  /// **'Programme changes and news from the organisers.'**
  String get prefBroadcastsSub;

  /// No description provided for @prefSponsored.
  ///
  /// In en, this message translates to:
  /// **'Partner messages'**
  String get prefSponsored;

  /// No description provided for @prefSponsoredSub.
  ///
  /// In en, this message translates to:
  /// **'A few sponsored messages a day, at most.'**
  String get prefSponsoredSub;

  /// No description provided for @prefRatingPrompts.
  ///
  /// In en, this message translates to:
  /// **'Rating prompts'**
  String get prefRatingPrompts;

  /// No description provided for @prefRatingPromptsSub.
  ///
  /// In en, this message translates to:
  /// **'A nudge to rate a session after it ends.'**
  String get prefRatingPromptsSub;

  /// No description provided for @prefProgramme.
  ///
  /// In en, this message translates to:
  /// **'Programme changes'**
  String get prefProgramme;

  /// No description provided for @prefProgrammeSub.
  ///
  /// In en, this message translates to:
  /// **'When a session in your day moves, changes room or is cancelled.'**
  String get prefProgrammeSub;

  /// No description provided for @legalNotice.
  ///
  /// In en, this message translates to:
  /// **'Your name and company come from your ticket. Nothing is shared with sponsors unless you have said yes — at ticket purchase or here in the app.'**
  String get legalNotice;

  /// No description provided for @legalPolicyLink.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get legalPolicyLink;

  /// No description provided for @setupNotificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Reminders and messages'**
  String get setupNotificationsTitle;

  /// No description provided for @setupNotificationsBody.
  ///
  /// In en, this message translates to:
  /// **'We\'ll remind you 10 minutes before each thing in your day, and tell you about meeting requests and messages. Your phone will ask next.'**
  String get setupNotificationsBody;

  /// No description provided for @setupPartnerTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages from our partners'**
  String get setupPartnerTitle;

  /// No description provided for @setupPartnerBody.
  ///
  /// In en, this message translates to:
  /// **'A few sponsored messages a day at most, and only if you say yes. You can change your mind under More → Settings.'**
  String get setupPartnerBody;

  /// No description provided for @safetyAction.
  ///
  /// In en, this message translates to:
  /// **'Report or block'**
  String get safetyAction;

  /// No description provided for @safetyTitle.
  ///
  /// In en, this message translates to:
  /// **'Report or block'**
  String get safetyTitle;

  /// No description provided for @safetyBody.
  ///
  /// In en, this message translates to:
  /// **'Reports go to the organisers. The person is never told you reported or blocked them.'**
  String get safetyBody;

  /// No description provided for @safetyBlockTitle.
  ///
  /// In en, this message translates to:
  /// **'Block this person'**
  String get safetyBlockTitle;

  /// No description provided for @safetyBlockBody.
  ///
  /// In en, this message translates to:
  /// **'You disappear from each other\'s attendee list, and neither of you can request a meeting or send a message.'**
  String get safetyBlockBody;

  /// No description provided for @safetyReasonHarassment.
  ///
  /// In en, this message translates to:
  /// **'Harassment or abuse'**
  String get safetyReasonHarassment;

  /// No description provided for @safetyReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam or selling'**
  String get safetyReasonSpam;

  /// No description provided for @safetyReasonImpersonation.
  ///
  /// In en, this message translates to:
  /// **'Pretending to be someone else'**
  String get safetyReasonImpersonation;

  /// No description provided for @safetyReasonInappropriate.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate content'**
  String get safetyReasonInappropriate;

  /// No description provided for @safetyReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Something else'**
  String get safetyReasonOther;

  /// No description provided for @safetyNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Anything the organisers should know (optional)'**
  String get safetyNoteHint;

  /// No description provided for @safetySend.
  ///
  /// In en, this message translates to:
  /// **'Send report'**
  String get safetySend;

  /// No description provided for @safetySent.
  ///
  /// In en, this message translates to:
  /// **'Thanks. The organisers will look at it.'**
  String get safetySent;

  /// No description provided for @safetyBlocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked. You will not see each other.'**
  String get safetyBlocked;

  /// No description provided for @safetyUnblocked.
  ///
  /// In en, this message translates to:
  /// **'Unblocked.'**
  String get safetyUnblocked;

  /// No description provided for @safetyFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send that. Try again when you are online.'**
  String get safetyFailed;

  /// No description provided for @safetyBlockedListTitle.
  ///
  /// In en, this message translates to:
  /// **'Blocked people'**
  String get safetyBlockedListTitle;

  /// No description provided for @safetyBlockedListEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have not blocked anyone.'**
  String get safetyBlockedListEmpty;

  /// No description provided for @safetyUnblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get safetyUnblock;

  /// No description provided for @prefCriticalNote.
  ///
  /// In en, this message translates to:
  /// **'Critical messages from the organisers (safety, major changes) always arrive, whatever you mute.'**
  String get prefCriticalNote;

  /// No description provided for @sharedWithScannedAt.
  ///
  /// In en, this message translates to:
  /// **'Scanned at {time}'**
  String sharedWithScannedAt(String time);

  /// No description provided for @sharedWithStandScannedAt.
  ///
  /// In en, this message translates to:
  /// **'Stand {stand}, scanned at {time}'**
  String sharedWithStandScannedAt(String stand, String time);

  /// No description provided for @leadsTitle.
  ///
  /// In en, this message translates to:
  /// **'Leads'**
  String get leadsTitle;

  /// No description provided for @leadsSub.
  ///
  /// In en, this message translates to:
  /// **'Scan tickets at your stand'**
  String get leadsSub;

  /// No description provided for @leadsSubCompany.
  ///
  /// In en, this message translates to:
  /// **'Scan tickets at the {company} stand'**
  String leadsSubCompany(String company);

  /// No description provided for @leadsStandLine.
  ///
  /// In en, this message translates to:
  /// **'{company}, stand {stand}'**
  String leadsStandLine(String company, String stand);

  /// No description provided for @leadsScanTicket.
  ///
  /// In en, this message translates to:
  /// **'Scan a ticket'**
  String get leadsScanTicket;

  /// No description provided for @leadsSaving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get leadsSaving;

  /// No description provided for @leadScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan the attendee\'s ticket'**
  String get leadScanTitle;

  /// No description provided for @leadScanHint.
  ///
  /// In en, this message translates to:
  /// **'The QR on their Ticket tab. Details are shared only if they agreed to it when buying the ticket.'**
  String get leadScanHint;

  /// No description provided for @simulateMyTicket.
  ///
  /// In en, this message translates to:
  /// **'My ticket'**
  String get simulateMyTicket;

  /// No description provided for @leadSaved.
  ///
  /// In en, this message translates to:
  /// **'Lead saved'**
  String get leadSaved;

  /// No description provided for @leadSavedNoDetails.
  ///
  /// In en, this message translates to:
  /// **'Asked her'**
  String get leadSavedNoDetails;

  /// No description provided for @leadTicketRef.
  ///
  /// In en, this message translates to:
  /// **'Ticket {ref}'**
  String leadTicketRef(String ref);

  /// No description provided for @leadNoConsent.
  ///
  /// In en, this message translates to:
  /// **'This attendee hasn\'t shared their details. The scan counts, but no contact data was passed on.'**
  String get leadNoConsent;

  /// No description provided for @leadNoConsentShort.
  ///
  /// In en, this message translates to:
  /// **'Hasn\'t shared details'**
  String get leadNoConsentShort;

  /// No description provided for @leadScannedAt.
  ///
  /// In en, this message translates to:
  /// **'Scanned at {time}'**
  String leadScannedAt(String time);

  /// No description provided for @leadNotePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Add a note (what they\'re interested in, follow-up…)'**
  String get leadNotePlaceholder;

  /// No description provided for @leadHot.
  ///
  /// In en, this message translates to:
  /// **'Hot'**
  String get leadHot;

  /// No description provided for @leadWarm.
  ///
  /// In en, this message translates to:
  /// **'Warm'**
  String get leadWarm;

  /// No description provided for @leadCold.
  ///
  /// In en, this message translates to:
  /// **'Cold'**
  String get leadCold;

  /// No description provided for @leadTicketNotFound.
  ///
  /// In en, this message translates to:
  /// **'That\'s not a valid Media Summit ticket'**
  String get leadTicketNotFound;

  /// No description provided for @leadForbidden.
  ///
  /// In en, this message translates to:
  /// **'Lead scanning is for exhibitor staff'**
  String get leadForbidden;

  /// No description provided for @leadsToday.
  ///
  /// In en, this message translates to:
  /// **'Today\'s leads'**
  String get leadsToday;

  /// No description provided for @leadsCount.
  ///
  /// In en, this message translates to:
  /// **'{total} scanned, {consented} shared details'**
  String leadsCount(int total, int consented);

  /// No description provided for @leadsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No leads yet'**
  String get leadsEmptyTitle;

  /// No description provided for @leadsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Scan an attendee\'s ticket QR to save them here. You get their contact details when they agreed to share them.'**
  String get leadsEmptyBody;

  /// No description provided for @leadsSearchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Search name, company, note'**
  String get leadsSearchPlaceholder;

  /// No description provided for @leadsExport.
  ///
  /// In en, this message translates to:
  /// **'Export CSV'**
  String get leadsExport;

  /// No description provided for @leadsCsvSubject.
  ///
  /// In en, this message translates to:
  /// **'Media Summit \'27 leads'**
  String get leadsCsvSubject;

  /// No description provided for @leadsExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Export failed, try again'**
  String get leadsExportFailed;

  /// No description provided for @checkinTitle.
  ///
  /// In en, this message translates to:
  /// **'Door scan'**
  String get checkinTitle;

  /// No description provided for @checkinSub.
  ///
  /// In en, this message translates to:
  /// **'Check attendees in at the entrance'**
  String get checkinSub;

  /// No description provided for @checkinScanTicket.
  ///
  /// In en, this message translates to:
  /// **'Scan a ticket'**
  String get checkinScanTicket;

  /// No description provided for @checkinEnterManually.
  ///
  /// In en, this message translates to:
  /// **'Enter ticket number'**
  String get checkinEnterManually;

  /// No description provided for @checkinScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan the ticket'**
  String get checkinScanTitle;

  /// No description provided for @checkinScanHint.
  ///
  /// In en, this message translates to:
  /// **'The QR on the attendee\'s Ticket tab or their confirmation email.'**
  String get checkinScanHint;

  /// No description provided for @checkinManualTitle.
  ///
  /// In en, this message translates to:
  /// **'Ticket number'**
  String get checkinManualTitle;

  /// No description provided for @checkinManualSub.
  ///
  /// In en, this message translates to:
  /// **'The code under the QR, e.g. MS27-6F1A2B3C'**
  String get checkinManualSub;

  /// No description provided for @checkinCheckIn.
  ///
  /// In en, this message translates to:
  /// **'Check in'**
  String get checkinCheckIn;

  /// No description provided for @checkinStatCheckedIn.
  ///
  /// In en, this message translates to:
  /// **'Checked in'**
  String get checkinStatCheckedIn;

  /// No description provided for @checkinStatTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get checkinStatTickets;

  /// No description provided for @checkinStatBound.
  ///
  /// In en, this message translates to:
  /// **'In the app'**
  String get checkinStatBound;

  /// No description provided for @checkinStatThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get checkinStatThisDevice;

  /// No description provided for @checkinWelcome.
  ///
  /// In en, this message translates to:
  /// **'Checked in at {time}. Welcome!'**
  String checkinWelcome(String time);

  /// No description provided for @checkinAlreadyAt.
  ///
  /// In en, this message translates to:
  /// **'Already checked in at {time}'**
  String checkinAlreadyAt(String time);

  /// No description provided for @checkinNotFound.
  ///
  /// In en, this message translates to:
  /// **'Ticket not found'**
  String get checkinNotFound;

  /// No description provided for @checkinForbidden.
  ///
  /// In en, this message translates to:
  /// **'Door scan is for organisers'**
  String get checkinForbidden;

  /// No description provided for @checkinQueuedTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved offline'**
  String get checkinQueuedTitle;

  /// No description provided for @checkinQueuedBody.
  ///
  /// In en, this message translates to:
  /// **'No connection right now. The check-in is queued and sends itself when you\'re back online.'**
  String get checkinQueuedBody;

  /// No description provided for @checkinQueuedFailed.
  ///
  /// In en, this message translates to:
  /// **'A queued check-in was rejected by the server'**
  String get checkinQueuedFailed;

  /// No description provided for @checkinEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready to scan'**
  String get checkinEmptyTitle;

  /// No description provided for @checkinEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Scan a ticket to check the attendee in. Each result shows name, company and ticket type.'**
  String get checkinEmptyBody;

  /// No description provided for @onboardStaffLink.
  ///
  /// In en, this message translates to:
  /// **'I\'m exhibitor staff / organiser'**
  String get onboardStaffLink;

  /// No description provided for @onboardStaffTitle.
  ///
  /// In en, this message translates to:
  /// **'Staff sign-in'**
  String get onboardStaffTitle;

  /// No description provided for @onboardStaffIntro.
  ///
  /// In en, this message translates to:
  /// **'Use the work email the organisers registered for you. We\'ll send a 6-digit code.'**
  String get onboardStaffIntro;

  /// No description provided for @forcedUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Update the app'**
  String get forcedUpdateTitle;

  /// No description provided for @forcedUpdateBody.
  ///
  /// In en, this message translates to:
  /// **'This version is too old to talk to the summit servers. Install the latest update to continue.'**
  String get forcedUpdateBody;

  /// No description provided for @forcedUpdateCta.
  ///
  /// In en, this message translates to:
  /// **'Open the store'**
  String get forcedUpdateCta;

  /// No description provided for @devOffline.
  ///
  /// In en, this message translates to:
  /// **'Offline (mock)'**
  String get devOffline;

  /// No description provided for @devOfflineSub.
  ///
  /// In en, this message translates to:
  /// **'No network: screens read the cache, writes wait in the outbox.'**
  String get devOfflineSub;

  /// No description provided for @starsOutOfFive.
  ///
  /// In en, this message translates to:
  /// **'{count} of 5 stars'**
  String starsOutOfFive(int count);

  /// No description provided for @consentStep.
  ///
  /// In en, this message translates to:
  /// **'Step 2 of 3'**
  String get consentStep;

  /// No description provided for @consentTitle.
  ///
  /// In en, this message translates to:
  /// **'What you share'**
  String get consentTitle;

  /// No description provided for @consentIntro.
  ///
  /// In en, this message translates to:
  /// **'Your ticket terms cover what the other attendees can see. Everything beyond that is yours to decide.'**
  String get consentIntro;

  /// No description provided for @consentDirectoryBody.
  ///
  /// In en, this message translates to:
  /// **'Everyone is in the attendee list with their name, title and company — that is what the ticket terms cover. If you would rather not be on it, you can ask us to take you off, under More → Settings.'**
  String get consentDirectoryBody;

  /// No description provided for @consentProfileBody.
  ///
  /// In en, this message translates to:
  /// **'Your photo, what you work with and your interests are on your card only because you put them there. Each has its own switch under More → Settings.'**
  String get consentProfileBody;

  /// No description provided for @consentLeadsBody.
  ///
  /// In en, this message translates to:
  /// **'Your email address is never on the list. A stand that scans your badge asks you first, right here on your phone, and nothing leaves until you say yes to that stand. Accepting a meeting shares it with that one person.'**
  String get consentLeadsBody;

  /// No description provided for @consentMessagesBody.
  ///
  /// In en, this message translates to:
  /// **'We send you what you need to get through the day. Messages from our partners are a separate yes — you choose, and you can change your mind at any time.'**
  String get consentMessagesBody;

  /// No description provided for @consentRecordingBody.
  ///
  /// In en, this message translates to:
  /// **'Photos and video are taken at the event. Wide shots may be used afterwards; if you are filmed or interviewed up close, you are asked first.'**
  String get consentRecordingBody;

  /// No description provided for @consentFootnote.
  ///
  /// In en, this message translates to:
  /// **'STEP A/S (CVR 25506227) is the data controller. Under More → Settings you can see who holds your details, ask for a copy of your data, and change any of this.'**
  String get consentFootnote;

  /// No description provided for @leadSharingTitle.
  ///
  /// In en, this message translates to:
  /// **'Share my details with stands'**
  String get leadSharingTitle;

  /// No description provided for @leadSharingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A stand that scans your ticket gets your name, title, company and email.'**
  String get leadSharingSubtitle;

  /// No description provided for @leadSharingFromTicket.
  ///
  /// In en, this message translates to:
  /// **'You answered this when you bought your ticket, so it cannot be changed here. Ask at the help desk if you want it changed.'**
  String get leadSharingFromTicket;

  /// No description provided for @leadSharingNotAsked.
  ///
  /// In en, this message translates to:
  /// **'You have not answered this yet.'**
  String get leadSharingNotAsked;

  /// No description provided for @safetyReasonLabel.
  ///
  /// In en, this message translates to:
  /// **'What happened?'**
  String get safetyReasonLabel;

  /// No description provided for @safetyNoteLabel.
  ///
  /// In en, this message translates to:
  /// **'Tell the organisers more'**
  String get safetyNoteLabel;

  /// No description provided for @safetyPickReason.
  ///
  /// In en, this message translates to:
  /// **'Choose what happened first.'**
  String get safetyPickReason;

  /// No description provided for @safetyBlockCta.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get safetyBlockCta;

  /// No description provided for @safetyBlockedSince.
  ///
  /// In en, this message translates to:
  /// **'Blocked {date}'**
  String safetyBlockedSince(String date);

  /// No description provided for @safetyBlockedListNote.
  ///
  /// In en, this message translates to:
  /// **'They cannot see you either, and they are not told. Unblocking brings them back to the attendee list.'**
  String get safetyBlockedListNote;

  /// No description provided for @safetyQueued.
  ///
  /// In en, this message translates to:
  /// **'Filed. It is sent as soon as you are online.'**
  String get safetyQueued;

  /// No description provided for @safetyBlockedListSub.
  ///
  /// In en, this message translates to:
  /// **'Who you cannot see, and who cannot see you.'**
  String get safetyBlockedListSub;

  /// The single button on the data-notice screen (step 2 of 3).
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get consentAcknowledge;

  /// Settings → Privacy, above the list of stands: explains that consent is asked per scan.
  ///
  /// In en, this message translates to:
  /// **'A stand that scans your badge asks you first, right here on your phone. Nothing leaves until you say yes to that stand.'**
  String get leadSharingPerScan;

  /// No description provided for @leadRequestsTitle.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get leadRequestsTitle;

  /// No description provided for @leadRequestsIntro.
  ///
  /// In en, this message translates to:
  /// **'Stands you visited that have scanned your badge. Nothing is shared until you answer.'**
  String get leadRequestsIntro;

  /// No description provided for @leadRequestsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No stand is waiting for an answer.'**
  String get leadRequestsEmpty;

  /// No description provided for @leadRequestsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'When you visit a stand and they scan your badge, their request appears here.'**
  String get leadRequestsEmptyBody;

  /// No description provided for @leadRequestTitle.
  ///
  /// In en, this message translates to:
  /// **'Share your details?'**
  String get leadRequestTitle;

  /// No description provided for @leadRequestBody.
  ///
  /// In en, this message translates to:
  /// **'{company} scanned your badge at their stand. They have your ticket number and nothing else until you decide.'**
  String leadRequestBody(String company);

  /// No description provided for @leadRequestWhatTheyGet.
  ///
  /// In en, this message translates to:
  /// **'What they would get'**
  String get leadRequestWhatTheyGet;

  /// No description provided for @leadRequestFinal.
  ///
  /// In en, this message translates to:
  /// **'Your answer is final for this stand. If you say yes, you cannot take it back afterwards.'**
  String get leadRequestFinal;

  /// No description provided for @leadRequestApprove.
  ///
  /// In en, this message translates to:
  /// **'Yes, share'**
  String get leadRequestApprove;

  /// No description provided for @leadRequestDecline.
  ///
  /// In en, this message translates to:
  /// **'No thanks'**
  String get leadRequestDecline;

  /// No description provided for @leadRequestShared.
  ///
  /// In en, this message translates to:
  /// **'Shared with {company}'**
  String leadRequestShared(String company);

  /// No description provided for @leadRequestRefused.
  ///
  /// In en, this message translates to:
  /// **'Not shared'**
  String get leadRequestRefused;

  /// No description provided for @leadRequestOffline.
  ///
  /// In en, this message translates to:
  /// **'Saved. It is sent when you have signal again.'**
  String get leadRequestOffline;

  /// No description provided for @leadRequestScannedAt.
  ///
  /// In en, this message translates to:
  /// **'Scanned at {time}'**
  String leadRequestScannedAt(String time);

  /// No description provided for @leadRequestBannerOne.
  ///
  /// In en, this message translates to:
  /// **'{company} would like your details'**
  String leadRequestBannerOne(String company);

  /// No description provided for @leadRequestBannerMany.
  ///
  /// In en, this message translates to:
  /// **'{count} stands would like your details'**
  String leadRequestBannerMany(int count);

  /// No description provided for @leadRequestBannerAction.
  ///
  /// In en, this message translates to:
  /// **'Answer'**
  String get leadRequestBannerAction;

  /// No description provided for @leadRequestFieldEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get leadRequestFieldEmail;

  /// No description provided for @leadPending.
  ///
  /// In en, this message translates to:
  /// **'We\'ve asked her. She decides on her own phone — her details appear here if she says yes.'**
  String get leadPending;

  /// No description provided for @leadPendingShort.
  ///
  /// In en, this message translates to:
  /// **'Waiting for her'**
  String get leadPendingShort;

  /// No description provided for @leadDeclined.
  ///
  /// In en, this message translates to:
  /// **'She chose not to share her details. The scan still counts.'**
  String get leadDeclined;

  /// No description provided for @leadDeclinedShort.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get leadDeclinedShort;

  /// No description provided for @leadNoAccount.
  ///
  /// In en, this message translates to:
  /// **'She hasn\'t opened the app yet, so there was nobody to ask. Scan her again once she has.'**
  String get leadNoAccount;

  /// No description provided for @leadNoAccountShort.
  ///
  /// In en, this message translates to:
  /// **'Not in the app yet'**
  String get leadNoAccountShort;

  /// No description provided for @leadsCountPending.
  ///
  /// In en, this message translates to:
  /// **'{total} scanned · {shared} shared · {waiting} waiting'**
  String leadsCountPending(int total, int shared, int waiting);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['da', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'da':
      return AppLocalizationsDa();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
