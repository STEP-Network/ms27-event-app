import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'prefs.g.dart';

/// Non-sensitive preferences (theme, UI state). Overridden in bootstrap with the loaded
/// instance; never holds tokens or identifiers (those live in secure storage).
@Riverpod(keepAlive: true)
SharedPreferences prefs(Ref ref) =>
    throw UnimplementedError('prefsProvider is overridden in bootstrap');
