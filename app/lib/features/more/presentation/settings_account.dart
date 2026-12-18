import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:share_plus/share_plus.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/data/api_providers.dart';
import '../../../core/data/apis.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/data/auth_repository_impl.dart';

part 'settings_account.g.dart';

@Riverpod(keepAlive: true)
Future<PackageInfo> packageInfo(Ref ref) => PackageInfo.fromPlatform();

/// Sign out and account deletion (`DELETE /me` behind a confirm sheet).
class AccountSection extends ConsumerWidget {
  const AccountSection({super.key});

  /// Art. 15 and art. 20 in one button.
  ///
  /// `GET /me/export` has existed since the account service was written and
  /// nothing called it until 2026-12-17 — the right she is promised lived at
  /// an address she could not reach. The share sheet is the same route the
  /// exhibitor's lead CSV takes, so the file lands wherever she keeps things.
  Future<void> _export(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final toast = ref.read(toastControllerProvider.notifier);
    try {
      final bytes = await ref.read<ProfileApi>(profileApiProvider).exportMyData();
      if (!context.mounted) return;
      final box = context.findRenderObject() as RenderBox?;
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile.fromData(bytes, mimeType: 'application/json', name: 'media-summit-27-my-data.json')],
          fileNameOverrides: const ['media-summit-27-my-data.json'],
          subject: l10n.exportMyDataSubject,
          sharePositionOrigin: box == null ? null : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } on ApiException {
      toast.show(l10n.exportMyDataFailed);
    }
  }

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final auth = ref.read(authRepositoryProvider);
    final sync = ref.read(syncEngineProvider);
    final toast = ref.read(toastControllerProvider.notifier);
    final confirmed = await showMsSheet<bool>(
      context,
      builder: (ctx) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MsSheetHeader(title: l10n.deleteAccountTitle, subtitle: l10n.deleteAccountBody, closeLabel: l10n.close),
          const SizedBox(height: 18),
          MsButton(
            label: l10n.deleteAccountConfirm,
            backgroundColor: MsBrand.liveRed,
            foregroundColor: Colors.white,
            onPressed: () => Navigator.of(ctx).pop(true),
          ),
          const SizedBox(height: 10),
          MsButton.ghost(label: l10n.cancel, onPressed: () => Navigator.of(ctx).pop(false)),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await auth.deleteAccount();
      sync.resetPersonal();
      toast.show(l10n.deleteAccountDone);
    } on ApiException {
      toast.show(l10n.deleteAccountFailed);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = context.ms;
    final session = ref.watch(authSessionProvider).value;
    return MsCard(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (session != null) ...[
            Text(session.email, style: MsText.bold15.copyWith(color: c.tx)),
            if (session.ticketNumber.isNotEmpty) Text(session.ticketNumber, style: MsText.small.copyWith(color: c.dim)),
            const SizedBox(height: 12),
          ],
          MsButton.ghost(
            key: const ValueKey('exportMyData'),
            label: l10n.exportMyData,
            onPressed: () => unawaited(_export(context, ref)),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 2, bottom: 8),
            child: Text(l10n.exportMyDataSub, style: MsText.small.copyWith(color: c.dim)),
          ),
          MsButton.ghost(
            label: l10n.signOut,
            onPressed: () async {
              await ref.read(authRepositoryProvider).logout();
              ref.read(syncEngineProvider).resetPersonal();
            },
          ),
          const SizedBox(height: 10),
          MsButton.ghost(label: l10n.deleteAccount, foregroundColor: c.warn, onPressed: () => _delete(context, ref)),
        ],
      ),
    );
  }
}

/// `Media Summit '27 app 0.1.0 (1)`.
class VersionFooter extends ConsumerWidget {
  const VersionFooter({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final info = ref.watch(packageInfoProvider).value;
    if (info == null) return const SizedBox(height: 16);
    return Text(
      l10n.versionFooter(info.version, info.buildNumber),
      textAlign: TextAlign.center,
      style: MsText.small.copyWith(color: context.ms.dim),
    );
  }
}
