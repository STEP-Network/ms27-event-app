import 'package:flutter_test/flutter_test.dart';
import 'package:ms27_app/core/sync/sync_plan.dart';

void main() {
  const remote = {'program': 4, 'lists': 2, 'share_templates': 1, 'feature_flags': 3, 'speakers': 9};

  test('never-synced collections are all pulled, in tracked order', () {
    expect(planSync(remote, const {}, tracked: const ['program', 'lists', 'feature_flags']), ['program', 'lists', 'feature_flags']);
  });

  test('only newer server versions are pulled', () {
    final local = {'program': 4, 'lists': 1, 'share_templates': 1, 'feature_flags': 0};
    expect(planSync(remote, local, tracked: const ['program', 'lists', 'share_templates', 'feature_flags']), ['lists', 'feature_flags']);
  });

  test('untracked manifest keys are ignored; missing remote keys are skipped', () {
    expect(planSync(remote, const {}, tracked: const ['program', 'practical_info']), ['program']);
    expect(planSync(remote, const {'program': 4}, tracked: const ['program']), isEmpty);
  });

  test('without a tracked list every remote key counts', () {
    expect(planSync(const {'a': 1, 'b': 2}, const {'a': 1}), ['b']);
  });
}
