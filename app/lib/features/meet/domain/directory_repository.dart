import '../../../core/data/apis.dart';
import '../../../core/models/models.dart';

/// Other attendees: the cached directory, one person's detail and the
/// server's suggestions. Search and group filters run over the cache so the
/// Meet tab works offline; [search] also asks the server when it can.
abstract class DirectoryRepository {
  Stream<List<Person>> watchPeople();
  Stream<List<Recommendation>> watchRecommendations();

  /// `GET /directory` first page(s) into the cache.
  Future<void> refresh();

  /// Server search for [query] / [group]; results are merged into the cache.
  Future<void> search({String query = '', String group = 'all'});

  /// `GET /directory/:id`; null when hidden or unknown. Refreshes the cache.
  Future<PersonDetail?> fetchPerson(String id);

  Future<void> refreshRecommendations();
}
