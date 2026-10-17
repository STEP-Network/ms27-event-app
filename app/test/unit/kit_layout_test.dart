import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/features/kit/domain/kit_layout.dart';

/// Runs on the test font (every glyph is a square of the font size), so widths
/// are exact: a 10-character word at 104 px is 1040 px wide.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  TextStyle style(double s) => TextStyle(fontSize: s, fontWeight: FontWeight.w800);

  test('short headline keeps the largest size', () {
    final fit = fitHeadline("I'M", maxWidth: 600, maxHeight: 400, styleOf: style);
    expect(fit.size, 104);
    expect(fit.lines, 1);
  });

  test('a long word forces the size down until it fits the column', () {
    // 11 glyphs: fits 600 px only at ≤ 54 px → first step ≤ 54 is 52.
    final fit = fitHeadline('MEASUREMENT', maxWidth: 600, maxHeight: 400, styleOf: style);
    expect(fit.size, 52);
    expect(fit.painter.didExceedMaxLines, isFalse);
  });

  test('more than three lines shrinks; height cap shrinks further', () {
    const long = 'DATA & MEASUREMENT';
    final fit = fitHeadline(long, maxWidth: 600, maxHeight: 400, styleOf: style);
    expect(fit.lines, 2);
    expect(fit.size, 52);
    final tight = fitHeadline(long, maxWidth: 600, maxHeight: 100, styleOf: style);
    expect(tight.lines * tight.size * 1.02, lessThanOrEqualTo(100));
    expect(tight.size, 48);
  });

  test('falls back to 44 px with an ellipsis when nothing fits', () {
    final fit = fitHeadline(List.filled(40, 'WORD').join(' '), maxWidth: 600, maxHeight: 100, styleOf: style);
    expect(fit.size, 44);
    expect(fit.painter.didExceedMaxLines, isTrue);
  });

  test('shrinkToWidth steps down to the minimum and never below', () {
    final name = shrinkToWidth('ULRIK KRISTENSEN', maxWidth: 380, from: 34, min: 20, step: 2, styleOf: style);
    expect(name.width, lessThanOrEqualTo(380));
    expect(name.text!.style!.fontSize, 22);
    final tooLong = shrinkToWidth(List.filled(60, 'X').join(), maxWidth: 380, from: 34, min: 20, step: 2, styleOf: style);
    expect(tooLong.text!.style!.fontSize, 20);
    final role = shrinkToWidth('VP', maxWidth: 400, from: 22, min: 14, step: 1, styleOf: style);
    expect(role.text!.style!.fontSize, 22);
  });
}
