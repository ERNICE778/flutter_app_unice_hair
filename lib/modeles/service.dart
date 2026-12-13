class Service {
  final String id;
  final String nom;
  final String categorie; // Tresses, Perruques, Soins
  final String description;
  final double prix;
  final int dureeMinutes;
  final String imageAsset;

  const Service({
    required this.id,
    required this.nom,
    required this.categorie,
    required this.description,
    required this.prix,
    required this.dureeMinutes,
    required this.imageAsset,
  });
}