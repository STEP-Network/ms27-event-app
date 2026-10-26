import '../../../core/models/models.dart';

/// Editable content from the portal (lists, partner strip, share kit, feature
/// flags, practical info…). Nothing in the UI is hard-coded; everything comes
/// through here.
abstract class ContentRepository {
  Stream<EventLists> watchLists();
  Stream<List<PartnerSlide>> watchPartnerSlides();
  Stream<PartnerCatalog> watchPartners();
  Stream<KitTemplates?> watchKit();

  /// A `/content/:key` document's `data` (null until first synced).
  Stream<Map<String, Object?>?> watchDoc(String key);

  /// Pulls one manifest collection (`program` excluded; see ProgramRepository).
  ///
  /// [manifestVersion] is what the manifest claimed, used only to decide
  /// whether to ask at all and as a last-resort stand-in for a response that
  /// carries no `version`; what gets recorded is the version the response
  /// actually carried.
  Future<void> refreshCollection(String collection, {int manifestVersion = 0});

  /// Pulls `/partners` and `/partner-slots` (not in the manifest; every tick).
  Future<void> refreshPartners();

  /// Pulls everything (first launch / forced resync).
  Future<void> refresh();
}
