import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../gestion/gestion_utilisateurs.dart';
import '../theme/couleurs.dart';
import 'page_connexion.dart';

class PageProfil extends StatefulWidget {
  const PageProfil({super.key});

  @override
  State<PageProfil> createState() => _PageProfilState();
}

class _PageProfilState extends State<PageProfil> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nomController;
  late TextEditingController _emailController;
  late TextEditingController _telController;

  @override
  void initState() {
    super.initState();
    final user = context.read<GestionUtilisateurs>().utilisateurConnecte;
    _nomController = TextEditingController(text: user?.nomComplet ?? '');
    _emailController = TextEditingController(text: user?.email ?? '');
    _telController = TextEditingController(text: user?.telephone ?? '');
  }

  @override
  void dispose() {
    _nomController.dispose();
    _emailController.dispose();
    _telController.dispose();
    super.dispose();
  }

  void _enregistrer() {
    if (!_formKey.currentState!.validate()) return;
    context.read<GestionUtilisateurs>().mettreAJourProfil(
          nomComplet: _nomController.text,
          email: _emailController.text,
          telephone: _telController.text,
        );
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil mis à jour.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final gestionUsers = context.watch<GestionUtilisateurs>();
    final user = gestionUsers.utilisateurConnecte;

    return Scaffold(
      appBar: AppBar(title: const Text('Mon Profil')),
      body: user == null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('Vous êtes déconnecté.'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => const PageConnexion()),
                        );
                      },
                      child: const Text('Se connecter'),
                    ),
                  ],
                ),
              ),
            )
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  const CircleAvatar(
                    radius: 38,
                    backgroundColor: CouleursApp.carteSurface,
                    child: Icon(Icons.person, size: 38, color: CouleursApp.orFonce),
                  ),
                  const SizedBox(height: 16),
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
                    validator: (v) => (v == null || !v.contains('@'))
                        ? 'Courriel invalide.'
                        : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _telController,
                    decoration: const InputDecoration(labelText: 'Téléphone'),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _enregistrer,
                    child: const Text('Enregistrer le profil'),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton(
                    onPressed: () {
                      gestionUsers.deconnecter();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const PageConnexion()),
                      );
                    },
                    child: const Text('Se déconnecter'),
                  ),
                ],
              ),
            ),
    );
  }
}