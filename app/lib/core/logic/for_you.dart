/// "For you" matching (prototype `forYou`): true when the attendee has at least one
/// interest and the item shares any of them. With no interests nothing is flagged, so
/// the "For you" filter is hidden and the fallback is the full programme.
bool isForYou(Iterable<String> itemInterests, Set<String> myInterests) =>
    myInterests.isNotEmpty && itemInterests.any(myInterests.contains);
