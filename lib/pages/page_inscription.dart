import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../gestion/gestion_utilisateurs.dart';
import 'page_principale.dart';

class PageInscription extends StatefulWidget {
  const PageInscription({super.key});

  @override
  State<PageInscription> createState() => _PageInscriptionState();
}

class _PageInscriptionState extends State<PageInscription> {
  final _formKey = GlobalKey<FormState>();
  final _nomController = TextEditingController();
  final _emailController = TextEditingController();
  final _telController = TextEditingController();

  @override
  void dispose() {
    _nomController.dispose();
    _emailController.dispose();
    _telController.dispose();
    super.dispose();
  }

  void _inscrire() {
    if (!_formKey.currentState!.validate()) return;
    context.read<GestionUtilisateurs>().inscrire(
          _nomController.text,
          _emailController.text,
          _telController.text,
        );
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const PagePrincipale()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Inscription')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _nomController,
              decoration: const InputDecoration(labelText: 'Nom complet'),
              validator: (v) =>
                  (v == null || v.trim().isEmpty) ? 'Nom requis.' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailController,
              decoration: const InputDecoration(labelText: 'Courriel'),
              validator: (v) =>
                  (v == null || !v.contains('@')) ? 'Courriel invalide.' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _telController,
              decoration: const InputDecoration(labelText: 'Téléphone'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _inscrire,
              child: const Text('S’inscrire'),
            ),
          ],
        ),
      ),
    );
  }
}