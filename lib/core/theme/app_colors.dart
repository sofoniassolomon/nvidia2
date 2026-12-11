import 'package:flutter/material.dart';

abstract class AppColors {
  // Ember Palette (Default) - from DigiHealth CSS
  static const Map<String, Color> emberLight = {
    'primary': Color(0xFF0A6F80),      // teal-700
    'primaryVariant': Color(0xFF2459A8), // blue-700
    'secondary': Color(0xFFC1263A),    // coral-600
    'surface': Color(0xFFFFFFFF),
    'surfaceVariant': Color(0xFFF5F8FA),
    'background': Color(0xFFFAFCFD),
    'error': Color(0xFFC1263A),
    'onPrimary': Color(0xFFFFFFFF),
    'onSecondary': Color(0xFFFFFFFF),
    'onSurface': Color(0xFF0C2430),
    'onBackground': Color(0xFF0C2430),
    'onError': Color(0xFFFFFFFF),
    'outline': Color(0xFFD0D8E0),
    'outlineVariant': Color(0xFFE4E9EF),
    'shadow': Color(0x1A0C2430),
    'success': Color(0xFF1F8A5B),
    'warning': Color(0xFFF5A623),
    'info': Color(0xFF0A6F80),
    'chart1': Color(0xFFC1263A),
    'chart2': Color(0xFF0A6F80),
    'chart3': Color(0xFF8A7BE8),
    'chart4': Color(0xFFF5A623),
    'chart5': Color(0xFF1F8A5B),
  };

  static const Map<String, Color> emberDark = {
    'primary': Color(0xFF4FD1E8),      // teal-300
    'primaryVariant': Color(0xFF7BA3E8), // blue-300
    'secondary': Color(0xFFF58C7A),    // coral-300
    'surface': Color(0xFF142838),
    'surfaceVariant': Color(0xFF1E3548),
    'background': Color(0xFF0C1A28),
    'error': Color(0xFFF58C7A),
    'onPrimary': Color(0xFF0C2430),
    'onSecondary': Color(0xFF0C2430),
    'onSurface': Color(0xFFF0F4F8),
    'onBackground': Color(0xFFF0F4F8),
    'onError': Color(0xFF0C2430),
    'outline': Color(0xFF3A5066),
    'outlineVariant': Color(0xFF2A3F54),
    'shadow': Color(0x33000000),
    'success': Color(0xFF4FD18A),
    'warning': Color(0xFFF5C84A),
    'info': Color(0xFF4FD1E8),
    'chart1': Color(0xFFF58C7A),
    'chart2': Color(0xFF4FD1E8),
    'chart3': Color(0xFFB8A8E8),
    'chart4': Color(0xFFF5C84A),
    'chart5': Color(0xFF4FD18A),
  };

  // Ocean Palette
  static const Map<String, Color> oceanLight = {
    'primary': Color(0xFF1B6FD1),
    'primaryVariant': Color(0xFF0F9D8A),
    'secondary': Color(0xFF8A7BE8),
    'surface': Color(0xFFFFFFFF),
    'surfaceVariant': Color(0xFFF0F5FA),
    'background': Color(0xFFE8F0FA),
    'error': Color(0xFFE03E3E),
    'onPrimary': Color(0xFFFFFFFF),
    'onSecondary': Color(0xFFFFFFFF),
    'onSurface': Color(0xFF0F1A2A),
    'onBackground': Color(0xFF0F1A2A),
    'onError': Color(0xFFFFFFFF),
    'outline': Color(0xFFB8CCE0),
    'outlineVariant': Color(0xFFDCE4ED),
    'shadow': Color(0x1A0F1A2A),
    'success': Color(0xFF0F9D8A),
    'warning': Color(0xFFF5A623),
    'info': Color(0xFF1B6FD1),
    'chart1': Color(0xFF1B6FD1),
    'chart2': Color(0xFF0F9D8A),
    'chart3': Color(0xFF8A7BE8),
    'chart4': Color(0xFFF5A623),
    'chart5': Color(0xFFE03E3E),
  };

