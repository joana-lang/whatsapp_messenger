String lastSeenMessage(int lastSeen) {
  final DateTime now = DateTime.now();
  final Duration differenceDuration = now.difference(
    DateTime.fromMillisecondsSinceEpoch(lastSeen),
  );

  if (differenceDuration.inSeconds <= 59) {
    return 'few moments';
  } else if (differenceDuration.inMinutes <= 59) {
    final mins = differenceDuration.inMinutes;
    return '$mins ${mins == 1 ? 'minute' : 'minutes'}';
  } else if (differenceDuration.inHours <= 23) {
    final hours = differenceDuration.inHours;
    return '$hours ${hours == 1 ? 'hour' : 'hours'}';
  } else {
    final days = differenceDuration.inDays;
    return '$days ${days == 1 ? 'day' : 'days'}';
  }
}
