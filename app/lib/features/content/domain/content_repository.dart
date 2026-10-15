import '../../../core/models/models.dart';

/// Editable content from the portal (lists, partner strip, share kit…). Nothing in
/// the UI is hard-coded; everything comes through here.
abstract class ContentRepository {
  Stream<EventLists> watchLists();
  Stream<List<PromoGroup>> watchPromo();
  Stream<KitTemplates?> watchKit();
  Future<void> refresh();
}