  static const Map<String, Color> oceanDark = {
    'primary': Color(0xFF5BA3E8),
    'primaryVariant': Color(0xFF4FD1C8),
    'secondary': Color(0xFFB8A8E8),
    'surface': Color(0xFF0F1A2A),
    'surfaceVariant': Color(0xFF1A2A3A),
    'background': Color(0xFF0A1420),
    'error': Color(0xFFF58C7A),
    'onPrimary': Color(0xFF0F1A2A),
    'onSecondary': Color(0xFF0F1A2A),
    'onSurface': Color(0xFFF0F4F8),
    'onBackground': Color(0xFFF0F4F8),
    'onError': Color(0xFF0F1A2A),
    'outline': Color(0xFF3A5066),
    'outlineVariant': Color(0xFF2A3F54),
    'shadow': Color(0x33000000),
    'success': Color(0xFF4FD1C8),
    'warning': Color(0xFFF5C84A),
    'info': Color(0xFF5BA3E8),
    'chart1': Color(0xFF5BA3E8),
    'chart2': Color(0xFF4FD1C8),
    'chart3': Color(0xFFB8A8E8),
    'chart4': Color(0xFFF5C84A),
    'chart5': Color(0xFFF58C7A),
  };

  // Forest Palette
  static const Map<String, Color> forestLight = {
    'primary': Color(0xFF1F8A5B),
    'primaryVariant': Color(0xFF2E7FB8),
    'secondary': Color(0xFF9B8CEF),
    'surface': Color(0xFFFFFFFF),
    'surfaceVariant': Color(0xFFF0FAF3),
    'background': Color(0xFFE8F5ED),
    'error': Color(0xFFE03E3E),
    'onPrimary': Color(0xFFFFFFFF),
    'onSecondary': Color(0xFFFFFFFF),
    'onSurface': Color(0xFF0A1A0F),
    'onBackground': Color(0xFF0A1A0F),
    'onError': Color(0xFFFFFFFF),
    'outline': Color(0xFFB8E0C8),
    'outlineVariant': Color(0xFFDCEDE4),
    'shadow': Color(0x1A0A1A0F),
    'success': Color(0xFF1F8A5B),
    'warning': Color(0xFFF5A623),
    'info': Color(0xFF2E7FB8),
    'chart1': Color(0xFF1F8A5B),
    'chart2': Color(0xFF2E7FB8),
    'chart3': Color(0xFF9B8CEF),
    'chart4': Color(0xFFF5A623),
    'chart5': Color(0xFFE03E3E),
  };

  static const Map<String, Color> forestDark = {
    'primary': Color(0xFF4FD18A),
    'primaryVariant': Color(0xFF5BA3E8),
    'secondary': Color(0xFFC8B8EF),
    'surface': Color(0xFF0A1A0F),
    'surfaceVariant': Color(0xFF14281A),
    'background': Color(0xFF08140A),
    'error': Color(0xFFF58C7A),
    'onPrimary': Color(0xFF0A1A0F),
    'onSecondary': Color(0xFF0A1A0F),
    'onSurface': Color(0xFFF0F8F2),
    'onBackground': Color(0xFFF0F8F2),
    'onError': Color(0xFF0A1A0F),
    'outline': Color(0xFF2A543A),
    'outlineVariant': Color(0xFF1A3A24),
    'shadow': Color(0x33000000),
    'success': Color(0xFF4FD18A),
    'warning': Color(0xFFF5C84A),
    'info': Color(0xFF5BA3E8),
    'chart1': Color(0xFF4FD18A),
    'chart2': Color(0xFF5BA3E8),
    'chart3': Color(0xFFC8B8EF),
    'chart4': Color(0xFFF5C84A),
    'chart5': Color(0xFFF58C7A),
  };

  // Violet Palette
  static const Map<String, Color> violetLight = {
    'primary': Color(0xFF6D4FE0),
    'primaryVariant': Color(0xFF12A0A0),
    'secondary': Color(0xFFE0617F),
    'surface': Color(0xFFFFFFFF),
    'surfaceVariant': Color(0xFFF5F0FA),
    'background': Color(0xFFEDE8F5),
    'error': Color(0xFFE03E3E),
    'onPrimary': Color(0xFFFFFFFF),
    'onSecondary': Color(0xFFFFFFFF),
    'onSurface': Color(0xFF1A0F2A),
    'onBackground': Color(0xFF1A0F2A),
    'onError': Color(0xFFFFFFFF),
    'outline': Color(0xFFD8C8E8),
    'outlineVariant': Color(0xFFEDE4F5),
    'shadow': Color(0x1A1A0F2A),
    'success': Color(0xFF12A0A0),
    'warning': Color(0xFFF5A623),
    'info': Color(0xFF6D4FE0),
    'chart1': Color(0xFF6D4FE0),
    'chart2': Color(0xFF12A0A0),
    'chart3': Color(0xFFE0617F),
    'chart4': Color(0xFFF5A623),
    'chart5': Color(0xFFE03E3E),
  };

