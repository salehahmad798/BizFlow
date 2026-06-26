import 'package:intl/intl.dart';

class Formatters {
  static String currency(double amount, {String symbol = '\$'}) {
    final formatter = NumberFormat.currency(symbol: symbol, decimalDigits: 2);
    return formatter.format(amount);
  }

  static String date(DateTime date, {String pattern = 'MMM dd, yyyy'}) {
    return DateFormat(pattern).format(date);
  }

  static String dateTime(DateTime date, {String pattern = 'MMM dd, yyyy hh:mm a'}) {
    return DateFormat(pattern).format(date);
  }

  static String percentage(double value) {
    return '${value.toStringAsFixed(1)}%';
  }

  static String number(double value) {
    return NumberFormat.decimalPattern().format(value);
  }

  static String initials(String name) {
    final parts = name.split(' ');
    if (parts.length > 1) {
      return '${parts[0][0].toUpperCase()}${parts[1][0].toUpperCase()}';
    }
    return name[0].toUpperCase();
  }
}
