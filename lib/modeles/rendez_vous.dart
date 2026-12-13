class RendezVous {
  final String id;
  final String serviceId;
  final String serviceNom;
  final String coiffeuseNom;
  final DateTime dateHeure;
  final double prixTotal;
  final String statut; // Confirmé, Modifié, Annulé

  const RendezVous({
    required this.id,
    required this.serviceId,
    required this.serviceNom,
    required this.coiffeuseNom,
    required this.dateHeure,
    required this.prixTotal,
    this.statut = 'Confirmé',
  });

  RendezVous copyWith({
    String? coiffeuseNom,
    DateTime? dateHeure,
    double? prixTotal,
    String? statut,
  }) {
    return RendezVous(
      id: id,
      serviceId: serviceId,
      serviceNom: serviceNom,
      coiffeuseNom: coiffeuseNom ?? this.coiffeuseNom,
      dateHeure: dateHeure ?? this.dateHeure,
      prixTotal: prixTotal ?? this.prixTotal,
      statut: statut ?? this.statut,
    );
  }
}