import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

const _ink = Color(0xFF1B1B3A);
final _softInk = _ink.withValues(alpha: 0.7);

const skyGradient = LinearGradient(
  begin: Alignment.topCenter,
  end: Alignment.bottomCenter,
  colors: [Color(0xFFC3CAD6), Color(0xFFD8DDE4)],
);

final skyTheme = ThemeData(
  colorScheme: ColorScheme.fromSeed(
    seedColor: _ink,
    primary: _ink,
    onPrimary: Colors.white,
    onSurface: _ink,
    onSurfaceVariant: _softInk,
    outlineVariant: Colors.white.withValues(alpha: 0.6),
    surfaceContainer: Colors.white.withValues(alpha: 0.35),
  ),
  fontFamily: 'Archivo',
  iconTheme: const IconThemeData(color: _ink),
  scaffoldBackgroundColor: Colors.transparent,
  appBarTheme: const AppBarThemeData(
    backgroundColor: Colors.transparent,
    systemOverlayStyle: SystemUiOverlayStyle.dark,
  ),
  tabBarTheme: TabBarThemeData(
    dividerHeight: 0,
    labelPadding: EdgeInsets.zero,
    labelColor: _ink,
    unselectedLabelColor: _softInk,
    splashFactory: NoSplash.splashFactory,
    overlayColor: const WidgetStatePropertyAll(Colors.transparent),
  ),
  bottomAppBarTheme: const BottomAppBarThemeData(color: Colors.transparent),
);
