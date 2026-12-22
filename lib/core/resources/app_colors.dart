import 'package:flutter/material.dart';

abstract class AppColors {
  // Brand & Primary Colors
  static const Color primary = Color(0xFF4F46E5); // Indigo
  static const Color primaryLight = Color(0xFFEEF2FF); // Soft Indigo tint for icon bg
  static const Color accent = Color(0xFFF43F5E); // Energetic Coral/Red

  // Backgrounds & Surfaces
  static const Color background = Color(0xFFF8FAFC); // Slate 50 (Off-white)
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE2E8F0); // Slate 200

  // Text Colors
  static const Color textPrimary = Color(0xFF0F172A); // Slate 900
  static const Color textSecondary = Color(0xFF64748B); // Slate 500
  static const Color textLight = Color(0xFF94A3B8); // Slate 400

  // Status Colors
  static const Color success = Color(0xFF10B981); // Emerald (Completed / Streak)
  static const Color successLight = Color(0xFFD1FAE5);
  static const Color warning = Color(0xFFF59E0B); // Amber (Minutes)
  static const Color warningLight = Color(0xFFFEF3C7);

  // Category Colors (Foreground & Soft Background pairs)
  static const Color cardioColor = Color(0xFFEF4444); // Red
  static const Color cardioBg = Color(0xFFFEE2E2);

  static const Color strengthColor = Color(0xFF3B82F6); // Blue
  static const Color strengthBg = Color(0xFFDBEAFE);

  static const Color flexibilityColor = Color(0xFF8B5CF6); // Purple
  static const Color flexibilityBg = Color(0xFFEDE9FE);

  static const Color defaultCategoryColor = Color(0xFF64748B);
  static const Color defaultCategoryBg = Color(0xFFF1F5F9);
}