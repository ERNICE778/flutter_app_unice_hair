import 'package:flutter/foundation.dart';
import '../modeles/rendez_vous.dart';
import '../modeles/service.dart';
import '../donnees/donnees_salon.dart';

class GestionRendezVous extends ChangeNotifier {
  final List<RendezVous> _rendezVous = [RendezVous(
      id: 'rdv_init_1',
      serviceId: servicesInitiaux.first.id,
      serviceNom: servicesInitiaux.first.nom,
      coiffeuseNom: coiffeusesInitiales.first.nom,
      dateHeure: DateTime.now().add(const Duration(days: 2, hours: 2)),
      prixTotal: servicesInitiaux.first.prix,
      statut: 'Confirmé',
    ),];

  List<RendezVous> get rendezVous => List.unmodifiable(_rendezVous);

  RendezVous ajouterRendezVous({
    required Service service,
    required String coiffeuseNom,
    required DateTime dateHeure,
  }) {
    final nouveau = RendezVous(
      id: 'rdv_${DateTime.now().millisecondsSinceEpoch}',
      serviceId: service.id,
      serviceNom: service.nom,
      coiffeuseNom: coiffeuseNom,
      dateHeure: dateHeure,
      prixTotal: service.prix,
      statut: 'Confirmé',
    );
    _rendezVous.insert(0, nouveau);
    notifyListeners();
    return nouveau;
  }

void modifierRendezVous({
    required String id,
    required String coiffeuseNom,
    required DateTime nouvelleDateHeure,
  }) {
    final index = _rendezVous.indexWhere((r) => r.id == id);
    if (index == -1) return;
    _rendezVous[index] = _rendezVous[index].copyWith(
      coiffeuseNom: coiffeuseNom,
      dateHeure: nouvelleDateHeure,
      statut: 'Modifié',
    );
    notifyListeners();
  }

  void annulerRendezVous(String id) {
    final index = _rendezVous.indexWhere((r) => r.id == id);
    if (index == -1) return;
    _rendezVous[index] = _rendezVous[index].copyWith(statut: 'Annulé');
    notifyListeners();
  }

  void supprimerRendezVous(String id) {
    _rendezVous.removeWhere((r) => r.id == id);
    notifyListeners();
  }
}