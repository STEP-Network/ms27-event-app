/// Notification preference keys (`NotificationPrefs`), in display order. The
/// server treats a missing key as unchanged, so only the delta is sent.
const notificationPrefKeys = ['reminders', 'meetings', 'chat', 'broadcasts', 'sponsored', 'ratingPrompts'];

/// Defaults when the server has not answered yet: everything on.
const defaultNotificationPrefs = {'reminders': true, 'meetings': true, 'chat': true, 'broadcasts': true, 'sponsored': true, 'ratingPrompts': true};

/// Keys whose value changed from [before] to [after] (the `PUT /me/prefs` body).
Map<String, bool> prefsDiff(Map<String, bool> before, Map<String, bool> after) => {
  for (final e in after.entries)
    if (notificationPrefKeys.contains(e.key) && before[e.key] != e.value) e.key: e.value,
};
