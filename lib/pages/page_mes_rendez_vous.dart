import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../gestion/gestion_rendez_vous.dart';
import '../theme/couleurs.dart';
import '../utilitaires/formats.dart';

class PageMesRendezVous extends StatelessWidget {
  const PageMesRendezVous({super.key});

  @override
  Widget build(BuildContext context) {
    final gestionRdv = context.watch<GestionRendezVous>();
    final liste = gestionRdv.rendezVous;

    return Scaffold(
      appBar: AppBar(title: const Text('Mes Rendez-vous')),
      body: liste.isEmpty
          ? const Center(
              child: Text(
                'Aucun rendez-vous enregistré pour le moment.',
                style: TextStyle(color: CouleursApp.grisTexte),
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: liste.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) {
                final rdv = liste[i];
                final heure =
                    '${rdv.dateHeure.hour.toString().padLeft(2, '0')}:${rdv.dateHeure.minute.toString().padLeft(2, '0')}';

                return Card(
                  child: ListTile(
                    title: Text(
                      rdv.serviceNom,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      '${rdv.coiffeuseNom} • ${FormatsUtil.formaterDate(rdv.dateHeure)} à $heure\nStatut : ${rdv.statut} • ${FormatsUtil.formaterPrix(rdv.prixTotal)}',
                    ),
                    isThreeLine: true,
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline, color: CouleursApp.erreur),
                      onPressed: () => gestionRdv.supprimerRendezVous(rdv.id),
                    ),
                  ),
                );
              },
            ),
    );
  }
}