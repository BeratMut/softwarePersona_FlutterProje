import 'package:flutter/material.dart';

/// Uygulama tasarım sabitleri
class AppConstants {
  /// Padding ve margin değerleri
  static const double paddingXSmall = 4.0;
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;

  /// Border radius değerleri
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusXLarge = 16.0;

  /// Animasyon süresi (ms)
  static const Duration animationDuration = Duration(milliseconds: 300);
}

/// Uygulama renk paleti
class AppColors {
  /// Primary renkler
  static const Color primaryColor = Color(0xFF6366F1);
  static const Color primaryLight = Color(0xFFE0E7FF);
  static const Color primaryDark = Color(0xFF4F46E5);

  /// Secondary renkler
  static const Color secondaryColor = Color(0xFF10B981);
  static const Color secondaryLight = Color(0xFFD1FAE5);

  /// Neutral renkler
  static const Color backgroundColor = Color(0xFFFAFAFA);
  static const Color surfaceColor = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1F2937);
  static const Color textSecondary = Color(0xFF6B7280);
  static const Color dividerColor = Color(0xFFE5E7EB);
  static const Color borderColor = Color(0xFFD1D5DB);

  /// Status renkler
  static const Color successColor = Color(0xFF10B981);
  static const Color errorColor = Color(0xFFEF4444);
  static const Color warningColor = Color(0xFFF59E0B);
  static const Color infoColor = Color(0xFF3B82F6);

  /// Rating rengi
  static const Color ratingColor = Color(0xFFFCD34D);
}
