import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme({String palette = 'ember'}) {
    final colors = AppColors.palettesLight[palette] ?? AppColors.emberLight;
    final colorScheme = ColorScheme.light(
      primary: colors['primary']!,
      primaryContainer: colors['primaryVariant']!,
      secondary: colors['secondary']!,
      secondaryContainer: colors['primaryVariant']!.withOpacity(0.1),
      surface: colors['surface']!,
      surfaceVariant: colors['surfaceVariant']!,
      background: colors['background']!,
      error: colors['error']!,
      onPrimary: colors['onPrimary']!,
      onSecondary: colors['onSecondary']!,
      onSurface: colors['onSurface']!,
      onBackground: colors['onBackground']!,
      onError: colors['onError']!,
      outline: colors['outline']!,
      outlineVariant: colors['outlineVariant']!,
      shadow: colors['shadow']!,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: Brightness.light,
      scaffoldBackgroundColor: colors['background'],
      fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
      textTheme: _textTheme(colors['onBackground']!),
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: colors['surface'],
        foregroundColor: colors['onSurface'],
        surfaceTintColor: colors['surface'],
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: colors['onSurface'],
        ),
        iconTheme: IconThemeData(color: colors['onSurface']),
        actionsIconTheme: IconThemeData(color: colors['onSurface']),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colors['outlineVariant']!, width: 1),
        ),
        color: colors['surface'],
        shadowColor: colors['shadow'],
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: colors['primary'],
          foregroundColor: colors['onPrimary'],
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: colors['primary'],
          foregroundColor: colors['onPrimary'],
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          side: BorderSide(color: colors['primary']!, width: 2),
          foregroundColor: colors['primary'],
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          foregroundColor: colors['primary'],
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors['surfaceVariant'],
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['outlineVariant']!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['outlineVariant']!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['primary']!, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['error']!),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['error']!, width: 2),
        ),
        labelStyle: GoogleFonts.plusJakartaSans(
          color: colors['onSurface']!.withOpacity(0.6),
          fontSize: 16,
        ),
        hintStyle: GoogleFonts.plusJakartaSans(
          color: colors['onSurface']!.withOpacity(0.4),
          fontSize: 16,
        ),
        floatingLabelStyle: GoogleFonts.plusJakartaSans(
          color: colors['primary'],
          fontSize: 14,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        backgroundColor: colors['surfaceVariant'],
        selectedColor: colors['primary']!.withOpacity(0.1),
        labelStyle: GoogleFonts.plusJakartaSans(fontSize: 13),
        side: BorderSide(color: colors['outlineVariant']!),
      ),
      dividerTheme: DividerThemeData(
        color: colors['outlineVariant'],
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: colors['surface'],
        iconColor: colors['onSurface']!.withOpacity(0.7),
        textColor: colors['onSurface'],
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: colors['surface'],
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: colors['onSurface'],
        ),
        contentTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          color: colors['onSurface']!.withOpacity(0.8),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        backgroundColor: colors['surface'],
        modalBackgroundColor: colors['surface'],
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: colors['surface'],
        indicatorColor: colors['primary']!.withOpacity(0.1),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors['primary'],
            );
          }
          return GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: colors['onSurface']!.withOpacity(0.6),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: colors['primary'], size: 24);
          }
          return IconThemeData(color: colors['onSurface']!.withOpacity(0.6), size: 24);
        }),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: colors['primary'],
        unselectedLabelColor: colors['onSurface']!.withOpacity(0.6),
        indicatorColor: colors['primary'],
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: colors['onSurface'],
        contentTextStyle: GoogleFonts.plusJakartaSans(color: colors['surface'], fontSize: 14),
        actionTextColor: colors['primary'],
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colors['primary'],
        linearTrackColor: colors['outlineVariant'],
        circularTrackColor: colors['outlineVariant'],
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: colors['primary'],
        inactiveTrackColor: colors['outlineVariant'],
        thumbColor: colors['primary'],
        overlayColor: colors['primary']!.withOpacity(0.1),
        valueIndicatorColor: colors['primary'],
        valueIndicatorTextStyle: GoogleFonts.plusJakartaSans(color: colors['onPrimary']),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors['primary'];
          }
          return colors['surface'];
        }),
        checkColor: WidgetStateProperty.all(colors['onPrimary']),
        side: BorderSide(color: colors['outline']!),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors['primary'];
          }
          return colors['onSurface']!.withOpacity(0.4);
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors['primary'];
          }
          return colors['onSurface']!.withOpacity(0.4);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors['primary']!.withOpacity(0.3);
          }
          return colors['outlineVariant'];
        }),
      ),
    );
  }

  static ThemeData darkTheme({String palette = 'ember'}) {
    final colors = AppColors.palettesDark[palette] ?? AppColors.emberDark;
    final colorScheme = ColorScheme.dark(
      primary: colors['primary']!,
      primaryContainer: colors['primaryVariant']!,
      secondary: colors['secondary']!,
      secondaryContainer: colors['primaryVariant']!.withOpacity(0.15),
      surface: colors['surface']!,
      surfaceVariant: colors['surfaceVariant']!,
      background: colors['background']!,
      error: colors['error']!,
      onPrimary: colors['onPrimary']!,
      onSecondary: colors['onSecondary']!,
      onSurface: colors['onSurface']!,
      onBackground: colors['onBackground']!,
      onError: colors['onError']!,
      outline: colors['outline']!,
      outlineVariant: colors['outlineVariant']!,
      shadow: colors['shadow']!,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: colors['background'],
      fontFamily: GoogleFonts.plusJakartaSans().fontFamily,
      textTheme: _textTheme(colors['onBackground']!),
      appBarTheme: AppBarTheme(
        elevation: 0,
        scrolledUnderElevation: 1,
        backgroundColor: colors['surface'],
        foregroundColor: colors['onSurface'],
        surfaceTintColor: colors['surface'],
        centerTitle: false,
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: colors['onSurface'],
        ),
        iconTheme: IconThemeData(color: colors['onSurface']),
        actionsIconTheme: IconThemeData(color: colors['onSurface']),
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: colors['outlineVariant']!, width: 1),
        ),
        color: colors['surface'],
        shadowColor: colors['shadow'],
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: colors['primary'],
          foregroundColor: colors['onPrimary'],
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          backgroundColor: colors['primary'],
          foregroundColor: colors['onPrimary'],
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          side: BorderSide(color: colors['primary']!, width: 2),
          foregroundColor: colors['primary'],
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          foregroundColor: colors['primary'],
          textStyle: GoogleFonts.plusJakartaSans(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: colors['surfaceVariant'],
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['outlineVariant']!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['outlineVariant']!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['primary']!, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['error']!),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: colors['error']!, width: 2),
        ),
        labelStyle: GoogleFonts.plusJakartaSans(
          color: colors['onSurface']!.withOpacity(0.6),
          fontSize: 16,
        ),
        hintStyle: GoogleFonts.plusJakartaSans(
          color: colors['onSurface']!.withOpacity(0.4),
          fontSize: 16,
        ),
        floatingLabelStyle: GoogleFonts.plusJakartaSans(
          color: colors['primary'],
          fontSize: 14,
        ),
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        backgroundColor: colors['surfaceVariant'],
        selectedColor: colors['primary']!.withOpacity(0.15),
        labelStyle: GoogleFonts.plusJakartaSans(fontSize: 13),
        side: BorderSide(color: colors['outlineVariant']!),
      ),
      dividerTheme: DividerThemeData(
        color: colors['outlineVariant'],
        thickness: 1,
        space: 1,
      ),
      listTileTheme: ListTileThemeData(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        tileColor: colors['surface'],
        iconColor: colors['onSurface']!.withOpacity(0.7),
        textColor: colors['onSurface'],
      ),
      dialogTheme: DialogThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        backgroundColor: colors['surface'],
        titleTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: colors['onSurface'],
        ),
        contentTextStyle: GoogleFonts.plusJakartaSans(
          fontSize: 16,
          color: colors['onSurface']!.withOpacity(0.8),
        ),
      ),
      bottomSheetTheme: BottomSheetThemeData(
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
        ),
        backgroundColor: colors['surface'],
        modalBackgroundColor: colors['surface'],
      ),
      navigationBarTheme: NavigationBarThemeData(
        height: 72,
        backgroundColor: colors['surface'],
        indicatorColor: colors['primary']!.withOpacity(0.15),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return GoogleFonts.plusJakartaSans(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: colors['primary'],
            );
          }
          return GoogleFonts.plusJakartaSans(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: colors['onSurface']!.withOpacity(0.6),
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(color: colors['primary'], size: 24);
          }
          return IconThemeData(color: colors['onSurface']!.withOpacity(0.6), size: 24);
        }),
      ),
      tabBarTheme: TabBarThemeData(
        labelColor: colors['primary'],
        unselectedLabelColor: colors['onSurface']!.withOpacity(0.6),
        indicatorColor: colors['primary'],
        indicatorSize: TabBarIndicatorSize.label,
        labelStyle: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w500),
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        backgroundColor: colors['onSurface'],
        contentTextStyle: GoogleFonts.plusJakartaSans(color: colors['surface'], fontSize: 14),
        actionTextColor: colors['primary'],
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: colors['primary'],
        linearTrackColor: colors['outlineVariant'],
        circularTrackColor: colors['outlineVariant'],
      ),
      sliderTheme: SliderThemeData(
        activeTrackColor: colors['primary'],
        inactiveTrackColor: colors['outlineVariant'],
        thumbColor: colors['primary'],
        overlayColor: colors['primary']!.withOpacity(0.1),
        valueIndicatorColor: colors['primary'],
        valueIndicatorTextStyle: GoogleFonts.plusJakartaSans(color: colors['onPrimary']),
      ),
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors['primary'];
          }
          return colors['surface'];
        }),
        checkColor: WidgetStateProperty.all(colors['onPrimary']),
        side: BorderSide(color: colors['outline']!),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
      ),
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors['primary'];
          }
          return colors['onSurface']!.withOpacity(0.4);
        }),
      ),
      switchTheme: SwitchThemeData(
        thumbColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors['primary'];
          }
          return colors['onSurface']!.withOpacity(0.4);
        }),
        trackColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return colors['primary']!.withOpacity(0.3);
          }
          return colors['outlineVariant'];
        }),
      ),
    );
  }

  static TextTheme _textTheme(Color onBackground) {
    return GoogleFonts.plusJakartaSansTextTheme().copyWith(
      displayLarge: GoogleFonts.fraunces(
        fontSize: 57,
        fontWeight: FontWeight.w400,
        color: onBackground,
        letterSpacing: -0.25,
      ),
      displayMedium: GoogleFonts.fraunces(
        fontSize: 45,
        fontWeight: FontWeight.w400,
        color: onBackground,
      ),
      displaySmall: GoogleFonts.fraunces(
        fontSize: 36,
        fontWeight: FontWeight.w400,
        color: onBackground,
      ),
      headlineLarge: GoogleFonts.fraunces(
        fontSize: 32,
        fontWeight: FontWeight.w500,
        color: onBackground,
      ),
      headlineMedium: GoogleFonts.fraunces(
        fontSize: 28,
        fontWeight: FontWeight.w500,
        color: onBackground,
      ),
      headlineSmall: GoogleFonts.plusJakartaSans(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: onBackground,
      ),
      titleLarge: GoogleFonts.plusJakartaSans(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: onBackground,
      ),
      titleMedium: GoogleFonts.plusJakartaSans(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: onBackground,
      ),
      titleSmall: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: onBackground,
      ),
      bodyLarge: GoogleFonts.plusJakartaSans(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: onBackground,
        height: 1.5,
      ),
      bodyMedium: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: onBackground,
        height: 1.5,
      ),
      bodySmall: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: onBackground.withOpacity(0.7),
        height: 1.5,
      ),
      labelLarge: GoogleFonts.plusJakartaSans(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: onBackground,
      ),
      labelMedium: GoogleFonts.plusJakartaSans(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: onBackground,
      ),
      labelSmall: GoogleFonts.plusJakartaSans(
        fontSize: 11,
        fontWeight: FontWeight.w500,
        color: onBackground.withOpacity(0.7),
      ),
    );
  }
}