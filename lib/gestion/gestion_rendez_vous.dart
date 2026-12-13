import 'package:flutter/foundation.dart';
import '../modeles/rendez_vous.dart';
import '../modeles/service.dart';

class GestionRendezVous extends ChangeNotifier {
  final List<RendezVous> _rendezVous = [];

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
}