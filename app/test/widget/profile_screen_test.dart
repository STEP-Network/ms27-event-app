import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:ms27_app/core/models/models.dart';
import 'package:ms27_app/features/profile/data/cached_profile_repository.dart';
import 'package:ms27_app/features/profile/domain/profile_repository.dart';
import 'package:ms27_app/features/profile/presentation/profile_field.dart';
import 'package:ms27_app/features/profile/presentation/profile_screen.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart' show Override;

import '../support/pump_app.dart';

class _Repo extends Mock implements ProfileRepository {}

void main() {
  late _Repo repo;
  setUp(() {
    repo = _Repo();
    when(() => repo.update(any())).thenAnswer((_) async {});
  });

  List<Override> ov(Profile profile) => [
    ...screenOverrides(sessions: const [], profile: profile),
    profileRepositoryProvider.overrideWithValue(repo),
  ];

  testWidgets('without a photo: gradient initials, add-photo hint, ticket note and kit card', (tester) async {
    await pumpScreen(tester, const ProfileScreen(), overrides: ov(const Profile(name: 'Ulrik Kristensen', company: 'STEP Network', onboarded: true)));
    expect(find.text('UK'), findsOneWidget);
    expect(find.text('Add a photo so people recognise you'), findsOneWidget);
    expect(find.text('Name and company come from your ticket. This is what other attendees see.'), findsOneWidget);
    expect(find.text("Tell your network you're going"), findsOneWidget);
    expect(find.widgetWithText(ProfileField, 'STEP Network'), findsOneWidget);
    expect(find.text('e.g. Head of Media'), findsOneWidget, reason: 'empty title shows the placeholder');
  });

  testWidgets('with a photo: image instead of initials and the change hint', (tester) async {
    await pumpScreen(tester, const ProfileScreen(), overrides: ov(const Profile(name: 'Ulrik Kristensen', photoUrl: 'assets/brand/ms27-logo.png', onboarded: true)));
    expect(find.text('UK'), findsNothing);
    expect(find.text('Tap the photo to change it'), findsOneWidget);
    expect(find.byType(Image), findsWidgets);
  });

  testWidgets('title field saves on blur through the repository', (tester) async {
    await pumpScreen(tester, const ProfileScreen(), overrides: ov(const Profile(name: 'Ulrik Kristensen', onboarded: true)));
    final title = find.descendant(of: find.widgetWithText(ProfileField, 'Title'), matching: find.byType(TextField));
    await tester.enterText(title, 'Head of Media');
    verifyNever(() => repo.update(any()));
    // Move focus to the next field → commit.
    final company = find.descendant(of: find.widgetWithText(ProfileField, 'Company'), matching: find.byType(TextField));
    await tester.tap(company);
    await tester.pump();
    final captured = verify(() => repo.update(captureAny())).captured.single as Profile Function(Profile);
    expect(captured(const Profile(name: 'U')).title, 'Head of Media');
  });
}
