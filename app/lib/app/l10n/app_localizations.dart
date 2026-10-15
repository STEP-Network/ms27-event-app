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
  /// **'Step 2 of 2'**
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
  /// **'You\'re hidden from the attendee list'**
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
  /// **'{left} seats left'**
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
  /// **'{count} people are waiting.'**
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
  /// **'{count} items overlap'**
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
  /// **'Sponsors and afsendere'**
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

  /// No description provided for @rateSummitStub.
  ///
  /// In en, this message translates to:
  /// **'The rating sheet arrives in a later phase'**
  String get rateSummitStub;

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

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming in a later phase'**
  String get comingSoon;

  /// No description provided for @comingSoonBody.
  ///
  /// In en, this message translates to:
  /// **'This screen is built in a later phase of the app.'**
  String get comingSoonBody;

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
