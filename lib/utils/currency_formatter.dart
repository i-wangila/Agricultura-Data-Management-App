import 'package:intl/intl.dart';

class CurrencyFormatter {
  static final NumberFormat _kshFormatter = NumberFormat.currency(
    locale: 'en_KE',
    symbol: 'KSh ',
    decimalDigits: 0,
  );

  static final NumberFormat _kshFormatterWithDecimals = NumberFormat.currency(
    locale: 'en_KE',
    symbol: 'KSh ',
    decimalDigits: 2,
  );

  /// Format amount in Kenyan Shillings without decimals
  /// Example: formatKsh(1500) returns "KSh 1,500"
  static String formatKsh(double amount) {
    return _kshFormatter.format(amount);
  }

  /// Format amount in Kenyan Shillings with decimals
  /// Example: formatKshWithDecimals(1500.50) returns "KSh 1,500.50"
  static String formatKshWithDecimals(double amount) {
    return _kshFormatterWithDecimals.format(amount);
  }

  /// Format compact currency for large amounts
  /// Example: formatCompactKsh(1500000) returns "KSh 1.5M"
  static String formatCompactKsh(double amount) {
    if (amount >= 1000000) {
      return 'KSh ${(amount / 1000000).toStringAsFixed(1)}M';
    } else if (amount >= 1000) {
      return 'KSh ${(amount / 1000).toStringAsFixed(1)}K';
    } else {
      return formatKsh(amount);
    }
  }

  /// Parse KSh string back to double
  /// Example: parseKsh("KSh 1,500") returns 1500.0
  static double parseKsh(String kshString) {
    final cleanString = kshString
        .replaceAll('KSh', '')
        .replaceAll(',', '')
        .trim();
    return double.tryParse(cleanString) ?? 0.0;
  }

  /// Format price change with + or - indicator
  /// Example: formatPriceChange(150.0) returns "+KSh 150"
  static String formatPriceChange(double change) {
    final prefix = change >= 0 ? '+' : '';
    return '$prefix${formatKsh(change)}';
  }
}
