import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/features/live/domain/poll_math.dart';

void main() {
  test('percentages sum to 100 with largest remainder', () {
    expect(pollPercentages([1, 1, 1]), [34, 33, 33]);
    expect(pollPercentages([18, 61, 23]).fold<int>(0, (a, b) => a + b), 100);
    expect(pollPercentages([18, 61, 23]), [18, 60, 22]);
    expect(pollPercentages([0, 0]), [0, 0]);
    expect(pollPercentages([]), isEmpty);
    expect(pollPercentages([5]), [100]);
    expect(pollPercentages([2, 1]), [67, 33]);
  });

  test('NPS validation: a 0–10 score, comment ≤ 1000', () {
    expect(npsValidationError(null), 'score');
    expect(npsValidationError(-1), 'score');
    expect(npsValidationError(11), 'score');
    expect(npsValidationError(0), isNull);
    expect(npsValidationError(10), isNull);
    expect(npsValidationError(7, comment: 'y' * 1001), 'comment');
  });
}
