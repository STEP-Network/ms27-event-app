import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../core/storage/prefs.dart';
import '../env.dart';

part 'theme_mode_provider.g.dart';

const _key = 'theme_mode';

/// Three-state appearance setting, persisted in shared_preferences. Default light,
/// like the prototype.
@Riverpod(keepAlive: true)
class ThemeModeSetting extends _$ThemeModeSetting {
  @override
  ThemeMode build() {
    final stored = Env.themeOverride ?? ref.watch(prefsProvider).getString(_key);
    return ThemeMode.values.firstWhere(
      (m) => m.name == stored,
      orElse: () => ThemeMode.light,
    );
  }

  Future<void> set(ThemeMode mode) async {
    state = mode;
    await ref.read(prefsProvider).setString(_key, mode.name);
  }
}
