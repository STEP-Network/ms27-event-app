/// Notification preference keys (`NotificationPrefs`), in display order. The
/// server treats a missing key as unchanged, so only the delta is sent.
/// `programme` joined on 2026-10-27, with the server category of the same
/// name: a session in your day moving, changing room or being cancelled is
/// worth a notification, and an attendee who disagrees needs somewhere to say
/// so. A key the server does not know yet is simply never echoed back, so the
/// row degrades to its default rather than breaking.
const notificationPrefKeys = ['reminders', 'meetings', 'chat', 'broadcasts', 'sponsored', 'programme', 'ratingPrompts'];

/// Defaults when the server has not answered yet: everything on.
const defaultNotificationPrefs = {
  'reminders': true,
  'meetings': true,
  'chat': true,
  'broadcasts': true,
  'sponsored': true,
  'programme': true,
  'ratingPrompts': true,
};

/// Keys whose value changed from [before] to [after] (the `PUT /me/prefs` body).
Map<String, bool> prefsDiff(Map<String, bool> before, Map<String, bool> after) => {
  for (final e in after.entries)
    if (notificationPrefKeys.contains(e.key) && before[e.key] != e.value) e.key: e.value,
};
