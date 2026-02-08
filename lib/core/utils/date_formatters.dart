import 'package:intl/intl.dart';

class AppDateFormatters {
  static final DateFormat _iso8601 = DateFormat('yyyy-MM-ddTHH:mm:ss');
  static final DateFormat _display = DateFormat('MMM d, yyyy • h:mm a');
  static final DateFormat _shortDisplay = DateFormat('MMM d');

  static String format(DateTime date) {
    return _display.format(date);
  }

  static String formatShort(DateTime date) {
    return _shortDisplay.format(date);
  }

  static String formatIso(DateTime date) {
    return _iso8601.format(date);
  }

  static DateTime? parseIso(String isoString) {
    try {
      return DateTime.parse(isoString);
    } catch (e) {
      return null;
    }
  }
}
