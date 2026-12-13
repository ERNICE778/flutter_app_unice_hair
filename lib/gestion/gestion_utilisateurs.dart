import 'package:flutter/foundation.dart';
import '../modeles/utilisateur.dart';

class GestionUtilisateurs extends ChangeNotifier {
  Utilisateur? _utilisateurConnecte = const Utilisateur(
    id: 'u1',
    nomComplet: 'Cliente Unice',
    email: 'cliente@unicehair.ca',
    telephone: '514-555-0192',
  );

  Utilisateur? get utilisateurConnecte => _utilisateurConnecte;
  bool get estConnecte => _utilisateurConnecte != null;

  bool connecter(String email, String motDePasse) {
    if (email.trim().isEmpty || motDePasse.trim().isEmpty) return false;
    final nomPart = email.split('@').first;
    _utilisateurConnecte = Utilisateur(
      id: 'u1',
      nomComplet: nomPart.isNotEmpty ? nomPart : 'Cliente Unice',
      email: email.trim(),
      telephone: _utilisateurConnecte?.telephone ?? '514-555-0192',
    );
    notifyListeners();
    return true;
  }

  bool inscrire(String nomComplet, String email, String telephone) {
    if (nomComplet.trim().isEmpty || email.trim().isEmpty) return false;
    _utilisateurConnecte = Utilisateur(
      id: 'u_${DateTime.now().millisecondsSinceEpoch}',
      nomComplet: nomComplet.trim(),
      email: email.trim(),
      telephone: telephone.trim(),
    );
    notifyListeners();
    return true;
  }

  void mettreAJourProfil({
    required String nomComplet,
    required String email,
    required String telephone,
  }) {
    if (_utilisateurConnecte == null) return;
    _utilisateurConnecte = _utilisateurConnecte!.copyWith(
      nomComplet: nomComplet.trim(),
      email: email.trim(),
      telephone: telephone.trim(),
    );
    notifyListeners();
  }

  void deconnecter() {
    _utilisateurConnecte = null;
    notifyListeners();
  }
}