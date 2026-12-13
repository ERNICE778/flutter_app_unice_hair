import '../modeles/service.dart';
import '../modeles/coiffeuse.dart';


class CategorieSalon {
  final String titre;
  final String imageAsset;
  const CategorieSalon({required this.titre, required this.imageAsset});
}

const List<CategorieSalon> categoriesSalon = [
  CategorieSalon(titre: 'Tresses', imageAsset: 'assets/images/cat_tresses.png'),
  CategorieSalon(titre: 'Perruques', imageAsset: 'assets/images/cat_perruques.png'),
  CategorieSalon(titre: 'Soins', imageAsset: 'assets/images/cat_soins.png'),
];

const List<Service> servicesInitiaux = [
  Service(
    id: 's1',
    nom: 'Long Knotless Braids',
    categorie: 'Tresses',
    description: 'Tresses sans nœuds longueur taille avec finition légère et naturelle.',
    prix: 120.0,
    dureeMinutes: 240,
    imageAsset: 'assets/images/braids_long.png',
  ),
  Service(
    id: 's2',
    nom: 'Fulani Braids Bohème',
    categorie: 'Tresses',
    description: 'Tresses Fulani avec mèches ondulées et accessoires dorés.',
    prix: 95.0,
    dureeMinutes: 180,
    imageAsset: 'assets/images/fulani_braids.png',
  ),
  Service(
    id: 's3',
    nom: 'Pose Perruque HD Lace',
    categorie: 'Perruques',
    description: 'Pose collée ou sans colle avec personnalisation de la raie et baby hair.',
    prix: 85.0,
    dureeMinutes: 120,
    imageAsset: 'assets/images/pose_perruque.png',
  ),
  Service(
    id: 's4',
    nom: 'Soin Hydratation Profonde',
    categorie: 'Soins',
    description: 'Bain d’huile, vapeur nutritive et massage du cuir chevelu.',
    prix: 60.0,
    dureeMinutes: 90,
    imageAsset: 'assets/images/soins_hydratants.png',
  ),
];

const List<Coiffeuse> coiffeusesInitiales = [
  Coiffeuse(
    id: 'c1',
    nom: 'Naomi',
    specialite: 'Tresses & Braids',
    note: 4.9,
    photoAsset: 'assets/images/coiffeuse1.png',
  ),
  Coiffeuse(
    id: 'c2',
    nom: 'Clarisse',
    specialite: 'Pose Perruques & Lace',
    note: 4.8,
    photoAsset: 'assets/images/coiffeuse2.png',
  ),
  Coiffeuse(
    id: 'c3',
    nom: 'Inès',
    specialite: 'Soins Capillaires',
    note: 4.9,
    photoAsset: 'assets/images/coiffeuse3.png',
  ),
];