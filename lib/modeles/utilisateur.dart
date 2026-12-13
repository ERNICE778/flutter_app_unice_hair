class Utilisateur{
  final String id;
  final String nomComplet;
  final String email;
  final String telephone;

  const Utilisateur({
    required this.id,
    required this.nomComplet,
    required this.email,
    required this.telephone,
  });

  Utilisateur copyWith({
    String? nomComplet,
    String? email,
    String? telephone,
  }) {
    return Utilisateur(
      id: id,
      nomComplet: nomComplet ?? this.nomComplet,
      email: email ?? this.email,
      telephone: telephone ?? this.telephone,
    );
  }
}
