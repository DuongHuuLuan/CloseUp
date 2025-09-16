// ignore_for_file: curly_braces_in_flow_control_structures

class TimeAgoHelper {
  /// Dạng ngắn gọn: "now", "2m", "3h", "1d"
  static String formatShort(DateTime dateTime) {
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inSeconds < 60)
      return "now";
    else if (diff.inMinutes < 60)
      return "${diff.inMinutes}m";
    else if (diff.inHours < 24)
      return "${diff.inHours}h";
    else if (diff.inDays < 7)
      return "${diff.inDays}d";
    else if (diff.inDays < 30)
      return "${(diff.inDays / 7).floor()}w";
    else if (diff.inDays < 365)
      return "${(diff.inDays / 30).floor()}M";
    else
      return "${(diff.inDays / 365).floor()}y";
  }

  /// Dạng đầy đủ: "10:24 AM", "Yesterday", "Mon", "12/09/2025"
  static String formatFull(DateTime dateTime) {
    final now = DateTime.now();
    final diff = now.difference(dateTime);

    if (diff.inDays == 0) {
      // Hôm nay → chỉ hiển thị giờ:phút
      return "${_twoDigits(dateTime.hour)}:${_twoDigits(dateTime.minute)}";
    } else if (diff.inDays == 1) {
      return "Yesterday";
    } else if (diff.inDays < 7) {
      // Hiển thị thứ (Mon, Tue...)
      return _weekdayName(dateTime.weekday);
    } else {
      // Ngày/tháng/năm
      return "${_twoDigits(dateTime.day)}/${_twoDigits(dateTime.month)}/${dateTime.year}";
    }
  }

  /// Kiểm tra có phải hôm nay không
  static bool isToday(DateTime dateTime) {
    final now = DateTime.now();
    return dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day;
  }

  /// Kiểm tra có phải hôm qua không
  static bool isYesterday(DateTime dateTime) {
    final now = DateTime.now();
    final yesterday = now.subtract(const Duration(days: 1));
    return dateTime.year == yesterday.year &&
        dateTime.month == yesterday.month &&
        dateTime.day == yesterday.day;
  }

  /// Kiểm tra có phải trong tuần này không
  static bool isThisWeek(DateTime dateTime) {
    final now = DateTime.now();
    final startOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final endOfWeek = startOfWeek.add(const Duration(days: 6));
    return dateTime.isAfter(startOfWeek) && dateTime.isBefore(endOfWeek);
  }

  /// Hỗ trợ hiển thị tên thứ ngắn (Mon, Tue, …)
  static String _weekdayName(int weekday) {
    switch (weekday) {
      case DateTime.monday:
        return "Mon";
      case DateTime.tuesday:
        return "Tue";
      case DateTime.wednesday:
        return "Wed";
      case DateTime.thursday:
        return "Thu";
      case DateTime.friday:
        return "Fri";
      case DateTime.saturday:
        return "Sat";
      case DateTime.sunday:
        return "Sun";
      default:
        return "";
    }
  }

  /// Hàm phụ: pad số 0
  static String _twoDigits(int n) => n.toString().padLeft(2, '0');
}
