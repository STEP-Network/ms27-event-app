
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../../../app/env.dart';
import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/widgets/widgets.dart';
import 'crop_screen.dart';
import 'photo_pipeline.dart';
import 'profile_photo_controller.dart';

enum _PhotoChoice { camera, library, sample, remove }

/// Camera / Library (/ Remove) sheet → square crop → 512 px JPEG → upload.
Future<void> changeProfilePhoto(BuildContext context, WidgetRef ref, {required bool hasPhoto}) async {
  final l10n = AppLocalizations.of(context);
  final choice = await showMsSheet<_PhotoChoice>(
    context,
    builder: (ctx) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        MsSheetHeader(title: l10n.photoSheetTitle, closeLabel: l10n.close),
        const SizedBox(height: 8),
        _Option(icon: 'scan', label: l10n.photoTakePhoto, onTap: () => Navigator.of(ctx).pop(_PhotoChoice.camera)),
        _Option(icon: 'plus', label: l10n.photoChooseLibrary, onTap: () => Navigator.of(ctx).pop(_PhotoChoice.library)),
        if (Env.showDevTools) _Option(icon: 'star', label: l10n.photoSample, onTap: () => Navigator.of(ctx).pop(_PhotoChoice.sample)),
        if (hasPhoto) _Option(icon: 'x', label: l10n.photoRemove, destructive: true, onTap: () => Navigator.of(ctx).pop(_PhotoChoice.remove)),
      ],
    ),
  );
  if (choice == null || !context.mounted) return;
  final toast = ref.read(toastControllerProvider.notifier);
  final ctl = ref.read(profilePhotoControllerProvider.notifier);

  if (choice == _PhotoChoice.remove) {
    await ctl.remove();
    toast.show(l10n.photoRemoved);
    return;
  }

  Uint8List? original;
  try {
    if (choice == _PhotoChoice.sample) {
      original = await samplePortraitPng();
    } else {
      final picked = await ImagePicker().pickImage(
        source: choice == _PhotoChoice.camera ? ImageSource.camera : ImageSource.gallery,
        maxWidth: 2048,
        maxHeight: 2048,
        imageQuality: 92,
        requestFullMetadata: false,
      );
      original = await picked?.readAsBytes();
    }
  } on PlatformException catch (e) {
    toast.show(e.code.contains('access_denied') ? l10n.photoPermissionDenied : l10n.photoUnavailable);
    return;
  } catch (_) {
    toast.show(l10n.photoUnavailable);
    return;
  }
  if (original == null || !context.mounted) return;

  final cropped = await Navigator.of(context, rootNavigator: true).push<Uint8List>(
    MaterialPageRoute(fullscreenDialog: true, builder: (_) => CropScreen(bytes: original!)),
  );
  if (cropped == null) return;
  final ok = await ctl.useImage(cropped);
  toast.show(ok ? l10n.photoUpdated : l10n.photoUploadFailed);
}

class _Option extends StatelessWidget {
  const _Option({required this.icon, required this.label, required this.onTap, this.destructive = false});

  final String icon;
  final String label;
  final VoidCallback onTap;
  final bool destructive;

  @override
  Widget build(BuildContext context) {
    final color = destructive ? MsColors.light.warn : MsBrand.sheetText;
    return Semantics(
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            children: [
              MsAvatar(color: MsBrand.sheetChip, size: 40, child: MsIcon(icon, color: color)),
              const SizedBox(width: 12),
              Expanded(child: Text(label, style: MsText.bold15.copyWith(color: color))),
              const MsIcon('next', color: MsBrand.sheetMuted),
            ],
          ),
        ),
      ),
    );
  }
}
