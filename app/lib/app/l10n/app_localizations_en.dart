// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String suggestionSharedSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions in common',
      one: '1 session in common',
    );
    return '$_temp0';
  }

  @override
  String suggestionWorksIn(String workType) {
    return 'Works in $workType';
  }

  @override
  String get appTitle => 'Media Summit \'27';

  @override
  String get tabProgram => 'Program';

  @override
  String get tabMyDay => 'My day';

  @override
  String get tabTicket => 'Ticket';

  @override
  String get tabMeet => 'Meet';

  @override
  String get tabMore => 'More';

  @override
  String get back => 'Back';

  @override
  String get close => 'Close';

  @override
  String get undo => 'Undo';

  @override
  String get change => 'Change';

  @override
  String get cancel => 'Cancel';

  @override
  String get remove => 'Remove';

  @override
  String get ok => 'OK';

  @override
  String get partners => 'Partners';

  @override
  String get partnersStripLabel => 'Partners';

  @override
  String get onboardFindYourTicket => 'Find your ticket';

  @override
  String get onboardEmailLabel => 'Email used for your ticket';

  @override
  String get onboardEmailPlaceholder => 'name@company.dk';

  @override
  String get onboardTicketNumberLabel => 'Ticket number';

  @override
  String get onboardEmailError =>
      'Enter the email you bought your ticket with.';

  @override
  String get onboardFindMyTicket => 'Find my ticket';

  @override
  String get onboardFinding => 'Finding your ticket…';

  @override
  String get onboardScanConfirmation => 'Scan ticket confirmation';

  @override
  String get onboardMockNote =>
      'Development build: any email works. In the real app we look up your ticket in ConferenceManager.';

  @override
  String get onboardScanSoonTitle => 'Scanning arrives in the next phase';

  @override
  String get onboardScanSoonBody =>
      'For now, use the email you bought your ticket with.';

  @override
  String ticketFoundWelcome(String firstName) {
    return 'Ticket found. Welcome, $firstName';
  }

  @override
  String get setupStep => 'Step 3 of 3';

  @override
  String get setupTitle => 'Make it yours';

  @override
  String get setupIntro =>
      'Tell us a bit about you. We\'ll flag sessions and people for you. Change it any time under More.';

  @override
  String get setupWorkAt => 'I work at';

  @override
  String get setupInterestedIn => 'I\'m interested in';

  @override
  String get setupPrivacy => 'Your privacy';

  @override
  String get visibleTitle => 'Show me in the attendee list';

  @override
  String get visibleSubtitle => 'Others can find you and request meetings.';

  @override
  String get fieldTitleTitle => 'Show my job title';

  @override
  String get fieldTitleSubtitle => 'Your title appears on your directory card.';

  @override
  String get fieldCompanyTitle => 'Show my company';

  @override
  String get fieldCompanySubtitle =>
      'Your company appears on your directory card.';

  @override
  String get fieldPhotoTitle => 'Show my photo';

  @override
  String get fieldPhotoSubtitle => 'Without it others see your initials.';

  @override
  String get fieldWorkTypeTitle => 'Show what I work with';

  @override
  String get fieldWorkTypeSubtitle =>
      'Also how others find you when they filter the attendee list by trade.';

  @override
  String get fieldInterestsTitle => 'Show my interests';

  @override
  String get fieldInterestsSubtitle =>
      'They appear on your card and help the app suggest people worth meeting.';

  @override
  String get directoryObjectTitle => 'Take me off the attendee list';

  @override
  String get directoryObjectSubtitle =>
      'You stay in the app and can still use everything. Other attendees, sponsors and exhibitors stop seeing you.';

  @override
  String get directoryObjectConfirmTitle => 'Take you off the attendee list?';

  @override
  String get directoryObjectConfirmBody =>
      'You disappear from the list straight away. We will also tell the sponsors who already received it — that part is done by a person, so it can take a day or two.\n\nThis cannot be undone from the app. Write to info@mediasummit.io if you change your mind.';

  @override
  String get directoryObjectConfirm => 'Take me off';

  @override
  String get directoryObjectDone =>
      'You asked to be left off the attendee list.';

  @override
  String get directoryObjectDoneBody =>
      'You are off it now. We are telling the sponsors who already had it.';

  @override
  String get fieldsHiddenNote =>
      'You are hidden from the attendee list, so these make no difference until you switch it back on.';

  @override
  String get setupShowMyProgram => 'Show my program';

  @override
  String get setupSkip => 'Skip for now';

  @override
  String get toastVisible => 'You\'re visible to attendees';

  @override
  String get toastHidden => 'You\'re not in the attendee list';

  @override
  String get programTitle => 'Program';

  @override
  String get venueMap => 'Venue map';

  @override
  String get inbox => 'Inbox';

  @override
  String get programSearchPlaceholder => 'Search sessions, speakers, rooms';

  @override
  String get programSearchLabel => 'Search the program';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get filterAll => 'All';

  @override
  String get filterForYou => 'For you';

  @override
  String get filterMain => 'Main';

  @override
  String get filterBreakouts => 'Breakouts';

  @override
  String get filterMasterclass => 'Masterclass';

  @override
  String get programMasterclassNote =>
      'On the 1st floor, with limited seats. Book to secure your place.';

  @override
  String programForYouNote(String interests) {
    return 'Matched to $interests.';
  }

  @override
  String programNoMatch(String query) {
    return 'No sessions match \"$query\"';
  }

  @override
  String get programNoMatchHint =>
      'Try a speaker name, a room like Charlie, or a stage.';

  @override
  String get programEmpty => 'Nothing here yet.';

  @override
  String nextInYourDay(int minutes) {
    return 'Next in your day, in $minutes min';
  }

  @override
  String get live => 'Live';

  @override
  String liveUntil(String place, String time) {
    return '$place, until $time. Q&A open';
  }

  @override
  String get forYou => 'For you';

  @override
  String get mainStage => 'Main Stage';

  @override
  String get masterclass => 'Masterclass';

  @override
  String masterclassRoom(String room) {
    return 'Masterclass, $room';
  }

  @override
  String get breakTag => 'Break';

  @override
  String get meetingTag => 'Meeting';

  @override
  String get youreBooked => 'You\'re booked';

  @override
  String get fullWaitlistOpen => 'Full, waitlist open';

  @override
  String get fullYoureWaiting => 'Full, you\'re on the waitlist';

  @override
  String seatsLeftOf(int left, int capacity) {
    return '$left of $capacity seats left';
  }

  @override
  String get overlapsYourDay => 'Overlaps your day';

  @override
  String get book => 'Book';

  @override
  String get booked => 'Booked';

  @override
  String get full => 'Full';

  @override
  String get waiting => 'Waiting';

  @override
  String get addToMyDay => 'Add to My day';

  @override
  String get removeFromMyDay => 'Remove from My day';

  @override
  String addToMyDayLabel(String title) {
    return 'Add to My day: $title';
  }

  @override
  String removeFromMyDayLabel(String title) {
    return 'Remove from My day: $title';
  }

  @override
  String get inMyDay => 'In My day';

  @override
  String programDemoNote(String clock) {
    return 'Sample programme. Event clock: $clock. Change it under More.';
  }

  @override
  String get afterTheEvent => 'after the event';

  @override
  String get toastAddedToMyDay => 'Added to My day';

  @override
  String toastAddedOverlaps(String title) {
    return 'Added. Overlaps $title';
  }

  @override
  String get toastRemovedFromMyDay => 'Removed from My day';

  @override
  String get toastSeatBooked => 'Seat booked';

  @override
  String toastSeatBookedOverlaps(String title) {
    return 'Seat booked. Overlaps $title';
  }

  @override
  String get toastSeatCancelled => 'Seat cancelled';

  @override
  String get toastOnWaitlist => 'You\'re on the waitlist';

  @override
  String get toastMeetingCancelled => 'Meeting cancelled';

  @override
  String get toastSessionFull => 'Sorry, that session just filled up';

  @override
  String get sessionOverlaps => 'Overlaps';

  @override
  String get sessionWouldOverlap => 'Would overlap';

  @override
  String sessionOverlapsDetail(
    String verb,
    String title,
    String from,
    String to,
    String more,
  ) {
    return '$verb $title ($from–$to)$more in your day.';
  }

  @override
  String andNMore(int count) {
    return ' and $count more';
  }

  @override
  String get yourSeatIsBooked => 'Your seat is booked';

  @override
  String seatsLeft(int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left seats left',
      one: '1 seat left',
    );
    return '$_temp0';
  }

  @override
  String bookedOfCapacity(int booked, int capacity) {
    return '$booked of $capacity booked';
  }

  @override
  String get cancelMySeat => 'Cancel my seat';

  @override
  String get cancelFreesSeat => 'Cancelling frees the seat for the waitlist.';

  @override
  String get bookASeat => 'Book a seat';

  @override
  String get bookingAddsToMyDay => 'Booking adds it to My day.';

  @override
  String get leaveWaitlist => 'Leave waitlist';

  @override
  String get waitlistPushNote => 'We\'ll send a push if a seat opens.';

  @override
  String get joinWaitlist => 'Join waitlist';

  @override
  String peopleWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people are waiting.',
      one: '1 person is waiting.',
    );
    return '$_temp0';
  }

  @override
  String get about => 'About';

  @override
  String get showOnMap => 'Show on map';

  @override
  String placeMasterclass(String room) {
    return '$room, 1st floor';
  }

  @override
  String get placeMainStage => 'Main Stage, Hall A';

  @override
  String placeTrackStage(String track) {
    return '$track stage';
  }

  @override
  String get myDayTitle => 'My day';

  @override
  String myDayItemsPlanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items planned',
      one: '1 item planned',
      zero: 'Nothing planned yet',
    );
    return '$_temp0';
  }

  @override
  String myDayNext(String title, String time) {
    return '. Next: $title at $time';
  }

  @override
  String get addToCalendar => 'Add to calendar';

  @override
  String get addToCalendarStub =>
      'In the real app this adds your day to your calendar';

  @override
  String get myDayEmptyTitle => 'Nothing planned yet';

  @override
  String get myDayEmptyBody =>
      'Tap the plus on any session in the program to build your day.';

  @override
  String get openTheProgram => 'Open the program';

  @override
  String itemsOverlap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items overlap',
      one: '1 item overlaps',
    );
    return '$_temp0';
  }

  @override
  String get itemsOverlapHint =>
      'Remove the one you\'ll skip, right in the list below.';

  @override
  String get remindersOnNote =>
      'Reminders on: we nudge you 10 min before each item.';

  @override
  String nowLabel(String time) {
    return 'Now $time';
  }

  @override
  String get overlaps => 'Overlaps';

  @override
  String meetingWith(String where) {
    return 'Meeting, $where';
  }

  @override
  String get ticketSummitPass => 'Summit pass';

  @override
  String get ticketWorksOffline => 'Works offline';

  @override
  String get ticketDate => 'Date';

  @override
  String get ticketDoors => 'Doors';

  @override
  String get ticketShowAtEntrance =>
      'Show this at the entrance. We turn up your brightness.';

  @override
  String get ticketFindYourWay => 'Find your way: venue map';

  @override
  String get practicalInfo => 'Practical info';

  @override
  String get appleWallet => 'Apple Wallet';

  @override
  String get walletStub => 'Wallet pass comes with the real app';

  @override
  String get moreTitle => 'More';

  @override
  String get editProfile => 'Edit profile';

  @override
  String get addPhotoToProfile => 'Add a photo to your profile';

  @override
  String get shareOnLinkedIn => 'Share on LinkedIn';

  @override
  String get shareOnLinkedInSub => '5 ready-made posts with your photo';

  @override
  String unreadCount(int count) {
    return '$count unread';
  }

  @override
  String get allCaughtUp => 'All caught up';

  @override
  String get practicalInfoSub => 'Getting there, wifi, wardrobe';

  @override
  String get venueMapSub => 'Stages and rooms';

  @override
  String get peopleIMet => 'People I met';

  @override
  String savedCount(int count) {
    return '$count saved';
  }

  @override
  String get partnersSub => 'Sponsors and exhibitors';

  @override
  String get rateSummit => 'Rate Media Summit \'27';

  @override
  String get rateSummitSub => 'Takes 20 seconds';

  @override
  String get settingsAndPrivacy => 'Settings and privacy';

  @override
  String get settingsSub => 'Appearance, interests, visibility, reminders';

  @override
  String get prototypeControls => 'Prototype controls';

  @override
  String get eventClock => 'Event clock';

  @override
  String get eventClockHint =>
      'Jump through the day to see live rows, next-up and post-event states.';

  @override
  String clockSetTo(String label) {
    return 'Clock set to $label';
  }

  @override
  String get signOutAndReset => 'Sign out and reset';

  @override
  String get designGallery => 'Design-system gallery';

  @override
  String get appearance => 'Appearance';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String get themeSystem => 'Match phone';

  @override
  String get interests => 'Interests';

  @override
  String get notifications => 'Notifications';

  @override
  String get sessionReminders => 'Session reminders';

  @override
  String get sessionRemindersSub => '10 minutes before each item in My day.';

  @override
  String get privacy => 'Privacy';

  @override
  String get meetTitle => 'Meet';

  @override
  String get scanAPerson => 'Scan a person';

  @override
  String get speakerToBeAnnounced => 'Speaker to be announced';

  @override
  String get galleryTitle => 'Design gallery';

  @override
  String get onboardScanPrimary => 'Scan ticket confirmation';

  @override
  String get onboardScanHint =>
      'Point the camera at the QR code on your ticket confirmation.';

  @override
  String get onboardFindByEmail => 'Find my ticket by email';

  @override
  String get onboardEmailIntro =>
      'We\'ll send a 6-digit code to the email you bought your ticket with.';

  @override
  String get onboardSendCode => 'Send code';

  @override
  String get onboardSending => 'Sending…';

  @override
  String get onboardCodeTitle => 'Enter your code';

  @override
  String onboardCodeIntro(String email) {
    return 'We sent a 6-digit code to $email. It expires in 10 minutes.';
  }

  @override
  String get onboardCodeLabel => '6-digit code';

  @override
  String get onboardVerify => 'Verify';

  @override
  String get onboardVerifying => 'Checking…';

  @override
  String get onboardResend => 'Resend code';

  @override
  String onboardResendIn(int seconds) {
    return 'Resend code in $seconds s';
  }

  @override
  String get onboardCodeResent => 'We sent a new code';

  @override
  String get onboardUseDifferentEmail => 'Use a different email';

  @override
  String get onboardErrorInvalidCode =>
      'That code is not right. Check the email and try again.';

  @override
  String get onboardErrorRateLimited =>
      'Too many attempts. Request a new code.';

  @override
  String get onboardErrorTicketNotFound =>
      'We couldn\'t find a ticket for that confirmation. Try the email you bought it with.';

  @override
  String onboardErrorRebind(String email) {
    return 'This ticket is already in use on another phone. We sent a code to $email. Enter that email to continue.';
  }

  @override
  String get onboardErrorNetwork =>
      'No connection. Check your internet and try again.';

  @override
  String get onboardErrorGeneric => 'Something went wrong. Please try again.';

  @override
  String onboardDevNote(String code) {
    return 'Development build: any email works, the code is $code.';
  }

  @override
  String get scanTitle => 'Scan your ticket confirmation';

  @override
  String get scanHint =>
      'Hold the QR code from your confirmation email or PDF inside the frame.';

  @override
  String get scanCameraDeniedTitle => 'Camera access is off';

  @override
  String get scanCameraDeniedBody =>
      'Allow the camera in Settings to scan your ticket, or find it by email instead.';

  @override
  String get scanOpenSettings => 'Open Settings';

  @override
  String get scanCameraUnavailable =>
      'No camera available on this device. Find your ticket by email instead.';

  @override
  String get scanTorch => 'Torch';

  @override
  String get toastSignedInElsewhere => 'Signed in on another device';

  @override
  String get toastSessionEnded =>
      'Your session ended. Find your ticket again to continue.';

  @override
  String get toastSaveFailed =>
      'Couldn\'t save your changes. We\'ll keep what\'s on your phone.';

  @override
  String get toastWaitlistedInstead =>
      'That seat just went. You\'re on the waitlist.';

  @override
  String get toastBookingClosed => 'Booking for this session has closed';

  @override
  String get offlineCachedProgramme => 'Offline, showing cached programme';

  @override
  String get language => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageDanish => 'Dansk';

  @override
  String get sharedWith => 'Shared with';

  @override
  String get sharedWithEmpty =>
      'No stands have your details yet. Scans at partner stands appear here.';

  @override
  String get sharedWithNote =>
      'A stand gets your details only when you say yes to that stand, in the app. Saying yes cannot be undone afterwards — exhibitors handle your details under their own privacy policy.';

  @override
  String get account => 'Account';

  @override
  String get signOut => 'Sign out';

  @override
  String get deleteAccount => 'Delete my account';

  @override
  String get deleteAccountTitle => 'Delete your account?';

  @override
  String get exportMyData => 'Download my data';

  @override
  String get exportMyDataSub =>
      'Everything the app holds about you, as a file you can keep.';

  @override
  String get exportMyDataSubject => 'My Media Summit \'27 data';

  @override
  String get exportMyDataFailed =>
      'Could not build the file. Try again when you are online.';

  @override
  String get deleteAccountBody =>
      'Your profile, agenda, meetings and messages are removed from the app right away and erased within 30 days. Your ticket stays valid.';

  @override
  String get deleteAccountConfirm => 'Delete account';

  @override
  String get deleteAccountDone => 'Your account has been deleted';

  @override
  String get deleteAccountFailed =>
      'We couldn\'t delete your account. Try again later.';

  @override
  String versionFooter(String version, String build) {
    return 'Media Summit \'27 app $version ($build)';
  }

  @override
  String get waitlistClosed => 'The waitlist is closed for this session';

  @override
  String get calendarShared => 'Your day is ready to add to your calendar';

  @override
  String get calendarEmpty => 'Add something to My day first';

  @override
  String get icsTitle => 'Media Summit \'27';

  @override
  String get kitCardTitle => 'Tell your network you\'re going';

  @override
  String get kitCardSub => '5 LinkedIn posts with your photo, ready to share';

  @override
  String get dismiss => 'Dismiss';

  @override
  String rateCardTitle(String title) {
    return 'How was \"$title\"?';
  }

  @override
  String rateCardMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions to rate. ',
      one: '1 session to rate. ',
    );
    return '$_temp0';
  }

  @override
  String get ticketNumberPending => 'Ticket number arrives with your pass';

  @override
  String reminderTitle(int minutes, String title) {
    return 'Starting in $minutes min: $title';
  }

  @override
  String get reminderChannelName => 'Session reminders';

  @override
  String get reminderChannelDescription =>
      '10 minutes before each item in My day';

  @override
  String get reminderInboxTitle => 'Starting soon';

  @override
  String get signedInElsewhere => 'Signed in on another device';

  @override
  String get pushChannelMeetingsName => 'Meetings';

  @override
  String get pushChannelMeetingsDescription =>
      'Meeting requests, replies and changes';

  @override
  String get pushChannelChatName => 'Chat';

  @override
  String get pushChannelChatDescription => 'Messages from people you meet';

  @override
  String get pushChannelBroadcastsName => 'Organiser updates';

  @override
  String get pushChannelBroadcastsDescription =>
      'Programme changes and announcements from the organisers';

  @override
  String get pushChannelSponsoredName => 'Partner messages';

  @override
  String get pushChannelSponsoredDescription =>
      'Occasional messages from event partners';

  @override
  String get pushChannelRatingPromptsName => 'Rating prompts';

  @override
  String get pushChannelRatingPromptsDescription =>
      'Rate a session after it ends';

  @override
  String get pushChannelSystemName => 'Account and system';

  @override
  String get pushChannelSystemDescription =>
      'Sign-in, ticket and service notices';

  @override
  String get inboxEmpty => 'Nothing here yet';

  @override
  String get inboxEmptyBody =>
      'Reminders, seat updates and messages from the organisers land here.';

  @override
  String get markAllRead => 'Mark all read';

  @override
  String get kitIntro =>
      'Five ready-made images with your photo, each with a post text you can edit. Save the image, copy the text, and post it on LinkedIn.';

  @override
  String get kitAddPhotoFirst => 'Add your photo first';

  @override
  String get kitAddPhotoFirstSub =>
      'The images look much better with your face on them';

  @override
  String get kitLangEnglish => 'English';

  @override
  String get kitLangDanish => 'Dansk';

  @override
  String get kitCreating => 'Creating image…';

  @override
  String get kitRenderFailed => 'Couldn\'t create this image';

  @override
  String get kitSaveImage => 'Save image';

  @override
  String get kitSaving => 'Saving…';

  @override
  String get kitCopyText => 'Copy text';

  @override
  String get kitWriteWithAi => 'Write a personal version with AI';

  @override
  String get kitAiStub => 'AI suggestions arrive in a later phase';

  @override
  String get kitImageSaved => 'Image saved to your photos';

  @override
  String get kitSaveDenied => 'Allow photo access in Settings to save images';

  @override
  String get kitSaveFailed => 'Couldn\'t save the image';

  @override
  String get kitTextCopied => 'Text copied';

  @override
  String get kitFooterNote =>
      'On LinkedIn: start a post, add the image, paste the text. Images are 1200 × 627, LinkedIn\'s recommended size.';

  @override
  String get kitNoTemplates =>
      'The share kit is on its way. Check back when you\'re online.';

  @override
  String kitImageLabel(int n, String label) {
    return 'LinkedIn image $n: $label';
  }

  @override
  String kitPostLabel(int n) {
    return 'Post text $n';
  }

  @override
  String get profileTitle => 'My profile';

  @override
  String get profilePhotoLabel => 'Upload a profile photo';

  @override
  String get profileTapToChange => 'Tap the photo to change it';

  @override
  String get profileAddPhotoHint => 'Add a photo so people recognise you';

  @override
  String get profileName => 'Name';

  @override
  String get profileTitleField => 'Title';

  @override
  String get profileTitlePlaceholder => 'e.g. Head of Media';

  @override
  String get profileCompany => 'Company';

  @override
  String get profileNote =>
      'Name and company come from your ticket. This is what other attendees see.';

  @override
  String get photoSheetTitle => 'Profile photo';

  @override
  String get photoTakePhoto => 'Take a photo';

  @override
  String get photoChooseLibrary => 'Choose from library';

  @override
  String get photoSample => 'Use a sample photo (dev)';

  @override
  String get photoRemove => 'Remove photo';

  @override
  String get photoCropTitle => 'Crop your photo';

  @override
  String get photoUse => 'Use photo';

  @override
  String get photoCropping => 'Cropping…';

  @override
  String get photoUpdated => 'Photo updated';

  @override
  String get photoRemoved => 'Photo removed';

  @override
  String get photoUploadFailed => 'Couldn\'t upload your photo. Try again.';

  @override
  String get photoPermissionDenied =>
      'Allow camera or photo access in Settings to add a photo.';

  @override
  String get photoUnavailable => 'Couldn\'t open that picture';

  @override
  String get venueTitle => 'Venue';

  @override
  String get mapNoFloors => 'The venue map arrives with the final floor plan.';

  @override
  String mapFloorLabel(String floor) {
    return 'Floor plan: $floor';
  }

  @override
  String infoDoorsAndStart(String doors, String start) {
    return 'Doors open $doors. Programme starts $start.';
  }

  @override
  String infoDoorsOnly(String doors) {
    return 'Doors open $doors.';
  }

  @override
  String get infoEmpty => 'Practical info arrives closer to the day.';

  @override
  String get partnersEmpty => 'Partners are announced as contracts sign.';

  @override
  String get partnerVisitWebsite => 'Visit website';

  @override
  String partnerStand(String stand) {
    return 'Stand $stand';
  }

  @override
  String rateSummitThanks(int score) {
    return 'Thanks, you gave $score/10';
  }

  @override
  String rateSummitOneMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You rated $count sessions. One last question',
      one: 'You rated 1 session. One last question',
    );
    return '$_temp0';
  }

  @override
  String get meetSearchPlaceholder => 'Search name or company';

  @override
  String get meetSearchLabel => 'Search attendees';

  @override
  String get hiddenWarning =>
      'The organisers have taken you out of the attendee list. Ask at the help desk if that is wrong.';

  @override
  String get suggestedForYou => 'Suggested for you';

  @override
  String savedContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saved contacts',
      one: '1 saved contact',
    );
    return '$_temp0';
  }

  @override
  String get speaker => 'Speaker';

  @override
  String get request => 'Request';

  @override
  String get wantsToMeet => 'Wants to meet';

  @override
  String get requested => 'Requested';

  @override
  String get met => 'Met';

  @override
  String meetNoMatch(String query) {
    return 'No one matches \"$query\".';
  }

  @override
  String get groupEveryone => 'Everyone';

  @override
  String get meetEmpty => 'The attendee list arrives once you\'re online.';

  @override
  String get requestAMeeting => 'Request a meeting';

  @override
  String get meetingConfirmed => 'Meeting confirmed';

  @override
  String get message => 'Message';

  @override
  String get cancelMeeting => 'Cancel meeting';

  @override
  String wantsToMeetNamed(String firstName) {
    return '$firstName wants to meet';
  }

  @override
  String get accept => 'Accept';

  @override
  String get otherTime => 'Other time';

  @override
  String get meetingAcceptSharesEmail =>
      'Accepting gives them your email address.';

  @override
  String get decline => 'Decline';

  @override
  String get requestSent => 'Request sent';

  @override
  String requestSentBody(String time, String place, String firstName) {
    return '$time, $place. Waiting for $firstName to reply.';
  }

  @override
  String inPeopleIMetSince(String at) {
    return 'In People I met since $at';
  }

  @override
  String get saveToPeopleIMet => 'Save to People I met';

  @override
  String get toastSavedToPeopleIMet => 'Saved to People I met';

  @override
  String toastSavedNamed(String name) {
    return 'Saved $name to People I met';
  }

  @override
  String get toastContactRemoved => 'Removed from People I met';

  @override
  String get toastMeetingConfirmed => 'Meeting confirmed. Added to My day';

  @override
  String get toastDeclined => 'Declined';

  @override
  String toastRequestSent(String firstName) {
    return 'Request sent to $firstName';
  }

  @override
  String toastPairHasOpenMeeting(String firstName) {
    return 'You already have a meeting with $firstName';
  }

  @override
  String get toastTableUnavailable =>
      'No table left there at that time. Pick another place or time.';

  @override
  String get toastSlotUnavailable => 'That time is no longer available.';

  @override
  String get toastRequestFailed => 'The request could not be sent';

  @override
  String get toastChatNotAllowed => 'Chat opens once the meeting is accepted';

  @override
  String get pickATime => 'Pick a time';

  @override
  String slotYouBusy(String time) {
    return '$time, you are busy';
  }

  @override
  String slotThemBusy(String time) {
    return '$time, they are busy';
  }

  @override
  String slotBothFree(String time) {
    return '$time, you are both free';
  }

  @override
  String customTimeLabel(String from, String to) {
    return 'Type a time between $from and $to';
  }

  @override
  String slotsHint(String firstName) {
    return 'Times when you\'re both free. Struck-out times clash with your day or $firstName\'s.';
  }

  @override
  String warnOutsideWindow(String from, String to) {
    return 'Pick a time between $from and $to.';
  }

  @override
  String warnOffStep(int step) {
    return 'Times go in $step-minute steps.';
  }

  @override
  String warnOverlapsDay(String title, String start, String end) {
    return 'Overlaps \"$title\" ($start–$end) in your day. You can still send it.';
  }

  @override
  String warnTheyLookBusy(String firstName) {
    return '$firstName looks busy then. You can still send it.';
  }

  @override
  String get chooseATimeFirst => 'Choose a time first.';

  @override
  String get where => 'Where';

  @override
  String tablesFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tables free',
      one: '1 table free',
    );
    return '$_temp0';
  }

  @override
  String get fullLabel => 'full';

  @override
  String get tablesHeldNote =>
      'Tables are held for 30 minutes once the meeting is accepted.';

  @override
  String get noteLabel => 'Note';

  @override
  String get optional => 'optional';

  @override
  String get notePlaceholder => 'What would you like to talk about?';

  @override
  String get sendRequest => 'Send request';

  @override
  String get noMeeting => 'No meeting';

  @override
  String chatEmpty(String firstName) {
    return 'Say hi, or let $firstName know where you are.';
  }

  @override
  String get send => 'Send';

  @override
  String get exchangeContacts => 'Exchange contacts';

  @override
  String get exchangeContactsSub => 'Scan their code, or let them scan yours';

  @override
  String get scanTab => 'Scan';

  @override
  String get myCodeTab => 'My code';

  @override
  String get pointAtContactCode => 'Point at a contact code';

  @override
  String get simulateScanLabel => 'Prototype: tap to simulate a scan';

  @override
  String get metEveryoneSample => 'You have met everyone in the sample list.';

  @override
  String myCodeShares(String company) {
    return '$company. Shares your name, title, company and email.';
  }

  @override
  String get myCodeSharesNoCompany =>
      'Shares your name, title, company and email.';

  @override
  String get myCodePending => 'Your code arrives once you\'re online.';

  @override
  String get scanUnknownCode => 'That code doesn\'t belong to an attendee';

  @override
  String get scanOwnCode => 'That\'s your own code';

  @override
  String get scanFailed => 'Could not save the contact. Try again.';

  @override
  String get scanNotAContactCode => 'That\'s not a contact code';

  @override
  String get noOneYet => 'No one yet';

  @override
  String get noOneYetBody =>
      'Scan someone\'s contact code to save them here. Faster than swapping cards.';

  @override
  String get exportAllToContacts => 'Export all to contacts';

  @override
  String metAt(String time) {
    return 'Met at $time';
  }

  @override
  String get metAtTheSummit => 'Met at the summit';

  @override
  String get theSummit => 'the summit';

  @override
  String get meetButton => 'Meet';

  @override
  String get vcardTitle => 'Media Summit \'27 contacts';

  @override
  String get vcardEmpty => 'No contacts to export yet';

  @override
  String sponsoredBy(String name) {
    return 'Sponsored by $name';
  }

  @override
  String get yesterday => 'Yesterday';

  @override
  String get justNow => 'now';

  @override
  String get personNotFound => 'This profile is hidden or no longer available.';

  @override
  String get rateHowWasIt => 'How was it?';

  @override
  String get rateRatingLabel => 'Rating';

  @override
  String rateNStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stars',
      one: '1 star',
    );
    return '$_temp0';
  }

  @override
  String get rateTapAStar => 'Tap a star';

  @override
  String get rateStar1 => 'Not for me';

  @override
  String get rateStar2 => 'Below expectations';

  @override
  String get rateStar3 => 'OK';

  @override
  String get rateStar4 => 'Good';

  @override
  String get rateStar5 => 'Excellent';

  @override
  String get rateWhatStoodOut => 'What stood out?';

  @override
  String rateFeedbackTo(String who) {
    return 'Feedback to $who';
  }

  @override
  String get rateFeedbackPlaceholder =>
      'What worked, and what would make it even better?';

  @override
  String get rateSendAnonymously => 'Send anonymously';

  @override
  String rateWontSeeYourName(String name) {
    return 'Neither $name nor the organisers see your name.';
  }

  @override
  String get rateTheyWontSeeYourName =>
      'Neither they nor the organisers see your name.';

  @override
  String get rateReportNote =>
      'Speakers get feedback in a report after the event. The organisers screen out anything abusive.';

  @override
  String get ratePickStarFirst => 'Pick a star rating first.';

  @override
  String get rateSend => 'Send rating';

  @override
  String get rateUpdate => 'Update rating';

  @override
  String get rateTheSpeaker => 'the speaker';

  @override
  String get rateTheSpeakers => 'the speakers';

  @override
  String get rateThePanel => 'the panel';

  @override
  String get rateTheHosts => 'the hosts';

  @override
  String get rateYourRating => 'Your rating';

  @override
  String get rateYourRatingEdit => 'Your rating, edit';

  @override
  String get rateEdit => 'Edit';

  @override
  String get rateButton => 'Rate';

  @override
  String rateCta(String who) {
    return 'Rate it and give $who feedback';
  }

  @override
  String rateSentTo(String who) {
    return 'Sent to $who after the event';
  }

  @override
  String rateSentToAnonymously(String who) {
    return 'Sent to $who anonymously after the event';
  }

  @override
  String get rateSending => 'Sending…';

  @override
  String rateCardSubNamed(String who) {
    return 'Rate it and send $who feedback';
  }

  @override
  String ratePromptTitle(String title) {
    return 'How was $title?';
  }

  @override
  String ratePromptBody(String who) {
    return 'Rate it and send $who feedback. Takes 10 seconds.';
  }

  @override
  String toastThanksMoreToRate(int count) {
    return 'Thanks! $count more to rate';
  }

  @override
  String get toastThanksForFeedback => 'Thanks for the feedback';

  @override
  String get toastRatingNotInAgenda => 'Only sessions in your day can be rated';

  @override
  String get toastRatingWindowClosed => 'Ratings are closed for this session';

  @override
  String myDayToRate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count to rate.',
      one: '1 to rate.',
    );
    return '$_temp0';
  }

  @override
  String get myDayToRateSub => 'Your feedback goes to the speakers.';

  @override
  String get livePoll => 'Live poll';

  @override
  String get pollVoteToSee => 'Vote to see results.';

  @override
  String pollVotesLed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count votes. Results show on the LED wall.',
      one: '1 vote. Results show on the LED wall.',
    );
    return '$_temp0';
  }

  @override
  String get pollClosed => 'The poll is closed.';

  @override
  String get qaTitle => 'Q&A';

  @override
  String qaQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count questions',
      one: '1 question',
    );
    return '$_temp0';
  }

  @override
  String get qaYourQuestion => 'Your question';

  @override
  String get qaSendQuestion => 'Send question';

  @override
  String get qaAskAQuestion => 'Ask a question';

  @override
  String get npsNotAnonymous =>
      'Your answer is not anonymous — the organisers can see it is from you.';

  @override
  String get qaNotAnonymous =>
      'The room sees the question, not your name. The organisers can see who asked.';

  @override
  String qaAskNamed(String name) {
    return 'Ask $name a question';
  }

  @override
  String get qaUpvote => 'Upvote';

  @override
  String get qaYou => 'You';

  @override
  String get qaAnonymous => 'Anonymous';

  @override
  String get qaAnswered => 'Answered';

  @override
  String get qaPinned => 'Pinned';

  @override
  String get qaModeratorNote => 'The moderator picks the top-voted questions.';

  @override
  String get toastQuestionSent => 'Question sent';

  @override
  String get toastQaRateLimited => 'One question every 20 seconds, please';

  @override
  String get toastQaTooLong => 'Keep it under 200 characters';

  @override
  String get toastQaClosed => 'Q&A is closed for this session';

  @override
  String get toastPollAlreadyVoted => 'You already voted';

  @override
  String get toastPollClosed => 'The poll has closed';

  @override
  String get materialsSlides => 'Slides';

  @override
  String get materialsWatchRecording => 'Watch recording';

  @override
  String get materialsRecordingLater => 'Recording after the event';

  @override
  String get materialsOpenFailed => 'Could not open the link';

  @override
  String get npsTitle => 'Rate Media Summit \'27';

  @override
  String get npsSubtitle => 'Helps us make MS28 better';

  @override
  String get npsQuestion =>
      'How likely are you to recommend Media Summit to a colleague?';

  @override
  String get npsNotLikely => 'Not likely';

  @override
  String get npsVeryLikely => 'Very likely';

  @override
  String get npsChangeQuestion => 'What should we change for next year?';

  @override
  String get npsPlaceholder => 'Programme, venue, networking, anything';

  @override
  String get npsPickNumberFirst => 'Pick a number first.';

  @override
  String get toastNpsThanks => 'Thank you, see you at Media Summit \'28';

  @override
  String get prefMeetings => 'Meetings';

  @override
  String get prefMeetingsSub =>
      'Requests, replies and changes to your meetings.';

  @override
  String get prefChat => 'Chat';

  @override
  String get prefChatSub => 'New messages from people you meet.';

  @override
  String get prefBroadcasts => 'Organiser updates';

  @override
  String get prefBroadcastsSub =>
      'Programme changes and news from the organisers.';

  @override
  String get prefSponsored => 'Partner messages';

  @override
  String get prefSponsoredSub => 'A few sponsored messages a day, at most.';

  @override
  String get prefRatingPrompts => 'Rating prompts';

  @override
  String get prefRatingPromptsSub => 'A nudge to rate a session after it ends.';

  @override
  String get prefProgramme => 'Programme changes';

  @override
  String get prefProgrammeSub =>
      'When a session in your day moves, changes room or is cancelled.';

  @override
  String get legalNotice =>
      'Your name and company come from your ticket. Nothing is shared with sponsors unless you have said yes — at ticket purchase or here in the app.';

  @override
  String get legalPolicyLink => 'Privacy policy';

  @override
  String get setupNotificationsTitle => 'Reminders and messages';

  @override
  String get setupNotificationsBody =>
      'We\'ll remind you 10 minutes before each thing in your day, and tell you about meeting requests and messages. Your phone will ask next.';

  @override
  String get setupPartnerTitle => 'Messages from our partners';

  @override
  String get setupPartnerBody =>
      'A few sponsored messages a day at most, and only if you say yes. You can change your mind under More → Settings.';

  @override
  String get safetyAction => 'Report or block';

  @override
  String get safetyTitle => 'Report or block';

  @override
  String get safetyBody =>
      'Reports go to the organisers. The person is never told you reported or blocked them.';

  @override
  String get safetyBlockTitle => 'Block this person';

  @override
  String get safetyBlockBody =>
      'You disappear from each other\'s attendee list, and neither of you can request a meeting or send a message.';

  @override
  String get safetyReasonHarassment => 'Harassment or abuse';

  @override
  String get safetyReasonSpam => 'Spam or selling';

  @override
  String get safetyReasonImpersonation => 'Pretending to be someone else';

  @override
  String get safetyReasonInappropriate => 'Inappropriate content';

  @override
  String get safetyReasonOther => 'Something else';

  @override
  String get safetyNoteHint => 'Anything the organisers should know (optional)';

  @override
  String get safetySend => 'Send report';

  @override
  String get safetySent => 'Thanks. The organisers will look at it.';

  @override
  String get safetyBlocked => 'Blocked. You will not see each other.';

  @override
  String get safetyUnblocked => 'Unblocked.';

  @override
  String get safetyFailed =>
      'Could not send that. Try again when you are online.';

  @override
  String get safetyBlockedListTitle => 'Blocked people';

  @override
  String get safetyBlockedListEmpty => 'You have not blocked anyone.';

  @override
  String get safetyUnblock => 'Unblock';

  @override
  String get prefCriticalNote =>
      'Critical messages from the organisers (safety, major changes) always arrive, whatever you mute.';

  @override
  String sharedWithScannedAt(String time) {
    return 'Scanned at $time';
  }

  @override
  String sharedWithStandScannedAt(String stand, String time) {
    return 'Stand $stand, scanned at $time';
  }

  @override
  String get leadsTitle => 'Leads';

  @override
  String get leadsSub => 'Scan tickets at your stand';

  @override
  String leadsSubCompany(String company) {
    return 'Scan tickets at the $company stand';
  }

  @override
  String leadsStandLine(String company, String stand) {
    return '$company, stand $stand';
  }

  @override
  String get leadsScanTicket => 'Scan a ticket';

  @override
  String get leadsSaving => 'Saving…';

  @override
  String get leadScanTitle => 'Scan the attendee\'s ticket';

  @override
  String get leadScanHint =>
      'The QR on their Ticket tab. Details are shared only if they agreed to it when buying the ticket.';

  @override
  String get simulateMyTicket => 'My ticket';

  @override
  String get leadSaved => 'Lead saved';

  @override
  String get leadSavedNoDetails => 'Asked her';

  @override
  String leadTicketRef(String ref) {
    return 'Ticket $ref';
  }

  @override
  String get leadNoConsent =>
      'This attendee hasn\'t shared their details. The scan counts, but no contact data was passed on.';

  @override
  String get leadNoConsentShort => 'Hasn\'t shared details';

  @override
  String leadScannedAt(String time) {
    return 'Scanned at $time';
  }

  @override
  String get leadNotePlaceholder =>
      'Add a note (what they\'re interested in, follow-up…)';

  @override
  String get leadHot => 'Hot';

  @override
  String get leadWarm => 'Warm';

  @override
  String get leadCold => 'Cold';

  @override
  String get leadTicketNotFound => 'That\'s not a valid Media Summit ticket';

  @override
  String get leadForbidden => 'Lead scanning is for exhibitor staff';

  @override
  String get leadsToday => 'Today\'s leads';

  @override
  String leadsCount(int total, int consented) {
    return '$total scanned, $consented shared details';
  }

  @override
  String get leadsEmptyTitle => 'No leads yet';

  @override
  String get leadsEmptyBody =>
      'Scan an attendee\'s ticket QR to save them here. You get their contact details when they agreed to share them.';

  @override
  String get leadsSearchPlaceholder => 'Search name, company, note';

  @override
  String get leadsExport => 'Export CSV';

  @override
  String get leadsCsvSubject => 'Media Summit \'27 leads';

  @override
  String get leadsExportFailed => 'Export failed, try again';

  @override
  String get checkinTitle => 'Door scan';

  @override
  String get checkinSub => 'Check attendees in at the entrance';

  @override
  String get checkinScanTicket => 'Scan a ticket';

  @override
  String get checkinEnterManually => 'Enter ticket number';

  @override
  String get checkinScanTitle => 'Scan the ticket';

  @override
  String get checkinScanHint =>
      'The QR on the attendee\'s Ticket tab or their confirmation email.';

  @override
  String get checkinManualTitle => 'Ticket number';

  @override
  String get checkinManualSub => 'The code under the QR, e.g. MS27-6F1A2B3C';

  @override
  String get checkinCheckIn => 'Check in';

  @override
  String get checkinStatCheckedIn => 'Checked in';

  @override
  String get checkinStatTickets => 'Tickets';

  @override
  String get checkinStatBound => 'In the app';

  @override
  String get checkinStatThisDevice => 'This device';

  @override
  String checkinWelcome(String time) {
    return 'Checked in at $time. Welcome!';
  }

  @override
  String checkinAlreadyAt(String time) {
    return 'Already checked in at $time';
  }

  @override
  String get checkinNotFound => 'Ticket not found';

  @override
  String get checkinForbidden => 'Door scan is for organisers';

  @override
  String get checkinQueuedTitle => 'Saved offline';

  @override
  String get checkinQueuedBody =>
      'No connection right now. The check-in is queued and sends itself when you\'re back online.';

  @override
  String get checkinQueuedFailed =>
      'A queued check-in was rejected by the server';

  @override
  String get checkinEmptyTitle => 'Ready to scan';

  @override
  String get checkinEmptyBody =>
      'Scan a ticket to check the attendee in. Each result shows name, company and ticket type.';

  @override
  String get onboardStaffLink => 'I\'m exhibitor staff / organiser';

  @override
  String get onboardStaffTitle => 'Staff sign-in';

  @override
  String get onboardStaffIntro =>
      'Use the work email the organisers registered for you. We\'ll send a 6-digit code.';

  @override
  String get forcedUpdateTitle => 'Update the app';

  @override
  String get forcedUpdateBody =>
      'This version is too old to talk to the summit servers. Install the latest update to continue.';

  @override
  String get forcedUpdateCta => 'Open the store';

  @override
  String get devOffline => 'Offline (mock)';

  @override
  String get devOfflineSub =>
      'No network: screens read the cache, writes wait in the outbox.';

  @override
  String starsOutOfFive(int count) {
    return '$count of 5 stars';
  }

  @override
  String get consentStep => 'Step 2 of 3';

  @override
  String get consentTitle => 'What you share';

  @override
  String get consentIntro =>
      'Your ticket terms cover what the other attendees can see. Everything beyond that is yours to decide.';

  @override
  String get consentDirectoryBody =>
      'Everyone is in the attendee list with their name, title and company — that is what the ticket terms cover. If you would rather not be on it, you can ask us to take you off, under More → Settings.';

  @override
  String get consentProfileBody =>
      'Your photo, what you work with and your interests are on your card only because you put them there. Each has its own switch under More → Settings.';

  @override
  String get consentLeadsBody =>
      'Your email address is never on the list. A stand that scans your badge asks you first, right here on your phone, and nothing leaves until you say yes to that stand. Accepting a meeting shares it with that one person.';

  @override
  String get consentMessagesBody =>
      'We send you what you need to get through the day. Messages from our partners are a separate yes — you choose, and you can change your mind at any time.';

  @override
  String get consentRecordingBody =>
      'Photos and video are taken at the event. Wide shots may be used afterwards; if you are filmed or interviewed up close, you are asked first.';

  @override
  String get consentFootnote =>
      'STEP A/S (CVR 25506227) is the data controller. Under More → Settings you can see who holds your details, ask for a copy of your data, and change any of this.';

  @override
  String get leadSharingTitle => 'Share my details with stands';

  @override
  String get leadSharingSubtitle =>
      'A stand that scans your ticket gets your name, title, company and email.';

  @override
  String get leadSharingFromTicket =>
      'You answered this when you bought your ticket, so it cannot be changed here. Ask at the help desk if you want it changed.';

  @override
  String get leadSharingNotAsked => 'You have not answered this yet.';

  @override
  String get safetyReasonLabel => 'What happened?';

  @override
  String get safetyNoteLabel => 'Tell the organisers more';

  @override
  String get safetyPickReason => 'Choose what happened first.';

  @override
  String get safetyBlockCta => 'Block';

  @override
  String safetyBlockedSince(String date) {
    return 'Blocked $date';
  }

  @override
  String get safetyBlockedListNote =>
      'They cannot see you either, and they are not told. Unblocking brings them back to the attendee list.';

  @override
  String get safetyQueued => 'Filed. It is sent as soon as you are online.';

  @override
  String get safetyBlockedListSub =>
      'Who you cannot see, and who cannot see you.';

  @override
  String get consentAcknowledge => 'Got it';

  @override
  String get leadSharingPerScan =>
      'A stand that scans your badge asks you first, right here on your phone. Nothing leaves until you say yes to that stand.';

  @override
  String get leadRequestsTitle => 'Requests';

  @override
  String get leadRequestsIntro =>
      'Stands you visited that have scanned your badge. Nothing is shared until you answer.';

  @override
  String get leadRequestsEmpty => 'No stand is waiting for an answer.';

  @override
  String get leadRequestsEmptyBody =>
      'When you visit a stand and they scan your badge, their request appears here.';

  @override
  String get leadRequestTitle => 'Share your details?';

  @override
  String leadRequestBody(String company) {
    return '$company scanned your badge at their stand. They have your ticket number and nothing else until you decide.';
  }

  @override
  String get leadRequestWhatTheyGet => 'What they would get';

  @override
  String get leadRequestFinal =>
      'Your answer is final for this stand. If you say yes, you cannot take it back afterwards.';

  @override
  String get leadRequestApprove => 'Yes, share';

  @override
  String get leadRequestDecline => 'No thanks';

  @override
  String leadRequestShared(String company) {
    return 'Shared with $company';
  }

  @override
  String get leadRequestRefused => 'Not shared';

  @override
  String get leadRequestOffline =>
      'Saved. It is sent when you have signal again.';

  @override
  String leadRequestScannedAt(String time) {
    return 'Scanned at $time';
  }

  @override
  String leadRequestBannerOne(String company) {
    return '$company would like your details';
  }

  @override
  String leadRequestBannerMany(int count) {
    return '$count stands would like your details';
  }

  @override
  String get leadRequestBannerAction => 'Answer';

  @override
  String get leadRequestFieldEmail => 'Email';

  @override
  String get leadPending =>
      'We\'ve asked her. She decides on her own phone — her details appear here if she says yes.';

  @override
  String get leadPendingShort => 'Waiting for her';

  @override
  String get leadDeclined =>
      'She chose not to share her details. The scan still counts.';

  @override
  String get leadDeclinedShort => 'Declined';

  @override
  String get leadNoAccount =>
      'She hasn\'t opened the app yet, so there was nobody to ask. Scan her again once she has.';

  @override
  String get leadNoAccountShort => 'Not in the app yet';

  @override
  String leadsCountPending(int total, int shared, int waiting) {
    return '$total scanned · $shared shared · $waiting waiting';
  }
}
