import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/widgets/widgets.dart';

/// Full-screen camera with a framed viewfinder for the ConferenceManager
/// confirmation QR (decision D8: the payload is the participant id as digits).
/// Pops with the decoded value, or null when dismissed. A denied camera shows a
/// card with a link to Settings instead of a black screen.
Future<String?> showScanTicketPage(BuildContext context) => Navigator.of(context, rootNavigator: true).push<String>(
  MaterialPageRoute(fullscreenDialog: true, builder: (_) => const ScanTicketPage()),
);

class ScanTicketPage extends StatefulWidget {
  const ScanTicketPage({super.key});

  @override
  State<ScanTicketPage> createState() => _ScanTicketPageState();
}

class _ScanTicketPageState extends State<ScanTicketPage> {
  final _controller = MobileScannerController(formats: const [BarcodeFormat.qrCode]);
  bool _done = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    if (_done) return;
    final value = capture.barcodes.map((b) => b.rawValue ?? b.displayValue).whereType<String>().firstOrNull;
    if (value == null || value.isEmpty) return;
    _done = true;
    Navigator.of(context).pop(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(
            controller: _controller,
            onDetect: _onDetect,
            errorBuilder: (context, error) => _ErrorCard(error: error),
          ),
          const _Viewfinder(),
          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Row(
                    children: [
                      MsIconButton(icon: const MsIcon('x'), label: l10n.close, onHero: true, onPressed: () => Navigator.of(context).pop()),
                      const Spacer(),
                      ValueListenableBuilder(
                        valueListenable: _controller,
                        builder: (_, state, _) => state.torchState == TorchState.unavailable
                            ? const SizedBox.shrink()
                            : MsIconButton(
                                icon: const MsIcon('star'),
                                label: l10n.scanTorch,
                                onHero: true,
                                onPressed: _controller.toggleTorch,
                              ),
                      ),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(28, 0, 28, 36),
                  child: Column(
                    children: [
                      Text(l10n.scanTitle, textAlign: TextAlign.center, style: MsText.style(size: 20, weight: 700, color: Colors.white)),
                      const SizedBox(height: 8),
                      Text(l10n.scanHint, textAlign: TextAlign.center, style: MsText.body.copyWith(color: const Color(0xD9FFFFFF))),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Dimmed surround with a 260 px rounded window and cyan corner marks.
class _Viewfinder extends StatelessWidget {
  const _Viewfinder();

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(painter: _ViewfinderPainter(), child: const SizedBox.expand()),
  );
}

class _ViewfinderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const side = 260.0;
    final rect = Rect.fromCenter(center: Offset(size.width / 2, size.height / 2 - 40), width: side, height: side);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(24));
    final dim = Path()
      ..addRect(Offset.zero & size)
      ..addRRect(rrect)
      ..fillType = PathFillType.evenOdd;
    canvas.drawPath(dim, Paint()..color = const Color(0x99000000));
    final stroke = Paint()
      ..color = MsBrand.cyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    const len = 36.0;
    for (final (dx, dy) in const [(1, 1), (-1, 1), (1, -1), (-1, -1)]) {
      final corner = Offset(dx > 0 ? rect.left : rect.right, dy > 0 ? rect.top : rect.bottom);
      canvas.drawLine(corner + Offset(0, dy * 18.0), corner + Offset(0, dy * len), stroke);
      canvas.drawLine(corner + Offset(dx * 18.0, 0), corner + Offset(dx * len, 0), stroke);
    }
  }

  @override
  bool shouldRepaint(_ViewfinderPainter oldDelegate) => false;
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({required this.error});
  final MobileScannerException error;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final denied = error.errorCode == MobileScannerErrorCode.permissionDenied;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: MsCard(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                denied ? l10n.scanCameraDeniedTitle : l10n.scanCameraUnavailable,
                style: MsText.style(size: 17, weight: 700, color: context.ms.tx),
              ),
              if (denied) ...[
                const SizedBox(height: 8),
                Text(l10n.scanCameraDeniedBody, style: MsText.body.copyWith(color: context.ms.mut)),
                const SizedBox(height: 16),
                MsButton(label: l10n.scanOpenSettings, onPressed: openAppSettings),
              ],
              const SizedBox(height: 10),
              MsButton.ghost(label: l10n.onboardFindByEmail, onPressed: () => Navigator.of(context).pop()),
            ],
          ),
        ),
      ),
    );
  }
}
