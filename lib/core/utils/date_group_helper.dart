class DateGroupHelper {
  DateGroupHelper._();

  static String group(DateTime date) {
    final now = DateTime.now();

    final today = DateTime(now.year, now.month, now.day);

    final messageDay = DateTime(date.year, date.month, date.day);

    final difference = today.difference(messageDay).inDays;

    if (difference == 0) {
      return "Today";
    }

    if (difference == 1) {
      return "Yesterday";
    }

    if (difference <= 7) {
      return "Previous 7 Days";
    }

    if (difference <= 30) {
      return "Previous 30 Days";
    }

    return "Older";
  }
}
