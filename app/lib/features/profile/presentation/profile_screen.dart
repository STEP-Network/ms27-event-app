import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/router.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../data/cached_profile_repository.dart';
import 'photo_picker.dart';
import 'profile_field.dart';
import 'profile_photo_controller.dart';

/// vProfile: 120 px photo (or gradient initials) with a "+" badge, name / title /
/// company fields saved on blur, the ticket note and the LinkedIn kit card.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  /// The tappable photo (integration tests drive the picker through it).
  static const photoKey = Key('profile-photo');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final profile = ref.watch(profileProvider).value ?? const Profile();
    final busy = ref.watch(profilePhotoControllerProvider).isLoading;
    final repo = ref.read(profileRepositoryProvider);
    final bottom = MediaQuery.paddingOf(context).bottom + 40;
    final hasPhoto = profile.photoUrl != null;

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: EdgeInsets.only(bottom: bottom),
          children: [
            BackHeader(title: l10n.profileTitle),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(0, 6, 0, 18),
                    child: Column(
                      children: [
                        Semantics(
                          button: true,
                          label: l10n.profilePhotoLabel,
                          child: GestureDetector(
                            key: ProfileScreen.photoKey,
                            onTap: busy ? null : () => changeProfilePhoto(context, ref, hasPhoto: hasPhoto),
                            child: SizedBox(
                              width: 132,
                              height: 132,
                              child: Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  Positioned(
                                    left: 6,
                                    top: 6,
                                    child: MsAvatar(
                                      name: profile.name.isEmpty ? 'U K' : profile.name,
                                      size: 120,
                                      radius: 40,
                                      fontSize: 38,
                                      gradient: MsBrand.summitGradient,
                                      imageUrl: profile.photoUrl,
                                    ),
                                  ),
                                  if (busy)
                                    Positioned(
                                      left: 6,
                                      top: 6,
                                      child: Container(
                                        width: 120,
                                        height: 120,
                                        decoration: BoxDecoration(color: const Color(0x66000000), borderRadius: BorderRadius.circular(40)),
                                        child: const Center(child: SizedBox(width: 28, height: 28, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))),
                                      ),
                                    ),
                                  Positioned(
                                    right: 0,
                                    bottom: 0,
                                    child: Container(
                                      width: 42,
                                      height: 42,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14),
                                        boxShadow: const [BoxShadow(color: Color(0x4D000000), offset: Offset(0, 4), blurRadius: 12)],
                                      ),
                                      alignment: Alignment.center,
                                      child: const MsIcon('plus', color: MsBrand.ink),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(hasPhoto ? l10n.profileTapToChange : l10n.profileAddPhotoHint, style: MsText.small.copyWith(color: c.dim)),
                      ],
                    ),
                  ),
                  ProfileField(
                    label: l10n.profileName,
                    value: profile.name,
                    autofillHints: const [AutofillHints.name],
                    onCommit: (v) {
                      if (v.isNotEmpty) repo.update((p) => p.copyWith(name: v));
                    },
                  ),
                  const SizedBox(height: 10),
                  ProfileField(
                    label: l10n.profileTitleField,
                    value: profile.title,
                    hint: l10n.profileTitlePlaceholder,
                    autofillHints: const [AutofillHints.jobTitle],
                    onCommit: (v) => repo.update((p) => p.copyWith(title: v)),
                  ),
                  const SizedBox(height: 10),
                  ProfileField(
                    label: l10n.profileCompany,
                    value: profile.company,
                    autofillHints: const [AutofillHints.organizationName],
                    textInputAction: TextInputAction.done,
                    onCommit: (v) => repo.update((p) => p.copyWith(company: v)),
                  ),
                  const SizedBox(height: 8),
                  Text(l10n.profileNote, style: MsText.small.copyWith(color: c.dim)),
                  const SizedBox(height: 22),
                  Semantics(
                    button: true,
                    label: l10n.kitCardTitle,
                    child: Material(
                      color: Colors.transparent,
                      borderRadius: BorderRadius.circular(MsRadiusCard.card),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(MsRadiusCard.card),
                        onTap: () => context.push(Routes.kit),
                        child: GradientHero(
                          radius: MsRadiusCard.card,
                          padding: const EdgeInsets.all(16),
                          blobs: const [VecPlacement(size: 240, right: -90, top: -90)],
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(l10n.kitCardTitle, style: MsText.style(size: 16, weight: 700, color: Colors.white)),
                                    const SizedBox(height: 2),
                                    Text(l10n.shareOnLinkedInSub, style: MsText.style(size: 13, weight: 400, color: const Color(0xEBFFFFFF))),
                                  ],
                                ),
                              ),
                              const MsIcon('next', color: Colors.white),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Card radius without importing the theme file into the widget tree twice.
abstract final class MsRadiusCard {
  static const card = 20.0;
}
