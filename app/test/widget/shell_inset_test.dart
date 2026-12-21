import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

/// The shell bug of 2026-12-22: `MediaQuery.removePadding(context: …)` builds
/// its MediaQuery FROM the context it is given. The shell passed its own
/// context — which sits ABOVE the Scaffold — so the bar-height bottom padding
/// `extendBody` injects for the body was thrown away, and the last rows of
/// every tab hid under the tab bar. The fix reads the context INSIDE the
/// body (a Builder). This test pins both halves: the broken pattern loses
/// the padding, the shipped pattern keeps it.
void main() {
  Future<double> probe(WidgetTester tester, {required bool throughBuilder}) async {
    double seen = -1;
    final shell = Builder(
      builder: (shellContext) => Scaffold(
        extendBody: true,
        bottomNavigationBar: const SizedBox(height: 100),
        body: Column(
          children: [
            Expanded(
              child: throughBuilder
                  ? Builder(
                      builder: (body) => MediaQuery.removePadding(
                        context: body,
                        removeTop: true,
                        child: Builder(builder: (context) {
                          seen = MediaQuery.paddingOf(context).bottom;
                          return const SizedBox();
                        }),
                      ),
                    )
                  : MediaQuery.removePadding(
                      context: shellContext,
                      removeTop: true,
                      child: Builder(builder: (context) {
                        seen = MediaQuery.paddingOf(context).bottom;
                        return const SizedBox();
                      }),
                    ),
            ),
          ],
        ),
      ),
    );
    await tester.pumpWidget(MaterialApp(home: shell));
    return seen;
  }

  testWidgets('removePadding from the shell context loses the bar padding (the bug)', (tester) async {
    expect(await probe(tester, throughBuilder: false), 0, reason: 'the outer context predates the Scaffold, so the bar height is gone');
  });

  testWidgets('removePadding from a body Builder keeps the bar padding (the fix)', (tester) async {
    expect(await probe(tester, throughBuilder: true), 100, reason: 'the body context carries the bar-height padding extendBody injects');
  });
}
