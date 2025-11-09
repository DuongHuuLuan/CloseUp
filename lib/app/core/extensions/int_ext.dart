extension IntExt on int {
  int? toNullable() {
    return this == 0 ? null : this;
  }

  DateTime toLocalDateTime() {
    return DateTime.fromMillisecondsSinceEpoch(this).toLocal();
  }
}