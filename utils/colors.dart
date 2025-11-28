import 'package:flutter/material.dart';

/// Exact color palette matching React Tailwind CSS custom colors
class PsyColors {
  // Primary Green (from gradient: #3BB16A)
  static const Color psyGreen = Color(0xFF3BB16A);
  static const Color psyGreenLight = Color(0xFFE6F050);
  static const Color psyGreenDark = Color(0xFF2A854E);
  
  // Text Colors
  static const Color psyText = Color(0xFF1F2937); // gray-800
  static const Color psyGray = Color(0xFF6B7280); // gray-500
  
  // Background Colors
  static const Color psyBg = Color(0xFFF3F4F6); // gray-100
  static const Color psySurface = Color(0xFFFFFFFF); // white
  
  // Standard Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF000000);
  
  // Gray Scale (Tailwind)
  static const Color gray50 = Color(0xFFF9FAFB);
  static const Color gray100 = Color(0xFFF3F4F6);
  static const Color gray200 = Color(0xFFE5E7EB);
  static const Color gray300 = Color(0xFFD1D5DB);
  static const Color gray400 = Color(0xFF9CA3AF);
  static const Color gray500 = Color(0xFF6B7280);
  static const Color gray600 = Color(0xFF4B5563);
  static const Color gray700 = Color(0xFF374151);
  static const Color gray800 = Color(0xFF1F2937);
  static const Color gray900 = Color(0xFF111827);
  
  // Status Colors
  static const Color green100 = Color(0xFFD1FAE5);
  static const Color green600 = Color(0xFF059669);
  static const Color green700 = Color(0xFF047857);
  
  static const Color red50 = Color(0xFFFEF2F2);
  static const Color red100 = Color(0xFFFEE2E2);
  static const Color red500 = Color(0xFFEF4444);
  static const Color red600 = Color(0xFFDC2626);
  static const Color red700 = Color(0xFFB91C1C);
  
  static const Color orange100 = Color(0xFFFED7AA);
  static const Color orange400 = Color(0xFFFB923C);
  static const Color orange500 = Color(0xFFF97316);
  static const Color orange600 = Color(0xFFEA580C);
  static const Color orange700 = Color(0xFFC2410C);
  
  static const Color blue50 = Color(0xFFEFF6FF);
  static const Color blue100 = Color(0xFFDBEAFE);
  static const Color blue500 = Color(0xFF3B82F6);
  static const Color blue600 = Color(0xFF2563EB);
  
  static const Color purple50 = Color(0xFFF5F3FF);
  static const Color purple100 = Color(0xFFEDE9FE);
  static const Color purple600 = Color(0xFF9333EA);
}

/// Shadow definitions matching Tailwind
class PsyShadows {
  static List<BoxShadow> get soft => [
    BoxShadow(
      color: Colors.black.withOpacity(0.03),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];
  
  static List<BoxShadow> get softActive => [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 12,
      offset: const Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> get innerSoft => [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 4,
      inset: true,
    ),
  ];
  
  static List<BoxShadow> get lg => [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 15,
      offset: const Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> get xl => [
    BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 25,
      offset: const Offset(0, 10),
    ),
  ];
  
  static List<BoxShadow> get shadow2xl => [
    BoxShadow(
      color: Colors.black.withOpacity(0.25),
      blurRadius: 25,
      offset: const Offset(0, 25),
    ),
  ];
  
  static List<BoxShadow> get psyGreenShadow => [
    BoxShadow(
      color: PsyColors.psyGreen.withOpacity(0.3),
      blurRadius: 15,
      offset: const Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> get psyGreenShadow40 => [
    BoxShadow(
      color: PsyColors.psyGreen.withOpacity(0.4),
      blurRadius: 20,
      offset: const Offset(0, 8),
    ),
  ];
  
  static List<BoxShadow> get bottomNav => [
    BoxShadow(
      color: Colors.black.withOpacity(0.03),
      blurRadius: 20,
      offset: const Offset(0, -5),
    ),
  ];
}

