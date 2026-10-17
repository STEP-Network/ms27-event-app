import '../../../core/models/models.dart';

abstract class InboxRepository {
  Stream<List<InboxItem>> watchItems();
  Stream<int> watchUnreadCount();
  Future<void> markRead(String id);
  Future<void> markAllRead();

  /// Adds a row that arrived by push before the next sync.
  Future<void> addLocal(InboxItem item);

  /// `POST /pushes/:id/opened` when a tapped row came from a push.
  Future<void> pushOpened(String pushId);
  Future<void> refresh();
}
