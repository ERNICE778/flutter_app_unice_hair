import 'package:flutter/material.dart';
import 'couleurs.dart';


ThemeData construireThemeApp() {
  final scheme = ColorScheme.fromSeed(
    seedColor: CouleursApp.orChaud,
    brightness: Brightness.light,
  ).copyWith(
    primary: CouleursApp.orChaud,
    onPrimary: CouleursApp.blanc,
    surface: CouleursApp.blanc,
    onSurface: CouleursApp.noirDoux,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: CouleursApp.fondCreme,
    appBarTheme: const AppBarTheme(
      backgroundColor: CouleursApp.blanc,
      foregroundColor: CouleursApp.noirDoux,
      elevation: 0,
      centerTitle: true,
    ),
  cardTheme: CardThemeData(
      color: CouleursApp.blanc,
      elevation: 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: const BorderSide(color: CouleursApp.bordureLegere),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: CouleursApp.orChaud,
        foregroundColor: CouleursApp.blanc,
        minimumSize: const Size.fromHeight(48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        textStyle: const TextStyle(fontWeight: FontWeight.w600),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: CouleursApp.blanc,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: CouleursApp.bordureLegere),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: CouleursApp.orChaud, width: 2),
      ),
    ),
  );
}  