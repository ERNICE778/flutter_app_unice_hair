/*import 'package:flutter/material.dart';
import 'theme/theme_app.dart';
import 'package:provider/provider.dart';
import 'gestion/gestion_rendez_vous.dart';
import 'gestion/gestion_utilisateurs.dart';

void main() {
  runApp(const UniceHairApp());
}

class UniceHairApp extends StatelessWidget {
  const UniceHairApp({super.key});

 @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GestionRendezVous()),
        ChangeNotifierProvider(create: (_) => GestionUtilisateurs()),
      ],
      child: MaterialApp(
        title: 'UNICE HAIR',
        debugShowCheckedModeBanner: false,
        theme: construireThemeApp(),
        home: const Scaffold(
          body: Center(child: Text('UNICE HAIR')),
        ),
      ),
    );
  }
}
*/

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'gestion/gestion_rendez_vous.dart';
import 'gestion/gestion_utilisateurs.dart';
import 'pages/page_principale.dart';
import 'theme/theme_app.dart';

void main() {
  runApp(const UniceHairApp());
}

class UniceHairApp extends StatelessWidget {
  const UniceHairApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => GestionRendezVous()),
        ChangeNotifierProvider(create: (_) => GestionUtilisateurs()),
      ],
      child: MaterialApp(
        title: 'UNICE HAIR',
        debugShowCheckedModeBanner: false,
        theme: construireThemeApp(),
        home: const PagePrincipale(),
      ),
    );
  }
}