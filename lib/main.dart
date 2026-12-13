import 'package:flutter/material.dart';
import 'theme/theme_app.dart';

void main() {
  runApp(const UniceHairApp());
}

class UniceHairApp extends StatelessWidget {
  const UniceHairApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UNICE HAIR',
      debugShowCheckedModeBanner: false,
      theme: construireThemeApp(),
      home: const Scaffold(
        body: Center(child: Text('UNICE HAIR')),
      ),
    );
  }
}
