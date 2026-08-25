import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Primary palette
  static const Color primary = Color(0xFF6366F1); // Indigo
  static const Color primaryDark = Color(0xFF4F46E5);
  static const Color primaryLight = Color(0xFFEEF2FF);
  
  // Neutral palette
  static const Color background = Color(0xFFF8FAFC);
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBorder = Color(0xFFE2E8F0);
  
  static const Color textPrimary = Color(0xFF0F172A);
  static const Color textSecondary = Color(0xFF64748B);
  static const Color textMuted = Color(0xFF94A3B8);

  // Financial status colors
  static const Color expense = Color(0xFFEF4444); // Red
  static const Color expenseBackground = Color(0xFFFEF2F2);
  static const Color income = Color(0xFF10B981);  // Emerald Green
  static const Color incomeBackground = Color(0xFFECFDF5);
  
  // Category specific colors
  static const Color groceries = Color(0xFF10B981);     // Emerald
  static const Color transportation = Color(0xFF3B82F6); // Blue
  static const Color dining = Color(0xFFF59E0B);         // Amber
  static const Color entertainment = Color(0xFF8B5CF6);  // Purple
  static const Color healthcare = Color(0xFFF43F5E);     // Rose
  static const Color shopping = Color(0xFF6366F1);       // Indigo
  static const Color utilities = Color(0xFF06B6D4);      // Cyan
  static const Color defaultCategory = Color(0xFF64748B); // Slate

  static Color getCategoryColor(String category) {
    switch (category.trim().toLowerCase()) {
      case 'groceries':
        return groceries;
      case 'transportation':
        return transportation;
      case 'dining':
        return dining;
      case 'entertainment':
        return entertainment;
      case 'healthcare':
        return healthcare;
      case 'shopping':
        return shopping;
      case 'utilities':
        return utilities;
      default:
        return defaultCategory;
    }
  }
}
