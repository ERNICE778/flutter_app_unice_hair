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
  );
}  