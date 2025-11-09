extension StringExt on String {
  String? toNullable() {
    return trim().isEmpty ? null : this;
  }

  DateTime toLocalDateTime() {
    return DateTime.parse(this).toLocal();
  }
}