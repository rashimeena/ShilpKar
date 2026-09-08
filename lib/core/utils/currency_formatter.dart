import 'package:intl/intl.dart';

abstract class CurrencyFormatter {
  static String formatRupee(double amount) {
    final formatter = NumberFormat.currency(
      locale: 'en_IN',
      symbol: '₹',
      decimalDigits: 0,
    );
    return formatter.format(amount);
  }
}
