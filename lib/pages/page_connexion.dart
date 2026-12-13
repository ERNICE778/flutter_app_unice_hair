import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../gestion/gestion_utilisateurs.dart';
//import 'page_inscription.dart';
import 'page_principale.dart';

class PageConnexion extends StatefulWidget {
  const PageConnexion({super.key});

  @override
  State<PageConnexion> createState() => _PageConnexionState();
}

class _PageConnexionState extends State<PageConnexion> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _mdpController = TextEditingController();
  String? _messageErreur;

  @override
  void dispose() {
    _emailController.dispose();
    _mdpController.dispose();
    super.dispose();
  }

  void _soumettre() {
    if (!_formKey.currentState!.validate()) return;
    final ok = context.read<GestionUtilisateurs>().connecter(
          _emailController.text,
          _mdpController.text,
        );
    if (!ok) {
      setState(() => _messageErreur = 'Identifiants invalides.');
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const PagePrincipale()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Connexion — UNICE HAIR')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Image.asset('assets/images/logo.png', height: 80),
            const SizedBox(height: 20),
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Courriel'),
              validator: (v) =>
                  (v == null || !v.contains('@')) ? 'Entrez un courriel valide.' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _mdpController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'Mot de passe'),
              validator: (v) =>
                  (v == null || v.length < 4) ? 'Minimum 4 caractères.' : null,
            ),
            if (_messageErreur != null) ...[
              const SizedBox(height: 10),
              Text(_messageErreur!, style: const TextStyle(color: Colors.red)),
            ],
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _soumettre,
              child: const Text('Se connecter'),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const PageInscription()),
                );
              },
              child: const Text('Créer un compte'),
            ),
          ],
        ),
      ),
    );
  }
}