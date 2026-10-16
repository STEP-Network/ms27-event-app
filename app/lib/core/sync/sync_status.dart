import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sync_status.g.dart';

/// What the last sync pass learned about the backend, for the "Offline, showing
/// cached programme" affordance.
class SyncState {
  const SyncState({this.offline = false, this.lastSyncedAt, this.lastError, this.healthy});

  final bool offline;
  final DateTime? lastSyncedAt;
  final String? lastError;

  /// `GET /health` result against the HTTP backend (null in mock mode / unknown).
  final bool? healthy;

  SyncState copyWith({bool? offline, DateTime? lastSyncedAt, String? lastError, bool? healthy}) => SyncState(
    offline: offline ?? this.offline,
    lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    lastError: lastError,
    healthy: healthy ?? this.healthy,
  );
}

@Riverpod(keepAlive: true)
class SyncStatus extends _$SyncStatus {
  @override
  SyncState build() => const SyncState();

  void online() => state = state.copyWith(offline: false, lastSyncedAt: DateTime.now());

  void failed(String error, {required bool network}) => state = state.copyWith(offline: network, lastError: error);

  void health(bool ok) => state = state.copyWith(healthy: ok);
}
