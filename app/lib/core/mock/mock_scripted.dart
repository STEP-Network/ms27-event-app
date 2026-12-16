part of 'mock_server.dart';

/// The prototype's simulated server activity (`startTimers`, the accept and
/// chat-reply timeouts), delivered as inbox rows + [MockPush]es.
extension MockScripted on MockServer {
  /// Called once the account is bound and onboarded: sponsored push after 22 s,
  /// lead note after 40 s, critical organiser message after 60 s.
  void startScripted() {
    if (_scriptedStarted) return;
    _scriptedStarted = true;
    debugPrint('mock: scripted events armed (sponsored 22 s, lead 40 s, critical 60 s)');
    _after(const Duration(seconds: 22), () {
      if (!onboardingCompleted || !scriptedSent.add('sp1')) return;
      _push(
        InboxItem(
          id: 'sp1',
          kind: InboxKind.sponsored,
          sponsor: 'Adform',
          title: 'Meet Adform at the expo',
          body: 'Drop by the Adform stand in the expo for a coffee and a chat with the team.',
          createdAt: DateTime.now(),
          deepLink: 'ms27://more/inbox',
          pushId: 'push-sp1',
        ),
        source: 'Sponsored by Adform',
        title: 'Meet Adform at the expo',
      );
    });
    // A stand scans the badge and ASKS (2026-12-16). It used to announce
    // that the details had already gone, off a standing yes; now the demo
    // walks the same path a real attendee does, so the request shows up in
    // the inbox and in the bar and nothing is shared until it is answered.
    _after(const Duration(seconds: 40), () {
      if (!scriptedSent.add('lead1')) return;
      final id = scriptedLead();
      _push(
        InboxItem(
          id: 'lead1',
          kind: InboxKind.lead,
          title: 'Adform would like your details',
          body: 'They scanned your badge at their stand. Tap to share your name, title, company and email — or say no.',
          createdAt: DateTime.now(),
          deepLink: 'ms27://more/requests?lead=$id',
        ),
        banner: false,
      );
    });
    _after(const Duration(seconds: 60), () {
      if (!scriptedSent.add('cr1')) return;
      _push(
        InboxItem(
          id: 'cr1',
          kind: InboxKind.critical,
          title: 'Main Stage running 10 min late',
          body: 'The debate now starts at 13:40. Breakouts are on time.',
          createdAt: DateTime.now(),
          deepLink: 'ms27://more/inbox',
          pushId: 'push-cr1',
        ),
        source: 'From the organisers',
        body: 'Main Stage running 10 min late. The debate now starts at 13:40.',
      );
    });
  }

  /// The other party accepts an outgoing request after [delay] (5 s for a new
  /// request, 2.5 s for a counter-offer on their own request).
  void scheduleAccept(String meetingId, Duration delay) => _after(delay, () {
    final m = meetings.where((x) => x.id == meetingId).firstOrNull;
    if (m == null || m.status != MeetingStatus.pending || m.requesterId != MockServer.mockAccountId) return;
    m.status = MeetingStatus.accepted;
    final p = _person(m.recipientId);
    final where = _location(m.locationId)?.shortLabel ?? '';
    final body = "${hhmm(m.startMin)}, $where. It's in My day.";
    _push(
      InboxItem(
        id: 'a${DateTime.now().millisecondsSinceEpoch}',
        kind: InboxKind.accepted,
        title: '${p?.name ?? 'They'} accepted',
        body: body,
        createdAt: DateTime.now(),
        personId: m.recipientId,
        deepLink: 'ms27://meet/person/${m.recipientId}',
        pushId: 'push-accept-$meetingId',
      ),
    );
  });

  /// Chat auto-reply 2.2 s after my message, at most twice per meeting.
  void scheduleReply(MockMeeting m, String myText) {
    final theirs = messages.where((x) => x['meetingId'] == m.id && x['senderId'] != MockServer.mockAccountId).length;
    if (theirs >= 2) return;
    _after(const Duration(milliseconds: 2200), () {
      final other = m.otherOf(MockServer.mockAccountId);
      final text = myText.toLowerCase().contains('late') ? 'No problem, see you soon.' : 'Great, see you there!';
      messages.add(_message(m.id, other, text, 'text'));
      _push(
        InboxItem(
          id: 'c${DateTime.now().millisecondsSinceEpoch}',
          kind: InboxKind.chat,
          title: _person(other)?.name ?? '',
          body: text,
          createdAt: DateTime.now(),
          personId: other,
          deepLink: 'ms27://meet/chat/$other',
          pushId: 'push-chat-${m.id}',
        ),
      );
    });
  }

  /// End of the day (the app's clock passed the closing session): the NPS
  /// prompt the server would push after the event. Once per account.
  void sendNpsPrompt() {
    if (!onboardingCompleted || nps != null || !scriptedSent.add('nps1')) return;
    _push(
      InboxItem(
        id: 'nps1',
        kind: InboxKind.nps,
        title: "How was Media Summit '27?",
        body: 'One question, 20 seconds. It shapes next year.',
        createdAt: DateTime.now(),
        deepLink: 'ms27://more/nps',
        pushId: 'push-nps1',
      ),
      source: 'From the organisers',
    );
  }

  void _after(Duration d, void Function() fn) => _timers.add(Timer(d, fn));

  void _push(InboxItem item, {bool banner = true, String source = 'MS27', String? title, String? body}) {
    inbox.insert(0, item);
    if (!_pushes.isClosed) _pushes.add(MockPush(item: item, banner: banner, source: source, title: title, body: body));
  }
}
