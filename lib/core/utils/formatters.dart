import 'package:intl/intl.dart';

class AppFormatters {
  static String currency(double amount, {bool showDecimals = false}) {
    final formatter = NumberFormat(showDecimals ? '#,##0.00' : '#,##0', 'en_US');
    return 'Rs. ${formatter.format(amount)}';
  }

  static String shortDate(DateTime date) {
    return DateFormat('MMM d').format(date);
  }

  static String fullDate(DateTime date) {
    return DateFormat('dd-MMM-yyyy').format(date);
  }

  static String monthYear(DateTime date) {
    return DateFormat('MMMM yyyy').format(date);
  }

  static String greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning,';
    if (hour < 17) return 'Good afternoon,';
    return 'Good evening,';
  }
}