  static const Map<String, Color> violetDark = {
    'primary': Color(0xFFB8A8E8),
    'primaryVariant': Color(0xFF4FD1D1),
    'secondary': Color(0xFFF5A8C8),
    'surface': Color(0xFF1A0F2A),
    'surfaceVariant': Color(0xFF2A1A3A),
    'background': Color(0xFF140A20),
    'error': Color(0xFFF58C7A),
    'onPrimary': Color(0xFF1A0F2A),
    'onSecondary': Color(0xFF1A0F2A),
    'onSurface': Color(0xFFF8F0F8),
    'onBackground': Color(0xFFF8F0F8),
    'onError': Color(0xFF1A0F2A),
    'outline': Color(0xFF503A66),
    'outlineVariant': Color(0xFF3A2A4A),
    'shadow': Color(0x33000000),
    'success': Color(0xFF4FD1D1),
    'warning': Color(0xFFF5C84A),
    'info': Color(0xFFB8A8E8),
    'chart1': Color(0xFFB8A8E8),
    'chart2': Color(0xFF4FD1D1),
    'chart3': Color(0xFFF5A8C8),
    'chart4': Color(0xFFF5C84A),
    'chart5': Color(0xFFF58C7A),
  };

  // Graphite Palette
  static const Map<String, Color> graphiteLight = {
    'primary': Color(0xFF2F3A4D),
    'primaryVariant': Color(0xFF0F8F8A),
    'secondary': Color(0xFF8A7BE8),
    'surface': Color(0xFFFFFFFF),
    'surfaceVariant': Color(0xFFF5F5F8),
    'background': Color(0xFFF0F0F5),
    'error': Color(0xFFE03E3E),
    'onPrimary': Color(0xFFFFFFFF),
    'onSecondary': Color(0xFFFFFFFF),
    'onSurface': Color(0xFF1A1A24),
    'onBackground': Color(0xFF1A1A24),
    'onError': Color(0xFFFFFFFF),
    'outline': Color(0xFFD0D0D8),
    'outlineVariant': Color(0xFFE4E4ED),
    'shadow': Color(0x1A1A1A24),
    'success': Color(0xFF0F8F8A),
    'warning': Color(0xFFF5A623),
    'info': Color(0xFF2F3A4D),
    'chart1': Color(0xFF2F3A4D),
    'chart2': Color(0xFF0F8F8A),
    'chart3': Color(0xFF8A7BE8),
    'chart4': Color(0xFFF5A623),
    'chart5': Color(0xFFE03E3E),
  };

  static const Map<String, Color> graphiteDark = {
    'primary': Color(0xFF8A9BB8),
    'primaryVariant': Color(0xFF4FD1D1),
    'secondary': Color(0xFFB8A8E8),
    'surface': Color(0xFF1A1A24),
    'surfaceVariant': Color(0xFF242430),
    'background': Color(0xFF14141C),
    'error': Color(0xFFF58C7A),
    'onPrimary': Color(0xFF1A1A24),
    'onSecondary': Color(0xFF1A1A24),
    'onSurface': Color(0xFFF0F0F5),
    'onBackground': Color(0xFFF0F0F5),
    'onError': Color(0xFF1A1A24),
    'outline': Color(0xFF4A4A5A),
    'outlineVariant': Color(0xFF3A3A46),
    'shadow': Color(0x33000000),
    'success': Color(0xFF4FD1D1),
    'warning': Color(0xFFF5C84A),
    'info': Color(0xFF8A9BB8),
    'chart1': Color(0xFF8A9BB8),
    'chart2': Color(0xFF4FD1D1),
    'chart3': Color(0xFFB8A8E8),
    'chart4': Color(0xFFF5C84A),
    'chart5': Color(0xFFF58C7A),
  };

  static const Map<String, Map<String, Color>> palettesLight = {
    'ember': emberLight,
    'ocean': oceanLight,
    'forest': forestLight,
    'violet': violetLight,
    'graphite': graphiteLight,
  };

  static const Map<String, Map<String, Color>> palettesDark = {
    'ember': emberDark,
    'ocean': oceanDark,
    'forest': forestDark,
    'violet': violetDark,
    'graphite': graphiteDark,
  };

  // Status colors (never change with palette)
  static const Color statusNormal = Color(0xFF1F8A5B);
  static const Color statusLow = Color(0xFF2E7FB8);
  static const Color statusHigh = Color(0xFFF5A623);
  static const Color statusCritical = Color(0xFFC1263A);

  // Semantic colors
  static const Color onlineIndicator = Color(0xFF1F8A5B);
  static const Color offlineIndicator = Color(0xFF9AA3AD);
  static const Color busyIndicator = Color(0xFFF5A623);
  static const Color awayIndicator = Color(0xFF8A7BE8);
}