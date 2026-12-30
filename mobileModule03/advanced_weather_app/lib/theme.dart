import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// secondary is the color of the max temperature, tertiary of the min one
ThemeData skyTheme(Brightness brightness) {
  const navy = Color(0xFF1B1B3A);
  final isDark = brightness == Brightness.dark;
  final ink = isDark ? Colors.white : navy;
  final softInk = ink.withValues(alpha: 0.7);
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: navy,
      brightness: brightness,
      primary: ink,
      onPrimary: isDark ? navy : Colors.white,
      secondary: isDark ? const Color(0xFFE6EAFF) : const Color(0xFF2B2F7A),
      tertiary: isDark ? const Color(0xFFA9B2EE) : const Color(0xFF4A50AC),
      onSurface: ink,
      onSurfaceVariant: softInk,
      outlineVariant: Colors.white.withValues(alpha: isDark ? 0.2 : 0.6),
      surfaceContainer: isDark
          ? Colors.black.withValues(alpha: 0.12)
          : Colors.white.withValues(alpha: 0.35),
    ),
    fontFamily: 'Archivo',
    iconTheme: IconThemeData(color: ink),
    dividerTheme: DividerThemeData(color: ink.withValues(alpha: 0.2)),
    scaffoldBackgroundColor: Colors.transparent,
    appBarTheme: AppBarThemeData(
      backgroundColor: Colors.transparent,
      systemOverlayStyle: isDark
          ? SystemUiOverlayStyle.light
          : SystemUiOverlayStyle.dark,
    ),
    tabBarTheme: TabBarThemeData(
      dividerHeight: 0,
      labelPadding: EdgeInsets.zero,
      labelColor: ink,
      unselectedLabelColor: softInk,
      splashFactory: NoSplash.splashFactory,
      overlayColor: const WidgetStatePropertyAll(Colors.transparent),
    ),
    bottomAppBarTheme: const BottomAppBarThemeData(color: Colors.transparent),
  );
}
