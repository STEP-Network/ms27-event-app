import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/app/l10n/app_localizations_da.dart';
import 'package:ms27_app/app/l10n/app_localizations_en.dart';

/// The legal copy exists twice: compiled into the app as the offline fallback,
/// and in the `app_texts` document the organisers can edit. A cold first launch
/// shows the first, a synced phone the second — so if the two drift, two
/// attendees are told different things about the same sharing, and the consent
/// record names a wording that was never on screen.
///
/// `assets/mock/app_texts.json` is the document the mock backend serves and the
/// copy the portal seeds (`lib/app/seed/content.ts`), so pinning the ARB to it
/// is as close as this repo can get to pinning the server. Editing either side
/// of a consent sentence has to be a deliberate edit of both.
void main() {
  final doc = jsonDecode(File('assets/mock/app_texts.json').readAsStringSync()) as Map<String, Object?>;

  String text(String path, String lang) {
    Object? node = doc;
    for (final part in path.split('.')) {
      node = (node! as Map<String, Object?>)[part];
    }
    return (node! as Map<String, Object?>)[lang]! as String;
  }

  final en = AppLocalizationsEn();
  final da = AppLocalizationsDa();

  test('the legal notice is the same sentence in the binary and in the document', () {
    expect(text('legal.notice', 'en'), en.legalNotice);
    expect(text('legal.notice', 'da'), da.legalNotice);
    expect(text('legal.policyLink', 'en'), en.legalPolicyLink);
    expect(text('legal.policyLink', 'da'), da.legalPolicyLink);
  });

  test('every consent sentence is the same in the binary and in the document', () {
    expect(text('consent.intro', 'en'), en.consentIntro);
    expect(text('consent.intro', 'da'), da.consentIntro);
    expect(text('consent.directory', 'en'), en.consentDirectoryBody);
    expect(text('consent.directory', 'da'), da.consentDirectoryBody);
    expect(text('consent.profile', 'en'), en.consentProfileBody);
    expect(text('consent.profile', 'da'), da.consentProfileBody);
    expect(text('consent.leads', 'en'), en.consentLeadsBody);
    expect(text('consent.leads', 'da'), da.consentLeadsBody);
    expect(text('consent.messages', 'en'), en.consentMessagesBody);
    expect(text('consent.messages', 'da'), da.consentMessagesBody);
    expect(text('consent.recording', 'en'), en.consentRecordingBody);
    expect(text('consent.recording', 'da'), da.consentRecordingBody);
    expect(text('consent.footnote', 'en'), en.consentFootnote);
    expect(text('consent.footnote', 'da'), da.consentFootnote);
  });
}
