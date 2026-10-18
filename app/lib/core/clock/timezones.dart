import 'package:timezone/data/latest_all.dart' as tzdata;
import 'package:timezone/timezone.dart' as tz;

bool _ready = false;

/// Loads the tz database once (`latest_all`: Europe/Copenhagen is a backward
/// link that the trimmed sets drop). Called by `bootstrap()` and by anything
/// that may run before it (the mock server in unit tests).
void ensureTimeZonesLoaded() {
  if (_ready) return;
  try {
    tz.getLocation('Europe/Copenhagen');
    _ready = true;
    return;
  } on Object {
    // Not initialised yet.
  }
  tzdata.initializeTimeZones();
  _ready = true;
}
