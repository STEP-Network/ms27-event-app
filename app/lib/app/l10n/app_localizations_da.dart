// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Danish (`da`).
class AppLocalizationsDa extends AppLocalizations {
  AppLocalizationsDa([String locale = 'da']) : super(locale);

  @override
  String suggestionSharedSessions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fælles sessioner',
      one: '1 fælles session',
    );
    return '$_temp0';
  }

  @override
  String suggestionWorksIn(String workType) {
    return 'Arbejder i $workType';
  }

  @override
  String get appTitle => 'Media Summit \'27';

  @override
  String get tabProgram => 'Program';

  @override
  String get tabMyDay => 'Mit program';

  @override
  String get tabTicket => 'Billet';

  @override
  String get tabMeet => 'Mød';

  @override
  String get tabMore => 'Mere';

  @override
  String get back => 'Tilbage';

  @override
  String get close => 'Luk';

  @override
  String get undo => 'Fortryd';

  @override
  String get change => 'Skift';

  @override
  String get cancel => 'Annullér';

  @override
  String get remove => 'Fjern';

  @override
  String get ok => 'OK';

  @override
  String get partners => 'Partnere';

  @override
  String get partnersStripLabel => 'Partnere';

  @override
  String get onboardFindYourTicket => 'Find din billet';

  @override
  String get onboardEmailLabel => 'E-mail brugt til din billet';

  @override
  String get onboardEmailPlaceholder => 'navn@firma.dk';

  @override
  String get onboardTicketNumberLabel => 'Billetnummer';

  @override
  String get onboardEmailError => 'Indtast den e-mail, du købte billetten med.';

  @override
  String get onboardFindMyTicket => 'Find min billet';

  @override
  String get onboardFinding => 'Finder din billet…';

  @override
  String get onboardScanConfirmation => 'Scan billetbekræftelse';

  @override
  String get onboardMockNote =>
      'Udviklingsbuild: alle e-mails virker. I den rigtige app slår vi din billet op i ConferenceManager.';

  @override
  String get onboardScanSoonTitle => 'Scanning kommer i næste fase';

  @override
  String get onboardScanSoonBody =>
      'Brug indtil videre den e-mail, du købte billetten med.';

  @override
  String ticketFoundWelcome(String firstName) {
    return 'Billet fundet. Velkommen, $firstName';
  }

  @override
  String get setupStep => 'Trin 3 af 3';

  @override
  String get setupTitle => 'Gør den til din';

  @override
  String get setupIntro =>
      'Fortæl lidt om dig selv. Så fremhæver vi sessioner og personer for dig. Kan ændres når som helst under Mere.';

  @override
  String get setupWorkAt => 'Jeg arbejder hos';

  @override
  String get setupInterestedIn => 'Jeg interesserer mig for';

  @override
  String get setupPrivacy => 'Dit privatliv';

  @override
  String get visibleTitle => 'Vis mig i deltagerlisten';

  @override
  String get visibleSubtitle => 'Andre kan finde dig og foreslå møder.';

  @override
  String get fieldTitleTitle => 'Vis min jobtitel';

  @override
  String get fieldTitleSubtitle =>
      'Din titel står på dit kort i deltagerlisten.';

  @override
  String get fieldCompanyTitle => 'Vis mit firma';

  @override
  String get fieldCompanySubtitle =>
      'Dit firma står på dit kort i deltagerlisten.';

  @override
  String get fieldPhotoTitle => 'Vis mit billede';

  @override
  String get fieldPhotoSubtitle => 'Uden det ser andre dine initialer.';

  @override
  String get fieldWorkTypeTitle => 'Vis hvad jeg arbejder med';

  @override
  String get fieldWorkTypeSubtitle =>
      'Det er også sådan andre finder dig, når de filtrerer deltagerlisten på branche.';

  @override
  String get fieldInterestsTitle => 'Vis mine interesser';

  @override
  String get fieldInterestsSubtitle =>
      'De står på dit kort og hjælper appen med at foreslå folk, det er værd at møde.';

  @override
  String get directoryObjectTitle => 'Tag mig af deltagerlisten';

  @override
  String get directoryObjectSubtitle =>
      'Du bliver i appen og kan stadig bruge det hele. Andre deltagere, sponsorer og udstillere holder op med at kunne se dig.';

  @override
  String get directoryObjectConfirmTitle =>
      'Skal vi tage dig af deltagerlisten?';

  @override
  String get directoryObjectConfirmBody =>
      'Du forsvinder fra listen med det samme. Vi giver også besked til de sponsorer, der allerede har fået den — det gøres af et menneske, så det kan tage en dag eller to.\n\nDet kan ikke fortrydes i appen. Skriv til info@mediasummit.io, hvis du ombestemmer dig.';

  @override
  String get directoryObjectConfirm => 'Tag mig af';

  @override
  String get directoryObjectDone => 'Du har bedt om at stå af deltagerlisten.';

  @override
  String get directoryObjectDoneBody =>
      'Du er af den nu. Vi giver besked til de sponsorer, der allerede havde den.';

  @override
  String get fieldsHiddenNote =>
      'Du er skjult i deltagerlisten, så disse gør ingen forskel, før du slår den til igen.';

  @override
  String get setupShowMyProgram => 'Vis mit program';

  @override
  String get setupSkip => 'Spring over';

  @override
  String get toastVisible => 'Du er synlig for deltagere';

  @override
  String get toastHidden => 'Du står ikke på deltagerlisten';

  @override
  String get programTitle => 'Program';

  @override
  String get venueMap => 'Kort over stedet';

  @override
  String get inbox => 'Indbakke';

  @override
  String get programSearchPlaceholder => 'Søg sessioner, talere, lokaler';

  @override
  String get programSearchLabel => 'Søg i programmet';

  @override
  String get clearSearch => 'Ryd søgning';

  @override
  String get filterAll => 'Alle';

  @override
  String get filterForYou => 'Til dig';

  @override
  String get filterMain => 'Main';

  @override
  String get filterBreakouts => 'Breakouts';

  @override
  String get filterMasterclass => 'Masterclass';

  @override
  String get programMasterclassNote =>
      'På 1. sal med begrænsede pladser. Book for at sikre din plads.';

  @override
  String programForYouNote(String interests) {
    return 'Matchet til $interests.';
  }

  @override
  String programNoMatch(String query) {
    return 'Ingen sessioner matcher \"$query\"';
  }

  @override
  String get programNoMatchHint =>
      'Prøv et talernavn, et lokale som Charlie eller en scene.';

  @override
  String get programEmpty => 'Intet her endnu.';

  @override
  String nextInYourDay(int minutes) {
    return 'Næste i dit program, om $minutes min';
  }

  @override
  String get live => 'Live';

  @override
  String liveUntil(String place, String time) {
    return '$place, indtil $time. Q&A åben';
  }

  @override
  String get forYou => 'Til dig';

  @override
  String get mainStage => 'Main Stage';

  @override
  String get masterclass => 'Masterclass';

  @override
  String masterclassRoom(String room) {
    return 'Masterclass, $room';
  }

  @override
  String get breakTag => 'Pause';

  @override
  String get meetingTag => 'Møde';

  @override
  String get youreBooked => 'Du er booket';

  @override
  String get fullWaitlistOpen => 'Fuldt, venteliste åben';

  @override
  String get fullYoureWaiting => 'Fuldt, du er på ventelisten';

  @override
  String seatsLeftOf(int left, int capacity) {
    return '$left af $capacity pladser tilbage';
  }

  @override
  String get overlapsYourDay => 'Overlapper dit program';

  @override
  String get book => 'Book';

  @override
  String get booked => 'Booket';

  @override
  String get full => 'Fuldt';

  @override
  String get waiting => 'Venter';

  @override
  String get addToMyDay => 'Føj til Mit program';

  @override
  String get removeFromMyDay => 'Fjern fra Mit program';

  @override
  String addToMyDayLabel(String title) {
    return 'Føj til Mit program: $title';
  }

  @override
  String removeFromMyDayLabel(String title) {
    return 'Fjern fra Mit program: $title';
  }

  @override
  String get inMyDay => 'I Mit program';

  @override
  String programDemoNote(String clock) {
    return 'Eksempelprogram. Eventets ur: $clock. Skift det under Mere.';
  }

  @override
  String get afterTheEvent => 'efter eventet';

  @override
  String get toastAddedToMyDay => 'Føjet til Mit program';

  @override
  String toastAddedOverlaps(String title) {
    return 'Tilføjet. Overlapper $title';
  }

  @override
  String get toastRemovedFromMyDay => 'Fjernet fra Mit program';

  @override
  String get toastSeatBooked => 'Plads booket';

  @override
  String toastSeatBookedOverlaps(String title) {
    return 'Plads booket. Overlapper $title';
  }

  @override
  String get toastSeatCancelled => 'Plads annulleret';

  @override
  String get toastOnWaitlist => 'Du er på ventelisten';

  @override
  String get toastMeetingCancelled => 'Møde aflyst';

  @override
  String get toastSessionFull => 'Sessionen blev desværre lige fyldt op';

  @override
  String get sessionOverlaps => 'Overlapper';

  @override
  String get sessionWouldOverlap => 'Ville overlappe';

  @override
  String sessionOverlapsDetail(
    String verb,
    String title,
    String from,
    String to,
    String more,
  ) {
    return '$verb $title ($from–$to)$more i dit program.';
  }

  @override
  String andNMore(int count) {
    return ' og $count mere';
  }

  @override
  String get yourSeatIsBooked => 'Din plads er booket';

  @override
  String seatsLeft(int left) {
    String _temp0 = intl.Intl.pluralLogic(
      left,
      locale: localeName,
      other: '$left pladser tilbage',
      one: '1 plads tilbage',
    );
    return '$_temp0';
  }

  @override
  String bookedOfCapacity(int booked, int capacity) {
    return '$booked af $capacity booket';
  }

  @override
  String get cancelMySeat => 'Annullér min plads';

  @override
  String get cancelFreesSeat => 'Annullering frigiver pladsen til ventelisten.';

  @override
  String get bookASeat => 'Book plads';

  @override
  String get bookingAddsToMyDay => 'Booking føjer den til Mit program.';

  @override
  String get leaveWaitlist => 'Forlad venteliste';

  @override
  String get waitlistPushNote =>
      'Vi sender en push, hvis en plads bliver ledig.';

  @override
  String get joinWaitlist => 'Tilmeld venteliste';

  @override
  String peopleWaiting(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personer venter.',
      one: '1 person venter.',
    );
    return '$_temp0';
  }

  @override
  String get about => 'Om';

  @override
  String get showOnMap => 'Vis på kortet';

  @override
  String placeMasterclass(String room) {
    return '$room, 1. sal';
  }

  @override
  String get placeMainStage => 'Main Stage, Hal A';

  @override
  String placeTrackStage(String track) {
    return '$track-scenen';
  }

  @override
  String get myDayTitle => 'Mit program';

  @override
  String myDayItemsPlanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punkter planlagt',
      one: '1 punkt planlagt',
      zero: 'Intet planlagt endnu',
    );
    return '$_temp0';
  }

  @override
  String myDayNext(String title, String time) {
    return '. Næste: $title kl. $time';
  }

  @override
  String get addToCalendar => 'Føj til kalender';

  @override
  String get addToCalendarStub =>
      'I den rigtige app føjer dette dit program til din kalender';

  @override
  String get myDayEmptyTitle => 'Intet planlagt endnu';

  @override
  String get myDayEmptyBody =>
      'Tryk på plus ved en session for at sammensætte dit program.';

  @override
  String get openTheProgram => 'Åbn programmet';

  @override
  String itemsOverlap(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count punkter overlapper',
      one: '1 punkt overlapper',
    );
    return '$_temp0';
  }

  @override
  String get itemsOverlapHint =>
      'Fjern det, du springer over, direkte i listen nedenfor.';

  @override
  String get remindersOnNote =>
      'Påmindelser slået til: vi giver dig et prik 10 min før hvert punkt.';

  @override
  String nowLabel(String time) {
    return 'Nu $time';
  }

  @override
  String get overlaps => 'Overlapper';

  @override
  String meetingWith(String where) {
    return 'Møde, $where';
  }

  @override
  String get ticketSummitPass => 'Summit-pas';

  @override
  String get ticketWorksOffline => 'Virker offline';

  @override
  String get ticketDate => 'Dato';

  @override
  String get ticketDoors => 'Dørene åbner';

  @override
  String get ticketShowAtEntrance =>
      'Vis denne ved indgangen. Vi skruer op for lysstyrken.';

  @override
  String get ticketFindYourWay => 'Find vej: kort over stedet';

  @override
  String get practicalInfo => 'Praktisk info';

  @override
  String get appleWallet => 'Apple Wallet';

  @override
  String get walletStub => 'Wallet-pas kommer med den rigtige app';

  @override
  String get moreTitle => 'Mere';

  @override
  String get editProfile => 'Redigér profil';

  @override
  String get addPhotoToProfile => 'Tilføj et foto til din profil';

  @override
  String get shareOnLinkedIn => 'Del på LinkedIn';

  @override
  String get shareOnLinkedInSub => '5 færdige opslag med dit foto';

  @override
  String unreadCount(int count) {
    return '$count ulæste';
  }

  @override
  String get allCaughtUp => 'Alt er læst';

  @override
  String get practicalInfoSub => 'Transport, wifi, garderobe';

  @override
  String get venueMapSub => 'Scener og lokaler';

  @override
  String get peopleIMet => 'Folk jeg har mødt';

  @override
  String savedCount(int count) {
    return '$count gemte';
  }

  @override
  String get partnersSub => 'Sponsorer og udstillere';

  @override
  String get rateSummit => 'Bedøm Media Summit \'27';

  @override
  String get rateSummitSub => 'Tager 20 sekunder';

  @override
  String get settingsAndPrivacy => 'Indstillinger og privatliv';

  @override
  String get settingsSub => 'Udseende, interesser, synlighed, påmindelser';

  @override
  String get prototypeControls => 'Prototypekontroller';

  @override
  String get eventClock => 'Eventets ur';

  @override
  String get eventClockHint =>
      'Spring gennem dagen for at se live-rækker, næste punkt og tilstande efter eventet.';

  @override
  String clockSetTo(String label) {
    return 'Uret sat til $label';
  }

  @override
  String get signOutAndReset => 'Log ud og nulstil';

  @override
  String get designGallery => 'Designsystem-galleri';

  @override
  String get appearance => 'Udseende';

  @override
  String get themeLight => 'Lys';

  @override
  String get themeDark => 'Mørk';

  @override
  String get themeSystem => 'Følg telefonen';

  @override
  String get interests => 'Interesser';

  @override
  String get notifications => 'Notifikationer';

  @override
  String get sessionReminders => 'Sessionspåmindelser';

  @override
  String get sessionRemindersSub =>
      '10 minutter før hvert punkt i Mit program.';

  @override
  String get privacy => 'Privatliv';

  @override
  String get meetTitle => 'Mød';

  @override
  String get scanAPerson => 'Scan en person';

  @override
  String get speakerToBeAnnounced => 'Taler annonceres senere';

  @override
  String get galleryTitle => 'Designgalleri';

  @override
  String get onboardScanPrimary => 'Scan billetbekræftelse';

  @override
  String get onboardScanHint =>
      'Peg kameraet mod QR-koden på din billetbekræftelse.';

  @override
  String get onboardFindByEmail => 'Find min billet via e-mail';

  @override
  String get onboardEmailIntro =>
      'Vi sender en 6-cifret kode til den e-mail, du købte billetten med.';

  @override
  String get onboardSendCode => 'Send kode';

  @override
  String get onboardSending => 'Sender…';

  @override
  String get onboardCodeTitle => 'Indtast din kode';

  @override
  String onboardCodeIntro(String email) {
    return 'Vi har sendt en 6-cifret kode til $email. Den udløber om 10 minutter.';
  }

  @override
  String get onboardCodeLabel => '6-cifret kode';

  @override
  String get onboardVerify => 'Bekræft';

  @override
  String get onboardVerifying => 'Tjekker…';

  @override
  String get onboardResend => 'Send kode igen';

  @override
  String onboardResendIn(int seconds) {
    return 'Send kode igen om $seconds s';
  }

  @override
  String get onboardCodeResent => 'Vi har sendt en ny kode';

  @override
  String get onboardUseDifferentEmail => 'Brug en anden e-mail';

  @override
  String get onboardErrorInvalidCode =>
      'Koden er ikke rigtig. Tjek e-mailen og prøv igen.';

  @override
  String get onboardErrorRateLimited => 'For mange forsøg. Bed om en ny kode.';

  @override
  String get onboardErrorTicketNotFound =>
      'Vi kunne ikke finde en billet til den bekræftelse. Prøv den e-mail, du købte den med.';

  @override
  String onboardErrorRebind(String email) {
    return 'Billetten er allerede i brug på en anden telefon. Vi har sendt en kode til $email. Indtast den e-mail for at fortsætte.';
  }

  @override
  String get onboardErrorNetwork =>
      'Ingen forbindelse. Tjek dit internet og prøv igen.';

  @override
  String get onboardErrorGeneric => 'Noget gik galt. Prøv igen.';

  @override
  String onboardDevNote(String code) {
    return 'Udviklingsbuild: enhver e-mail virker, koden er $code.';
  }

  @override
  String get scanTitle => 'Scan din billetbekræftelse';

  @override
  String get scanHint =>
      'Hold QR-koden fra din bekræftelsesmail eller PDF inden for rammen.';

  @override
  String get scanCameraDeniedTitle => 'Kameraadgang er slået fra';

  @override
  String get scanCameraDeniedBody =>
      'Giv adgang til kameraet i Indstillinger for at scanne din billet, eller find den via e-mail.';

  @override
  String get scanOpenSettings => 'Åbn Indstillinger';

  @override
  String get scanCameraUnavailable =>
      'Ingen kamera på denne enhed. Find din billet via e-mail i stedet.';

  @override
  String get scanTorch => 'Lommelygte';

  @override
  String get toastSignedInElsewhere => 'Logget ind på en anden enhed';

  @override
  String get toastSessionEnded =>
      'Din session udløb. Find din billet igen for at fortsætte.';

  @override
  String get toastSaveFailed =>
      'Kunne ikke gemme dine ændringer. Vi beholder det, der er på din telefon.';

  @override
  String get toastWaitlistedInstead =>
      'Pladsen blev lige taget. Du er på ventelisten.';

  @override
  String get toastBookingClosed => 'Booking til denne session er lukket';

  @override
  String get offlineCachedProgramme => 'Offline, viser gemt program';

  @override
  String get language => 'Sprog';

  @override
  String get languageSystem => 'System';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageDanish => 'Dansk';

  @override
  String get sharedWith => 'Delt med';

  @override
  String get sharedWithEmpty =>
      'Ingen stande har dine oplysninger endnu. Scanninger på partnerstande vises her.';

  @override
  String get sharedWithNote =>
      'En stand får kun dine oplysninger, når du siger ja til netop den stand i appen. Et ja kan ikke fortrydes bagefter — udstillere behandler dine oplysninger efter deres egen privatlivspolitik.';

  @override
  String get account => 'Konto';

  @override
  String get signOut => 'Log ud';

  @override
  String get deleteAccount => 'Slet min konto';

  @override
  String get deleteAccountTitle => 'Slet din konto?';

  @override
  String get exportMyData => 'Hent mine data';

  @override
  String get exportMyDataSub =>
      'Alt hvad appen har om dig, som en fil du kan gemme.';

  @override
  String get exportMyDataSubject => 'Mine Media Summit \'27-data';

  @override
  String get exportMyDataFailed =>
      'Filen kunne ikke laves. Prøv igen, når du er online.';

  @override
  String get deleteAccountBody =>
      'Din profil, dit program, dine møder og beskeder fjernes fra appen med det samme og slettes inden 30 dage. Din billet er stadig gyldig.';

  @override
  String get deleteAccountConfirm => 'Slet konto';

  @override
  String get deleteAccountDone => 'Din konto er slettet';

  @override
  String get deleteAccountFailed =>
      'Vi kunne ikke slette din konto. Prøv igen senere.';

  @override
  String versionFooter(String version, String build) {
    return 'Media Summit \'27-app $version ($build)';
  }

  @override
  String get waitlistClosed => 'Ventelisten er lukket for denne session';

  @override
  String get calendarShared => 'Dit program er klar til din kalender';

  @override
  String get calendarEmpty => 'Føj noget til Mit program først';

  @override
  String get icsTitle => 'Media Summit \'27';

  @override
  String get kitCardTitle => 'Fortæl dit netværk, at du kommer';

  @override
  String get kitCardSub => '5 LinkedIn-opslag med dit foto, klar til at dele';

  @override
  String get dismiss => 'Luk';

  @override
  String rateCardTitle(String title) {
    return 'Hvordan var \"$title\"?';
  }

  @override
  String rateCardMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessioner at bedømme. ',
      one: '1 session at bedømme. ',
    );
    return '$_temp0';
  }

  @override
  String get ticketNumberPending => 'Billetnummeret følger med dit pas';

  @override
  String reminderTitle(int minutes, String title) {
    return 'Starter om $minutes min: $title';
  }

  @override
  String get reminderChannelName => 'Sessionspåmindelser';

  @override
  String get reminderChannelDescription =>
      '10 minutter før hvert punkt i Mit program';

  @override
  String get reminderInboxTitle => 'Starter snart';

  @override
  String get signedInElsewhere => 'Logget ind på en anden enhed';

  @override
  String get pushChannelMeetingsName => 'Møder';

  @override
  String get pushChannelMeetingsDescription =>
      'Mødeanmodninger, svar og ændringer';

  @override
  String get pushChannelChatName => 'Chat';

  @override
  String get pushChannelChatDescription => 'Beskeder fra folk, du mødes med';

  @override
  String get pushChannelBroadcastsName => 'Nyt fra arrangørerne';

  @override
  String get pushChannelBroadcastsDescription =>
      'Programændringer og meddelelser fra arrangørerne';

  @override
  String get pushChannelSponsoredName => 'Partnerbeskeder';

  @override
  String get pushChannelSponsoredDescription =>
      'Lejlighedsvise beskeder fra eventets partnere';

  @override
  String get pushChannelRatingPromptsName => 'Bedømmelser';

  @override
  String get pushChannelRatingPromptsDescription =>
      'Bedøm en session, når den er slut';

  @override
  String get pushChannelSystemName => 'Konto og system';

  @override
  String get pushChannelSystemDescription => 'Besked om login, billet og drift';

  @override
  String get inboxEmpty => 'Intet her endnu';

  @override
  String get inboxEmptyBody =>
      'Påmindelser, pladsopdateringer og beskeder fra arrangørerne lander her.';

  @override
  String get markAllRead => 'Markér alle som læst';

  @override
  String get kitIntro =>
      'Fem færdige billeder med dit foto, hver med en opslagstekst du kan redigere. Gem billedet, kopiér teksten og slå det op på LinkedIn.';

  @override
  String get kitAddPhotoFirst => 'Tilføj dit foto først';

  @override
  String get kitAddPhotoFirstSub =>
      'Billederne bliver meget bedre med dit ansigt på';

  @override
  String get kitLangEnglish => 'English';

  @override
  String get kitLangDanish => 'Dansk';

  @override
  String get kitCreating => 'Laver billede…';

  @override
  String get kitRenderFailed => 'Billedet kunne ikke laves';

  @override
  String get kitSaveImage => 'Gem billede';

  @override
  String get kitSaving => 'Gemmer…';

  @override
  String get kitCopyText => 'Kopiér tekst';

  @override
  String get kitWriteWithAi => 'Skriv en personlig version med AI';

  @override
  String get kitAiStub => 'AI-forslag kommer i en senere fase';

  @override
  String get kitImageSaved => 'Billedet er gemt i dine fotos';

  @override
  String get kitSaveDenied =>
      'Giv adgang til fotos i Indstillinger for at gemme billeder';

  @override
  String get kitSaveFailed => 'Billedet kunne ikke gemmes';

  @override
  String get kitTextCopied => 'Tekst kopieret';

  @override
  String get kitFooterNote =>
      'På LinkedIn: start et opslag, tilføj billedet, indsæt teksten. Billederne er 1200 × 627, LinkedIns anbefalede størrelse.';

  @override
  String get kitNoTemplates =>
      'Delingspakken er på vej. Kig forbi igen, når du er online.';

  @override
  String kitImageLabel(int n, String label) {
    return 'LinkedIn-billede $n: $label';
  }

  @override
  String kitPostLabel(int n) {
    return 'Opslagstekst $n';
  }

  @override
  String get profileTitle => 'Min profil';

  @override
  String get profilePhotoLabel => 'Upload et profilbillede';

  @override
  String get profileTapToChange => 'Tryk på billedet for at skifte det';

  @override
  String get profileAddPhotoHint =>
      'Tilføj et billede, så folk kan genkende dig';

  @override
  String get profileName => 'Navn';

  @override
  String get profileTitleField => 'Titel';

  @override
  String get profileTitlePlaceholder => 'f.eks. Head of Media';

  @override
  String get profileCompany => 'Virksomhed';

  @override
  String get profileNote =>
      'Navn og virksomhed kommer fra din billet. Det er det, andre deltagere ser.';

  @override
  String get photoSheetTitle => 'Profilbillede';

  @override
  String get photoTakePhoto => 'Tag et billede';

  @override
  String get photoChooseLibrary => 'Vælg fra biblioteket';

  @override
  String get photoSample => 'Brug et eksempelbillede (dev)';

  @override
  String get photoRemove => 'Fjern billede';

  @override
  String get photoCropTitle => 'Beskær dit billede';

  @override
  String get photoUse => 'Brug billede';

  @override
  String get photoCropping => 'Beskærer…';

  @override
  String get photoUpdated => 'Billedet er opdateret';

  @override
  String get photoRemoved => 'Billedet er fjernet';

  @override
  String get photoUploadFailed => 'Billedet kunne ikke uploades. Prøv igen.';

  @override
  String get photoPermissionDenied =>
      'Giv adgang til kamera eller fotos i Indstillinger for at tilføje et billede.';

  @override
  String get photoUnavailable => 'Billedet kunne ikke åbnes';

  @override
  String get venueTitle => 'Stedet';

  @override
  String get mapNoFloors =>
      'Kortet kommer sammen med den endelige plantegning.';

  @override
  String mapFloorLabel(String floor) {
    return 'Plantegning: $floor';
  }

  @override
  String infoDoorsAndStart(String doors, String start) {
    return 'Dørene åbner $doors. Programmet starter $start.';
  }

  @override
  String infoDoorsOnly(String doors) {
    return 'Dørene åbner $doors.';
  }

  @override
  String get infoEmpty => 'Praktisk info kommer tættere på dagen.';

  @override
  String get partnersEmpty =>
      'Partnere offentliggøres, efterhånden som aftalerne lander.';

  @override
  String get partnerVisitWebsite => 'Besøg hjemmeside';

  @override
  String partnerStand(String stand) {
    return 'Stand $stand';
  }

  @override
  String rateSummitThanks(int score) {
    return 'Tak, du gav $score/10';
  }

  @override
  String rateSummitOneMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Du har bedømt $count sessioner. Et sidste spørgsmål',
      one: 'Du har bedømt 1 session. Et sidste spørgsmål',
    );
    return '$_temp0';
  }

  @override
  String get meetSearchPlaceholder => 'Søg på navn eller firma';

  @override
  String get meetSearchLabel => 'Søg blandt deltagere';

  @override
  String get hiddenWarning =>
      'Arrangørerne har taget dig ud af deltagerlisten. Spørg ved informationen, hvis det er en fejl.';

  @override
  String get suggestedForYou => 'Foreslået til dig';

  @override
  String savedContacts(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gemte kontakter',
      one: '1 gemt kontakt',
    );
    return '$_temp0';
  }

  @override
  String get speaker => 'Taler';

  @override
  String get request => 'Anmod';

  @override
  String get wantsToMeet => 'Vil mødes';

  @override
  String get requested => 'Afventer svar';

  @override
  String get met => 'Mødt';

  @override
  String meetNoMatch(String query) {
    return 'Ingen matcher \"$query\".';
  }

  @override
  String get groupEveryone => 'Alle';

  @override
  String get meetEmpty => 'Deltagerlisten kommer, når du er online.';

  @override
  String get requestAMeeting => 'Anmod om et møde';

  @override
  String get meetingConfirmed => 'Møde bekræftet';

  @override
  String get message => 'Besked';

  @override
  String get cancelMeeting => 'Aflys møde';

  @override
  String wantsToMeetNamed(String firstName) {
    return '$firstName vil mødes';
  }

  @override
  String get accept => 'Acceptér';

  @override
  String get otherTime => 'Andet tidspunkt';

  @override
  String get meetingAcceptSharesEmail =>
      'Takker du ja, får de din mailadresse.';

  @override
  String get decline => 'Afvis';

  @override
  String get requestSent => 'Forespørgsel sendt';

  @override
  String requestSentBody(String time, String place, String firstName) {
    return '$time, $place. Venter på svar fra $firstName.';
  }

  @override
  String inPeopleIMetSince(String at) {
    return 'I Folk jeg har mødt siden $at';
  }

  @override
  String get saveToPeopleIMet => 'Gem i Folk jeg har mødt';

  @override
  String get toastSavedToPeopleIMet => 'Gemt i Folk jeg har mødt';

  @override
  String toastSavedNamed(String name) {
    return '$name er gemt i Folk jeg har mødt';
  }

  @override
  String get toastContactRemoved => 'Fjernet fra Folk jeg har mødt';

  @override
  String get toastMeetingConfirmed => 'Møde bekræftet. Føjet til Mit program';

  @override
  String get toastDeclined => 'Afvist';

  @override
  String toastRequestSent(String firstName) {
    return 'Forespørgsel sendt til $firstName';
  }

  @override
  String toastPairHasOpenMeeting(String firstName) {
    return 'Du har allerede et møde med $firstName';
  }

  @override
  String get toastTableUnavailable =>
      'Ingen ledige borde der på det tidspunkt. Vælg et andet sted eller tidspunkt.';

  @override
  String get toastSlotUnavailable => 'Det tidspunkt er ikke længere ledigt.';

  @override
  String get toastRequestFailed => 'Forespørgslen kunne ikke sendes';

  @override
  String get toastChatNotAllowed => 'Chatten åbner, når mødet er accepteret';

  @override
  String get pickATime => 'Vælg et tidspunkt';

  @override
  String slotYouBusy(String time) {
    return '$time, du er optaget';
  }

  @override
  String slotThemBusy(String time) {
    return '$time, de er optaget';
  }

  @override
  String slotBothFree(String time) {
    return '$time, I er begge ledige';
  }

  @override
  String customTimeLabel(String from, String to) {
    return 'Indtast et tidspunkt mellem $from og $to';
  }

  @override
  String slotsHint(String firstName) {
    return 'Tidspunkter hvor I begge er ledige. Overstregede tider kolliderer med dit eller ${firstName}s program.';
  }

  @override
  String warnOutsideWindow(String from, String to) {
    return 'Vælg et tidspunkt mellem $from og $to.';
  }

  @override
  String warnOffStep(int step) {
    return 'Tider går i trin af $step minutter.';
  }

  @override
  String warnOverlapsDay(String title, String start, String end) {
    return 'Overlapper \"$title\" ($start–$end) i dit program. Du kan stadig sende den.';
  }

  @override
  String warnTheyLookBusy(String firstName) {
    return '$firstName ser optaget ud der. Du kan stadig sende den.';
  }

  @override
  String get chooseATimeFirst => 'Vælg et tidspunkt først.';

  @override
  String get where => 'Hvor';

  @override
  String tablesFree(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ledige borde',
      one: '1 ledigt bord',
    );
    return '$_temp0';
  }

  @override
  String get fullLabel => 'fuldt';

  @override
  String get tablesHeldNote =>
      'Borde holdes i 30 minutter, når mødet er accepteret.';

  @override
  String get noteLabel => 'Note';

  @override
  String get optional => 'valgfri';

  @override
  String get notePlaceholder => 'Hvad vil du gerne tale om?';

  @override
  String get sendRequest => 'Send forespørgsel';

  @override
  String get noMeeting => 'Intet møde';

  @override
  String chatEmpty(String firstName) {
    return 'Sig hej, eller lad $firstName vide, hvor du er.';
  }

  @override
  String get send => 'Send';

  @override
  String get exchangeContacts => 'Udveksl kontakter';

  @override
  String get exchangeContactsSub => 'Scan deres kode, eller lad dem scanne din';

  @override
  String get scanTab => 'Scan';

  @override
  String get myCodeTab => 'Min kode';

  @override
  String get pointAtContactCode => 'Peg på en kontaktkode';

  @override
  String get simulateScanLabel => 'Prototype: tryk for at simulere en scanning';

  @override
  String get metEveryoneSample => 'Du har mødt alle på prøvelisten.';

  @override
  String myCodeShares(String company) {
    return '$company. Deler dit navn, din titel, dit firma og din e-mail.';
  }

  @override
  String get myCodeSharesNoCompany =>
      'Deler dit navn, din titel, dit firma og din e-mail.';

  @override
  String get myCodePending => 'Din kode kommer, når du er online.';

  @override
  String get scanUnknownCode => 'Den kode tilhører ikke en deltager';

  @override
  String get scanOwnCode => 'Det er din egen kode';

  @override
  String get scanFailed => 'Kontakten kunne ikke gemmes. Prøv igen.';

  @override
  String get scanNotAContactCode => 'Det er ikke en kontaktkode';

  @override
  String get noOneYet => 'Ingen endnu';

  @override
  String get noOneYetBody =>
      'Scan nogens kontaktkode for at gemme dem her. Hurtigere end at bytte visitkort.';

  @override
  String get exportAllToContacts => 'Eksportér alle til kontakter';

  @override
  String metAt(String time) {
    return 'Mødt kl. $time';
  }

  @override
  String get metAtTheSummit => 'Mødt på Media Summit';

  @override
  String get theSummit => 'Media Summit';

  @override
  String get meetButton => 'Mød';

  @override
  String get vcardTitle => 'Kontakter fra Media Summit \'27';

  @override
  String get vcardEmpty => 'Ingen kontakter at eksportere endnu';

  @override
  String sponsoredBy(String name) {
    return 'Sponsoreret af $name';
  }

  @override
  String get yesterday => 'I går';

  @override
  String get justNow => 'nu';

  @override
  String get personNotFound =>
      'Denne profil er skjult eller ikke længere tilgængelig.';

  @override
  String get rateHowWasIt => 'Hvordan var det?';

  @override
  String get rateRatingLabel => 'Bedømmelse';

  @override
  String rateNStars(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stjerner',
      one: '1 stjerne',
    );
    return '$_temp0';
  }

  @override
  String get rateTapAStar => 'Tryk på en stjerne';

  @override
  String get rateStar1 => 'Ikke noget for mig';

  @override
  String get rateStar2 => 'Under forventning';

  @override
  String get rateStar3 => 'OK';

  @override
  String get rateStar4 => 'God';

  @override
  String get rateStar5 => 'Fremragende';

  @override
  String get rateWhatStoodOut => 'Hvad skilte sig ud?';

  @override
  String rateFeedbackTo(String who) {
    return 'Feedback til $who';
  }

  @override
  String get rateFeedbackPlaceholder =>
      'Hvad virkede, og hvad ville gøre det endnu bedre?';

  @override
  String get rateSendAnonymously => 'Send anonymt';

  @override
  String rateWontSeeYourName(String name) {
    return 'Hverken $name eller arrangørerne ser dit navn.';
  }

  @override
  String get rateTheyWontSeeYourName =>
      'Hverken de eller arrangørerne ser dit navn.';

  @override
  String get rateReportNote =>
      'Talerne får feedback i en rapport efter eventet. Arrangørerne frasorterer alt krænkende.';

  @override
  String get ratePickStarFirst => 'Vælg antal stjerner først.';

  @override
  String get rateSend => 'Send bedømmelse';

  @override
  String get rateUpdate => 'Opdatér bedømmelse';

  @override
  String get rateTheSpeaker => 'taleren';

  @override
  String get rateTheSpeakers => 'talerne';

  @override
  String get rateThePanel => 'panelet';

  @override
  String get rateTheHosts => 'værterne';

  @override
  String get rateYourRating => 'Din bedømmelse';

  @override
  String get rateYourRatingEdit => 'Din bedømmelse, redigér';

  @override
  String get rateEdit => 'Redigér';

  @override
  String get rateButton => 'Bedøm';

  @override
  String rateCta(String who) {
    return 'Bedøm og giv $who feedback';
  }

  @override
  String rateSentTo(String who) {
    return 'Sendes til $who efter eventet';
  }

  @override
  String rateSentToAnonymously(String who) {
    return 'Sendes anonymt til $who efter eventet';
  }

  @override
  String get rateSending => 'Sender…';

  @override
  String rateCardSubNamed(String who) {
    return 'Bedøm og send $who feedback';
  }

  @override
  String ratePromptTitle(String title) {
    return 'Hvordan var $title?';
  }

  @override
  String ratePromptBody(String who) {
    return 'Bedøm og send $who feedback. Tager 10 sekunder.';
  }

  @override
  String toastThanksMoreToRate(int count) {
    return 'Tak! $count tilbage at bedømme';
  }

  @override
  String get toastThanksForFeedback => 'Tak for din feedback';

  @override
  String get toastRatingNotInAgenda =>
      'Du kan kun bedømme sessioner i dit program';

  @override
  String get toastRatingWindowClosed =>
      'Bedømmelser er lukket for denne session';

  @override
  String myDayToRate(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count at bedømme.',
      one: '1 at bedømme.',
    );
    return '$_temp0';
  }

  @override
  String get myDayToRateSub => 'Din feedback går til talerne.';

  @override
  String get livePoll => 'Live-afstemning';

  @override
  String get pollVoteToSee => 'Stem for at se resultatet.';

  @override
  String pollVotesLed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count stemmer. Resultatet vises på LED-væggen.',
      one: '1 stemme. Resultatet vises på LED-væggen.',
    );
    return '$_temp0';
  }

  @override
  String get pollClosed => 'Afstemningen er lukket.';

  @override
  String get qaTitle => 'Q&A';

  @override
  String qaQuestionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count spørgsmål',
      one: '1 spørgsmål',
    );
    return '$_temp0';
  }

  @override
  String get qaYourQuestion => 'Dit spørgsmål';

  @override
  String get qaSendQuestion => 'Send spørgsmål';

  @override
  String get qaAskAQuestion => 'Stil et spørgsmål';

  @override
  String get npsNotAnonymous =>
      'Dit svar er ikke anonymt — arrangørerne kan se, at det er fra dig.';

  @override
  String get qaNotAnonymous =>
      'Salen ser spørgsmålet, ikke dit navn. Arrangørerne kan se, hvem der spurgte.';

  @override
  String qaAskNamed(String name) {
    return 'Stil $name et spørgsmål';
  }

  @override
  String get qaUpvote => 'Stem op';

  @override
  String get qaYou => 'Dig';

  @override
  String get qaAnonymous => 'Anonym';

  @override
  String get qaAnswered => 'Besvaret';

  @override
  String get qaPinned => 'Fastgjort';

  @override
  String get qaModeratorNote =>
      'Moderatoren vælger de spørgsmål med flest stemmer.';

  @override
  String get toastQuestionSent => 'Spørgsmål sendt';

  @override
  String get toastQaRateLimited => 'Ét spørgsmål hvert 20. sekund, tak';

  @override
  String get toastQaTooLong => 'Hold det under 200 tegn';

  @override
  String get toastQaClosed => 'Q&A er lukket for denne session';

  @override
  String get toastPollAlreadyVoted => 'Du har allerede stemt';

  @override
  String get toastPollClosed => 'Afstemningen er lukket';

  @override
  String get materialsSlides => 'Slides';

  @override
  String get materialsWatchRecording => 'Se optagelsen';

  @override
  String get materialsRecordingLater => 'Optagelse efter eventet';

  @override
  String get materialsOpenFailed => 'Kunne ikke åbne linket';

  @override
  String get npsTitle => 'Bedøm Media Summit \'27';

  @override
  String get npsSubtitle => 'Hjælper os med at gøre MS28 bedre';

  @override
  String get npsQuestion =>
      'Hvor sandsynligt er det, at du vil anbefale Media Summit til en kollega?';

  @override
  String get npsNotLikely => 'Ikke sandsynligt';

  @override
  String get npsVeryLikely => 'Meget sandsynligt';

  @override
  String get npsChangeQuestion => 'Hvad skal vi ændre til næste år?';

  @override
  String get npsPlaceholder => 'Program, sted, netværk, hvad som helst';

  @override
  String get npsPickNumberFirst => 'Vælg et tal først.';

  @override
  String get toastNpsThanks => 'Tak, vi ses til Media Summit \'28';

  @override
  String get prefMeetings => 'Møder';

  @override
  String get prefMeetingsSub =>
      'Anmodninger, svar og ændringer til dine møder.';

  @override
  String get prefChat => 'Chat';

  @override
  String get prefChatSub => 'Nye beskeder fra folk, du møder.';

  @override
  String get prefBroadcasts => 'Nyt fra arrangørerne';

  @override
  String get prefBroadcastsSub =>
      'Programændringer og nyheder fra arrangørerne.';

  @override
  String get prefSponsored => 'Partnerbeskeder';

  @override
  String get prefSponsoredSub => 'Højst et par sponsorerede beskeder om dagen.';

  @override
  String get prefRatingPrompts => 'Bedømmelsespåmindelser';

  @override
  String get prefRatingPromptsSub =>
      'Et puf til at bedømme en session, når den er slut.';

  @override
  String get prefProgramme => 'Programændringer';

  @override
  String get prefProgrammeSub =>
      'Når en session i dit program flytter tid, skifter lokale eller aflyses.';

  @override
  String get legalNotice =>
      'Dit navn og firma kommer fra din billet. Intet bliver delt med sponsorer, medmindre du har sagt ja — da du købte billetten eller her i appen.';

  @override
  String get legalPolicyLink => 'Privatlivspolitik';

  @override
  String get setupNotificationsTitle => 'Påmindelser og beskeder';

  @override
  String get setupNotificationsBody =>
      'Vi minder dig om hver ting i dit program 10 minutter før og fortæller dig om mødeanmodninger og beskeder. Din telefon spørger om lov nu.';

  @override
  String get setupPartnerTitle => 'Beskeder fra vores partnere';

  @override
  String get setupPartnerBody =>
      'Højst et par sponsorerede beskeder om dagen, og kun hvis du siger ja. Du kan ombestemme dig under Mere → Indstillinger.';

  @override
  String get safetyAction => 'Anmeld eller blokér';

  @override
  String get safetyTitle => 'Anmeld eller blokér';

  @override
  String get safetyBody =>
      'Anmeldelser går til arrangørerne. Personen får aldrig at vide, at du har anmeldt eller blokeret.';

  @override
  String get safetyBlockTitle => 'Blokér denne person';

  @override
  String get safetyBlockBody =>
      'I forsvinder fra hinandens deltagerliste, og ingen af jer kan foreslå et møde eller sende en besked.';

  @override
  String get safetyReasonHarassment => 'Chikane eller krænkende adfærd';

  @override
  String get safetyReasonSpam => 'Spam eller salg';

  @override
  String get safetyReasonImpersonation => 'Udgiver sig for at være en anden';

  @override
  String get safetyReasonInappropriate => 'Upassende indhold';

  @override
  String get safetyReasonOther => 'Noget andet';

  @override
  String get safetyNoteHint => 'Noget arrangørerne bør vide (valgfrit)';

  @override
  String get safetySend => 'Send anmeldelse';

  @override
  String get safetySent => 'Tak. Arrangørerne ser på det.';

  @override
  String get safetyBlocked => 'Blokeret. I kan ikke se hinanden.';

  @override
  String get safetyUnblocked => 'Blokeringen er fjernet.';

  @override
  String get safetyFailed => 'Kunne ikke sendes. Prøv igen når du er online.';

  @override
  String get safetyBlockedListTitle => 'Blokerede personer';

  @override
  String get safetyBlockedListEmpty => 'Du har ikke blokeret nogen.';

  @override
  String get safetyUnblock => 'Fjern blokering';

  @override
  String get prefCriticalNote =>
      'Kritiske beskeder fra arrangørerne (sikkerhed, store ændringer) kommer altid igennem, uanset hvad du slår fra.';

  @override
  String sharedWithScannedAt(String time) {
    return 'Scannet kl. $time';
  }

  @override
  String sharedWithStandScannedAt(String stand, String time) {
    return 'Stand $stand, scannet kl. $time';
  }

  @override
  String get leadsTitle => 'Leads';

  @override
  String get leadsSub => 'Scan billetter på jeres stand';

  @override
  String leadsSubCompany(String company) {
    return 'Scan billetter på ${company}s stand';
  }

  @override
  String leadsStandLine(String company, String stand) {
    return '$company, stand $stand';
  }

  @override
  String get leadsScanTicket => 'Scan en billet';

  @override
  String get leadsSaving => 'Gemmer…';

  @override
  String get leadScanTitle => 'Scan deltagerens billet';

  @override
  String get leadScanHint =>
      'QR-koden under Billet-fanen. Oplysninger deles kun, hvis de sagde ja ved billetkøbet.';

  @override
  String get simulateMyTicket => 'Min billet';

  @override
  String get leadSaved => 'Lead gemt';

  @override
  String get leadSavedNoDetails => 'Spurgt';

  @override
  String leadTicketRef(String ref) {
    return 'Billet $ref';
  }

  @override
  String get leadNoConsent =>
      'Denne deltager har ikke delt sine oplysninger. Scanningen tæller, men der blev ikke videregivet kontaktdata.';

  @override
  String get leadNoConsentShort => 'Har ikke delt oplysninger';

  @override
  String leadScannedAt(String time) {
    return 'Scannet kl. $time';
  }

  @override
  String get leadNotePlaceholder => 'Tilføj en note (interesser, opfølgning…)';

  @override
  String get leadHot => 'Varm';

  @override
  String get leadWarm => 'Lun';

  @override
  String get leadCold => 'Kold';

  @override
  String get leadTicketNotFound => 'Det er ikke en gyldig Media Summit-billet';

  @override
  String get leadForbidden => 'Lead-scanning er for udstillerpersonale';

  @override
  String get leadsToday => 'Dagens leads';

  @override
  String leadsCount(int total, int consented) {
    return '$total scannet, $consented delte oplysninger';
  }

  @override
  String get leadsEmptyTitle => 'Ingen leads endnu';

  @override
  String get leadsEmptyBody =>
      'Scan en deltagers billet-QR for at gemme dem her. Du får deres kontaktoplysninger, når de har sagt ja til at dele dem.';

  @override
  String get leadsSearchPlaceholder => 'Søg navn, virksomhed, note';

  @override
  String get leadsExport => 'Eksportér CSV';

  @override
  String get leadsCsvSubject => 'Leads fra Media Summit \'27';

  @override
  String get leadsExportFailed => 'Eksport mislykkedes, prøv igen';

  @override
  String get checkinTitle => 'Dørscanning';

  @override
  String get checkinSub => 'Tjek deltagere ind ved indgangen';

  @override
  String get checkinScanTicket => 'Scan en billet';

  @override
  String get checkinEnterManually => 'Indtast billetnummer';

  @override
  String get checkinScanTitle => 'Scan billetten';

  @override
  String get checkinScanHint =>
      'QR-koden under deltagerens Billet-fane eller i bekræftelsesmailen.';

  @override
  String get checkinManualTitle => 'Billetnummer';

  @override
  String get checkinManualSub => 'Koden under QR-koden, fx MS27-6F1A2B3C';

  @override
  String get checkinCheckIn => 'Tjek ind';

  @override
  String get checkinStatCheckedIn => 'Tjekket ind';

  @override
  String get checkinStatTickets => 'Billetter';

  @override
  String get checkinStatBound => 'I appen';

  @override
  String get checkinStatThisDevice => 'Denne enhed';

  @override
  String checkinWelcome(String time) {
    return 'Tjekket ind kl. $time. Velkommen!';
  }

  @override
  String checkinAlreadyAt(String time) {
    return 'Allerede tjekket ind kl. $time';
  }

  @override
  String get checkinNotFound => 'Billetten blev ikke fundet';

  @override
  String get checkinForbidden => 'Dørscanning er for arrangører';

  @override
  String get checkinQueuedTitle => 'Gemt offline';

  @override
  String get checkinQueuedBody =>
      'Ingen forbindelse lige nu. Indtjekningen er sat i kø og sendes, når du er online igen.';

  @override
  String get checkinQueuedFailed =>
      'En indtjekning i køen blev afvist af serveren';

  @override
  String get checkinEmptyTitle => 'Klar til at scanne';

  @override
  String get checkinEmptyBody =>
      'Scan en billet for at tjekke deltageren ind. Resultatet viser navn, virksomhed og billettype.';

  @override
  String get onboardStaffLink => 'Jeg er udstillerpersonale / arrangør';

  @override
  String get onboardStaffTitle => 'Log ind som personale';

  @override
  String get onboardStaffIntro =>
      'Brug den arbejdsmail, arrangørerne har registreret til dig. Vi sender en 6-cifret kode.';

  @override
  String get forcedUpdateTitle => 'Opdatér appen';

  @override
  String get forcedUpdateBody =>
      'Denne version er for gammel til at tale med summit-serverne. Installér den nyeste opdatering for at fortsætte.';

  @override
  String get forcedUpdateCta => 'Åbn butikken';

  @override
  String get devOffline => 'Offline (mock)';

  @override
  String get devOfflineSub =>
      'Intet netværk: skærmene læser fra cachen, og ændringer venter i udbakken.';

  @override
  String starsOutOfFive(int count) {
    return '$count af 5 stjerner';
  }

  @override
  String get consentStep => 'Trin 2 af 3';

  @override
  String get consentTitle => 'Hvad du deler';

  @override
  String get consentIntro =>
      'Dine billetbetingelser dækker, hvad de andre deltagere kan se. Alt derudover bestemmer du selv.';

  @override
  String get consentDirectoryBody =>
      'Alle står på deltagerlisten med navn, titel og firma — det er dét, billetbetingelserne dækker. Vil du hellere være fri, kan du bede os om at tage dig af listen under Mere → Indstillinger.';

  @override
  String get consentProfileBody =>
      'Dit billede, hvad du arbejder med, og dine interesser står kun på dit kort, fordi du selv har skrevet dem. Hver af dem har sin egen kontakt under Mere → Indstillinger.';

  @override
  String get consentLeadsBody =>
      'Din mailadresse står ikke på listen. En stand, der scanner dit badge, spørger dig først, her på din telefon, og intet bliver sendt, før du siger ja til netop den stand. Takker du ja til et møde, deles den med den ene person.';

  @override
  String get consentMessagesBody =>
      'Vi sender dig det, du skal bruge for at komme gennem dagen. Beskeder fra vores partnere er et ja for sig — du vælger selv, og du kan ombestemme dig når som helst.';

  @override
  String get consentRecordingBody =>
      'Der bliver taget billeder og video på dagen. Oversigtsbilleder kan blive brugt bagefter; bliver du filmet eller interviewet tæt på, bliver du spurgt først.';

  @override
  String get consentFootnote =>
      'STEP A/S (CVR-nr. 25506227) er dataansvarlig. Under Mere → Indstillinger kan du se, hvem der har dine oplysninger, bede om en kopi af dine data og ændre det hele.';

  @override
  String get leadSharingTitle => 'Del mine oplysninger med stande';

  @override
  String get leadSharingSubtitle =>
      'En stand, der scanner din billet, får dit navn, din titel, dit firma og din mail.';

  @override
  String get leadSharingFromTicket =>
      'Det svarede du på, da du købte din billet, så det kan ikke ændres her. Spørg i informationen, hvis du vil have det ændret.';

  @override
  String get leadSharingNotAsked => 'Det har du ikke taget stilling til endnu.';

  @override
  String get safetyReasonLabel => 'Hvad er der sket?';

  @override
  String get safetyNoteLabel => 'Fortæl arrangørerne mere';

  @override
  String get safetyPickReason => 'Vælg først, hvad der er sket.';

  @override
  String get safetyBlockCta => 'Blokér';

  @override
  String safetyBlockedSince(String date) {
    return 'Blokeret $date';
  }

  @override
  String get safetyBlockedListNote =>
      'De kan heller ikke se dig, og de får det ikke at vide. Fjerner du blokeringen, kommer de tilbage på deltagerlisten.';

  @override
  String get safetyQueued =>
      'Sendt videre. Den afsendes, så snart du er online.';

  @override
  String get safetyBlockedListSub =>
      'Hvem du ikke kan se, og hvem der ikke kan se dig.';

  @override
  String get consentAcknowledge => 'Forstået';

  @override
  String get leadSharingPerScan =>
      'En stand, der scanner dit badge, spørger dig først — her på din telefon. Intet deles, før du siger ja til netop den stand.';

  @override
  String get leadRequestsTitle => 'Forespørgsler';

  @override
  String get leadRequestsIntro =>
      'Stande du har besøgt, som har scannet dit badge. Intet deles, før du svarer.';

  @override
  String get leadRequestsEmpty => 'Ingen stand venter på svar.';

  @override
  String get leadRequestsEmptyBody =>
      'Når du besøger en stand, og de scanner dit badge, dukker deres forespørgsel op her.';

  @override
  String get leadRequestTitle => 'Vil du dele dine oplysninger?';

  @override
  String leadRequestBody(String company) {
    return '$company scannede dit badge ved standen. De har dit billetnummer og intet andet, før du bestemmer dig.';
  }

  @override
  String get leadRequestWhatTheyGet => 'Det får de';

  @override
  String get leadRequestFinal =>
      'Dit svar er endeligt for den her stand. Siger du ja, kan du ikke fortryde bagefter.';

  @override
  String get leadRequestApprove => 'Ja, del dem';

  @override
  String get leadRequestDecline => 'Nej tak';

  @override
  String leadRequestShared(String company) {
    return 'Delt med $company';
  }

  @override
  String get leadRequestRefused => 'Ikke delt';

  @override
  String get leadRequestOffline => 'Gemt. Det sendes, når du har signal igen.';

  @override
  String leadRequestScannedAt(String time) {
    return 'Scannet kl. $time';
  }

  @override
  String leadRequestBannerOne(String company) {
    return '$company vil gerne have dine oplysninger';
  }

  @override
  String leadRequestBannerMany(int count) {
    return '$count stande vil gerne have dine oplysninger';
  }

  @override
  String get leadRequestBannerAction => 'Svar';

  @override
  String get leadRequestFieldEmail => 'Mail';

  @override
  String get leadPending =>
      'Vi har spurgt hende. Hun bestemmer på sin egen telefon — hendes oplysninger dukker op her, hvis hun siger ja.';

  @override
  String get leadPendingShort => 'Venter på hende';

  @override
  String get leadDeclined =>
      'Hun valgte ikke at dele sine oplysninger. Scanningen tæller stadig.';

  @override
  String get leadDeclinedShort => 'Sagde nej';

  @override
  String get leadNoAccount =>
      'Hun har ikke åbnet appen endnu, så der var ingen at spørge. Scan hende igen, når hun har.';

  @override
  String get leadNoAccountShort => 'Ikke i appen endnu';

  @override
  String leadsCountPending(int total, int shared, int waiting) {
    return '$total scannet · $shared delt · $waiting venter';
  }
}
