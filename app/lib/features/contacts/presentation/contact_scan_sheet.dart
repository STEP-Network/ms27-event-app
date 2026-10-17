import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../app/env.dart';
import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/data/api_exception.dart';
import '../../../core/deeplinks/payload_router.dart';
import '../../../core/mock/mock_server.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/data/auth_repository_impl.dart';
import '../../meet/data/cached_directory_repository.dart';
import '../../profile/data/cached_profile_repository.dart';
import '../data/cached_contact_repository.dart';

/// `scanSheet`: Scan (camera → `POST /contacts/scan`, toast with Undo) and My
/// code (QR of `ms27://c/<contactCode>`). Dev/mock builds add the prototype's
/// "tap to simulate" list.
Future<void> showContactScanSheet(BuildContext context, {bool mine = false}) =>
    showMsSheet<void>(context, builder: (_) => ContactScanSheet(mine: mine));

class ContactScanSheet extends ConsumerStatefulWidget {
  const ContactScanSheet({super.key, this.mine = false});
  final bool mine;

  @override
  ConsumerState<ContactScanSheet> createState() => _ContactScanSheetState();
}

class _ContactScanSheetState extends ConsumerState<ContactScanSheet> {
  late bool _mine = widget.mine;
  bool _busy = false;

  Future<void> _scan(String raw) async {
    if (_busy) return;
    final l10n = AppLocalizations.of(context);
    final code = PayloadRouter.contactCode(raw);
    final toast = ref.read(toastControllerProvider.notifier);
    if (code == null) {
      toast.show(l10n.scanNotAContactCode);
      return;
    }
    setState(() => _busy = true);
    try {
      final repo = ref.read(contactRepositoryProvider);
      final c = await repo.scan(code);
      if (!mounted) return;
      Navigator.of(context).pop();
      toast.show(l10n.toastSavedNamed(c.person.name), onUndo: () => repo.remove(c.personId), undoLabel: l10n.undo);
    } on ApiException catch (e) {
      toast.show(switch (e.statusCode) {
        404 => l10n.scanUnknownCode,
        409 => l10n.scanOwnCode,
        _ => l10n.scanFailed,
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MsSheetHeader(title: l10n.exchangeContacts, subtitle: l10n.exchangeContactsSub, closeLabel: l10n.close),
        const SizedBox(height: 14),
        MsSegmented<bool>(
          onSheet: true,
          stretch: true,
          segments: [MsSegment(false, l10n.scanTab), MsSegment(true, l10n.myCodeTab)],
          value: _mine,
          onChanged: (v) => setState(() => _mine = v),
        ),
        if (_mine) const _MyCode() else _ScanPane(onCode: _scan, busy: _busy),
      ],
    );
  }
}

class _ScanPane extends ConsumerWidget {
  const _ScanPane({required this.onCode, required this.busy});
  final ValueChanged<String> onCode;
  final bool busy;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final showSim = Env.showDevTools && Env.isMock;
    final contacts = ref.watch(contactsByIdProvider);
    final pool = showSim ? (ref.watch(peopleProvider).value ?? const <Person>[]).where((p) => !contacts.containsKey(p.id)).take(5).toList() : const <Person>[];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          height: 220,
          margin: const EdgeInsets.only(top: 14),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(color: MsBrand.ink, borderRadius: BorderRadius.circular(18)),
          child: Stack(
            fit: StackFit.expand,
            children: [
              MobileScanner(
                onDetect: (capture) {
                  final v = capture.barcodes.map((b) => b.rawValue ?? b.displayValue).whereType<String>().firstOrNull;
                  if (v != null && !busy) onCode(v);
                },
                errorBuilder: (_, _) => const SizedBox.shrink(),
                placeholderBuilder: (_) => const SizedBox.shrink(),
              ),
              IgnorePointer(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 150),
                    child: Text(l10n.pointAtContactCode, style: MsText.style(size: 13, weight: 500, color: const Color(0xB3FFFFFF))),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (showSim) ...[
          Padding(padding: const EdgeInsets.only(top: 16, bottom: 8), child: Text(l10n.simulateScanLabel, style: MsText.style(size: 13, weight: 700, color: MsBrand.sheetText))),
          if (pool.isEmpty) Text(l10n.metEveryoneSample, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
          for (final p in pool)
            Semantics(
              button: true,
              label: p.name,
              child: InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: busy ? null : () => onCode(ref.read(mockServerProvider).contactCodeOf(p)),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFEEECF4))),
                  child: Row(
                    children: [
                      MsAvatar(name: p.name, color: p.color),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p.name, style: MsText.bold15.copyWith(color: MsBrand.sheetText)),
                            Text(p.role, style: MsText.small.copyWith(color: MsBrand.sheetMuted)),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ],
    );
  }
}

class _MyCode extends ConsumerWidget {
  const _MyCode();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final session = ref.watch(authSessionProvider).value;
    final profile = ref.watch(profileProvider).value ?? const Profile();
    final code = session?.contactCode;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(56, 24, 56, 8),
          child: code == null
              ? Text(l10n.myCodePending, textAlign: TextAlign.center, style: MsText.body.copyWith(color: MsBrand.sheetMuted))
              : Semantics(
                  label: l10n.myCodeTab,
                  image: true,
                  child: QrImageView(data: PayloadRouter.contactLink(code), backgroundColor: Colors.white, eyeStyle: const QrEyeStyle(eyeShape: QrEyeShape.square, color: MsBrand.ink), dataModuleStyle: const QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: MsBrand.ink)),
                ),
        ),
        if (code != null) Text(code, style: MsText.style(size: 13, weight: 700, letterSpacing: 2, color: MsBrand.sheetMuted)),
        const SizedBox(height: 6),
        Text(profile.name, style: MsText.bold15.copyWith(color: MsBrand.sheetText)),
        Text(
          profile.company.isEmpty ? l10n.myCodeSharesNoCompany : l10n.myCodeShares(profile.company),
          textAlign: TextAlign.center,
          style: MsText.small.copyWith(color: MsBrand.sheetMuted),
        ),
      ],
    );
  }
}
