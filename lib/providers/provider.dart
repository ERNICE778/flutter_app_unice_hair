import 'package:flutter/material.dart';

class Utilisateur {
  String nom;
  String adresse;
  String telephone;
  String email;

  Utilisateur({
    required this.nom,
    required this.adresse,
    required this.telephone,
    required this.email,
  });
}

class RendezVous {
  final String id;
  final String prestation;
  final String duree;
  final double prix;
  final String date;
  final String heure;
  final String coiffeuse;
  final String image;
  bool estPasse;

  RendezVous({
    required this.id,
    required this.prestation,
    required this.duree,
    required this.prix,
    required this.date,
    required this.heure,
    required this.coiffeuse,
    required this.image,
    this.estPasse = false,
  });
}

class AppProvider extends ChangeNotifier {
  Utilisateur? _utilisateur;
  Utilisateur? get utilisateur => _utilisateur;

  int _indexNavigation = 0;
  int get indexNavigation => _indexNavigation;

  final List<RendezVous> _rendezVous = [
    RendezVous(
      id: '1',
      prestation: 'Braids /Long',
      duree: '3h',
      prix: 120,
      date: '22 Octobre 2026',
      heure: '14h:00',
      coiffeuse: 'Amelia',
      image: 'assets/images/braids_long.png',
    ),
  ];

  List<RendezVous> get rendezVous => _rendezVous;

  void changerOnglet(int index) {
    _indexNavigation = index;
    notifyListeners();
  }

  void inscrire({
    required String nom,
    required String adresse,
    required String telephone,
    required String email,
  }) {
    _utilisateur = Utilisateur(
      nom: nom,
      adresse: adresse,
      telephone: telephone,
      email: email,
    );
    notifyListeners();
  }

  void connecter(String email) {
    _utilisateur ??= Utilisateur(
      nom: 'Miss Ernice Kenna',
      adresse: 'Warden Avenue Scarborough',
      telephone: '+1(742)237-1555',
      email: email,
    );
    notifyListeners();
  }

  void modifierTelephone(String nouveauTel) {
    if (_utilisateur != null) {
      _utilisateur!.telephone = nouveauTel;
      notifyListeners();
    }
  }

  void ajouterRendezVous(RendezVous rdv) {
    _rendezVous.add(rdv);
    notifyListeners();
  }

  void annulerRendezVous(String id) {
    _rendezVous.removeWhere((rdv) => rdv.id == id);
    notifyListeners();
  }
}