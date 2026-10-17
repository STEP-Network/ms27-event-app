import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../app/env.dart';
import '../../../app/l10n/app_localizations.dart';
import '../../../app/theme/ms_colors.dart';
import '../../../app/theme/ms_text.dart';
import '../../../core/mock/mock_server.dart';
import '../../../core/models/models.dart';
import '../../../core/widgets/widgets.dart';
import '../../meet/data/cached_directory_repository.dart';

/// Opens a scanner and resolves with the raw payload (null when dismissed).
typedef TicketScanner = Future<String?> Function(BuildContext context, {required String title, required String hint});

/// Full-screen camera for an attendee's check-in QR (`MS27|<id>|<mac>`). Pops
/// with the raw payload — it is sent to the server verbatim, never parsed into
/// navigation. Dev/mock builds add the prototype's "tap to simulate" list.
Future<String?> showTicketScanPage(BuildContext context, {required String title, required String hint}) =>
    Navigator.of(context, rootNavigator: true).push<String>(
      MaterialPageRoute(fullscreenDialog: true, builder: (_) => TicketScanPage(title: title, hint: hint)),
    );

class TicketScanPage extends ConsumerStatefulWidget {
  const TicketScanPage({super.key, required this.title, required this.hint});
  final String title;
  final String hint;

  @override
  ConsumerState<TicketScanPage> createState() => _TicketScanPageState();
}

class _TicketScanPageState extends ConsumerState<TicketScanPage> {
  final _controller = MobileScannerController(formats: const [BarcodeFormat.qrCode]);
  bool _done = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _finish(String value) {
    if (_done) return;
    _done = true;
    Navigator.of(context).pop(value);
  }

  void _onDetect(BarcodeCapture capture) {
    final value = capture.barcodes.map((b) => b.rawValue ?? b.displayValue).whereType<String>().firstOrNull;
    if (value != null && value.isNotEmpty) _finish(value);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final showSim = Env.showDevTools && Env.isMock;
    final people = showSim ? (ref.watch(peopleProvider).value ?? const <Person>[]).take(4).toList() : const <Person>[];
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        fit: StackFit.expand,
        children: [
          MobileScanner(controller: _controller, onDetect: _onDetect, errorBuilder: (_, _) => const SizedBox.shrink(), placeholderBuilder: (_) => const SizedBox.shrink()),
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
                      MsIconButton(icon: const MsIcon('star'), label: l10n.scanTorch, onHero: true, onPressed: _controller.toggleTorch),
                    ],
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(28, 0, 28, 24),
                  child: Column(
                    children: [
                      Text(widget.title, textAlign: TextAlign.center, style: MsText.style(size: 20, weight: 700, color: Colors.white)),
                      const SizedBox(height: 8),
                      Text(widget.hint, textAlign: TextAlign.center, style: MsText.body.copyWith(color: const Color(0xD9FFFFFF))),
                      if (showSim) ...[
                        const SizedBox(height: 16),
                        Text(l10n.simulateScanLabel, style: MsText.style(size: 13, weight: 700, color: Colors.white)),
                        const SizedBox(height: 8),
                        MsChipWrap(
                          alignment: WrapAlignment.center,
                          children: [
                            MsChip(label: l10n.simulateMyTicket, onHero: true, onTap: () => _finish(MockServer.mockQrPayload)),
                            for (final p in people) MsChip(label: p.name, onHero: true, onTap: () => _finish(ref.read(mockServerProvider).sampleQrFor(p))),
                          ],
                        ),
                      ],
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

class _Viewfinder extends StatelessWidget {
  const _Viewfinder();

  @override
  Widget build(BuildContext context) => IgnorePointer(child: CustomPaint(painter: _ViewfinderPainter(), child: const SizedBox.expand()));
}

class _ViewfinderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    const side = 250.0;
    final rect = Rect.fromCenter(center: Offset(size.width / 2, size.height / 2 - 80), width: side, height: side);
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(24));
    canvas.drawPath(
      Path()
        ..addRect(Offset.zero & size)
        ..addRRect(rrect)
        ..fillType = PathFillType.evenOdd,
      Paint()..color = const Color(0x99000000),
    );
    final stroke = Paint()
      ..color = MsBrand.cyan
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    for (final (dx, dy) in const [(1, 1), (-1, 1), (1, -1), (-1, -1)]) {
      final corner = Offset(dx > 0 ? rect.left : rect.right, dy > 0 ? rect.top : rect.bottom);
      canvas.drawLine(corner + Offset(0, dy * 18.0), corner + Offset(0, dy * 36.0), stroke);
      canvas.drawLine(corner + Offset(dx * 18.0, 0), corner + Offset(dx * 36.0, 0), stroke);
    }
  }

  @override
  bool shouldRepaint(_ViewfinderPainter oldDelegate) => false;
}
