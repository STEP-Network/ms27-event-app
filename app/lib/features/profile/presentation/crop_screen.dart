import 'dart:typed_data';

import 'package:crop_your_image/crop_your_image.dart';
import 'package:flutter/material.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/widgets/widgets.dart';

/// Square crop with pinch/drag, returning the cropped bytes (or null).
class CropScreen extends StatefulWidget {
  const CropScreen({super.key, required this.bytes});

  final Uint8List bytes;

  @override
  State<CropScreen> createState() => _CropScreenState();
}

class _CropScreenState extends State<CropScreen> {
  final _controller = CropController();
  bool _cropping = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: MsBrand.ink,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 14),
              child: Row(
                children: [
                  MsIconButton(icon: const MsIcon('x'), label: l10n.cancel, onHero: true, onPressed: () => Navigator.of(context).pop()),
                  Expanded(
                    child: Text(l10n.photoCropTitle, textAlign: TextAlign.center, style: MsText.style(size: 17, weight: 700, color: Colors.white)),
                  ),
                  const SizedBox(width: 42),
                ],
              ),
            ),
            Expanded(
              child: Crop(
                image: widget.bytes,
                controller: _controller,
                aspectRatio: 1,
                interactive: true,
                fixCropRect: true,
                initialRectBuilder: InitialRectBuilder.withSizeAndRatio(size: .9, aspectRatio: 1),
                baseColor: MsBrand.ink,
                maskColor: const Color(0x99000000),
                radius: 24,
                progressIndicator: const Center(child: CircularProgressIndicator(color: Colors.white)),
                onCropped: (result) {
                  switch (result) {
                    case CropSuccess(:final croppedImage):
                      Navigator.of(context).pop(croppedImage);
                    case CropFailure():
                      Navigator.of(context).pop();
                  }
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: MsButton(
                label: _cropping ? l10n.photoCropping : l10n.photoUse,
                onHero: true,
                onPressed: _cropping
                    ? null
                    : () {
                        setState(() => _cropping = true);
                        _controller.crop();
                      },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
