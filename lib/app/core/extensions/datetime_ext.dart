extension DateTimeExt on DateTime {
  String toUtcString() {
    return toUtc().toIso8601String();
  }

  int toUtcEpoch() {
    return toUtc().millisecondsSinceEpoch;
  }
}