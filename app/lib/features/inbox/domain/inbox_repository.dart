import '../../../core/models/models.dart';

abstract class InboxRepository {
  Stream<List<InboxItem>> watchItems();
  Stream<int> watchUnreadCount();
  Future<void> markRead(String id);
  Future<void> markAllRead();
  Future<void> refresh();
}
