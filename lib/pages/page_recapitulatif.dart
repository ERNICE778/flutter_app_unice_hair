import 'package:flutter/material.dart';
import '../modeles/rendez_vous.dart';
import '../theme/couleurs.dart';
import '../utilitaires/formats.dart';
import 'page_principale.dart';

class PageRecapitulatif extends StatelessWidget {
  final RendezVous rendezVous;

  const PageRecapitulatif({super.key, required this.rendezVous});

  @override
  Widget build(BuildContext context) {
    final heure =
        '${rendezVous.dateHeure.hour.toString().padLeft(2, '0')}:${rendezVous.dateHeure.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Récapitulatif'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Icon(Icons.check_circle, color: CouleursApp.succes, size: 64),
            const SizedBox(height: 12),
            const Text(
              'Rendez-vous enregistré !',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _ligne('Prestation', rendezVous.serviceNom),
                    const Divider(),
                    _ligne('Coiffeuse', rendezVous.coiffeuseNom),
                    const Divider(),
                    _ligne('Date', FormatsUtil.formaterDate(rendezVous.dateHeure)),
                    const Divider(),
                    _ligne('Heure', heure),
                    const Divider(),
                    _ligne('Total', FormatsUtil.formaterPrix(rendezVous.prixTotal)),
                  ],
                ),
              ),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PagePrincipale(indexInitial: 2),
                  ),
                  (_) => false,
                );
              },
              child: const Text('Voir mes rendez-vous'),
            ),
            const SizedBox(height: 10),
            OutlinedButton(
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const PagePrincipale(indexInitial: 0),
                  ),
                  (_) => false,
                );
              },
              child: const Text('Retour à l’accueil'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _ligne(String label, String valeur) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: CouleursApp.grisTexte)),
          Text(valeur, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}