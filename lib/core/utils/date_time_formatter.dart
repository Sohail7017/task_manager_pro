import 'package:intl/intl.dart';

class DateTimeFormatter {
  DateTimeFormatter._();

  static String formatDate(DateTime? date) {
    if (date == null) return "No Date";

    return DateFormat('dd MMM yyyy').format(date);
  }

  static String formatTime(DateTime? dateTime) {
    if (dateTime == null) return "--:--";

    return DateFormat('hh:mm a').format(dateTime);
  }

  static String formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return "--";

    return DateFormat('dd MMM yyyy • hh:mm a').format(dateTime);
  }
}