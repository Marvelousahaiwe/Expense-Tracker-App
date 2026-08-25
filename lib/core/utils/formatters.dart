import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class Formatters {
  Formatters._();

  static final NumberFormat _currencyFormatter = NumberFormat.currency(
    symbol: '₦',
    decimalDigits: 0,
  );

  static final DateFormat _dateFormat = DateFormat('MMM d, yyyy');
  static final DateFormat _detailedDateFormat = DateFormat('EEEE, MMM d, yyyy');

  /// Formats double amount to currency string. e.g. -45.50 -> "-$45.50" or 120 -> "$120.00"
  static String formatCurrency(double amount, {bool showSign = false}) {
    final absAmount = amount.abs();
    final formatted = _currencyFormatter.format(absAmount);
    if (amount < 0) {
      return formatted;
    } else if (amount > 0 && showSign) {
      return '+$formatted';
    }
    return formatted;
  }

  /// Parses date string "2024-02-10" or DateTime object
  static String formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return _dateFormat.format(date);
    } catch (_) {
      return dateString;
    }
  }

  static String formatDetailedDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return _detailedDateFormat.format(date);
    } catch (_) {
      return dateString;
    }
  }

  static IconData getCategoryIcon(String category) {
    switch (category.trim().toLowerCase()) {
      case 'groceries':
        return Icons.shopping_cart_outlined;
      case 'transportation':
        return Icons.directions_car_outlined;
      case 'dining':
        return Icons.restaurant_outlined;
      case 'entertainment':
        return Icons.movie_outlined;
      case 'healthcare':
        return Icons.medical_services_outlined;
      case 'shopping':
        return Icons.shopping_bag_outlined;
      case 'utilities':
        return Icons.receipt_long_outlined;
      default:
        return Icons.category_outlined;
    }
  }
}
