/// Pure helpers behind the analytics sink (unit-tested without Drift or Dio).
library;

import 'dart:convert';

import '../db/app_database.dart';

/// `POST /analytics/batch` limits.
const maxCountersPerBatch = 200;
const maxEventsPerBatch = 100;

/// Minute bucket a counter belongs to (UTC, seconds dropped).
DateTime minuteBucket(DateTime t) {
  final u = t.toUtc();
  return DateTime.utc(u.year, u.month, u.day, u.hour, u.minute);
}

bool isCounter(AnalyticsEventRow r) => r.minute != null;

/// Request body for one batch: `{counters: [{kind, refId, n, minute}], events:
/// [{kind, refId?, meta?, occurredAt}]}`. Callers pass at most the per-batch limits.
Map<String, Object?> batchBody(List<AnalyticsEventRow> rows) => {
  'counters': [
    for (final r in rows.where(isCounter))
      {'kind': r.kind, 'refId': r.refId ?? '', 'n': r.n.clamp(1, 10000), 'minute': r.minute!.toUtc().toIso8601String()},
  ],
  'events': [
    for (final r in rows.where((r) => !isCounter(r)))
      {
        'kind': r.kind,
        if (r.refId != null) 'refId': r.refId,
        if (r.metaJson != null) 'meta': jsonDecode(r.metaJson!),
        'occurredAt': r.occurredAt.toUtc().toIso8601String(),
      },
  ],
};

/// Splits pending rows into bodies that respect the limits, oldest first.
List<List<AnalyticsEventRow>> splitBatches(List<AnalyticsEventRow> rows, {int counters = maxCountersPerBatch, int events = maxEventsPerBatch}) {
  final c = rows.where(isCounter).toList();
  final e = rows.where((r) => !isCounter(r)).toList();
  final out = <List<AnalyticsEventRow>>[];
  while (c.isNotEmpty || e.isNotEmpty) {
    final takeC = c.length < counters ? c.length : counters;
    final takeE = e.length < events ? e.length : events;
    out.add([...c.sublist(0, takeC), ...e.sublist(0, takeE)]);
    c.removeRange(0, takeC);
    e.removeRange(0, takeE);
  }
  return out;
}
