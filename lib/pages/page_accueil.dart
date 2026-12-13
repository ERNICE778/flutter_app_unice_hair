import 'package:flutter/material.dart';
import '../donnees/donnees_salon.dart';
import '../modeles/service.dart';
import '../theme/couleurs.dart';
import '../widgets/carte_service.dart';

class PageAccueil extends StatelessWidget {
  final void Function(String categorie) onChoisirCategorie;
  final void Function(Service service) onOuvrirService;

  const PageAccueil({
    super.key,
    required this.onChoisirCategorie,
    required this.onOuvrirService,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset('assets/images/logo.png', height: 28),
            const SizedBox(width: 8),
            const Text(
              'UNICE HAIR',
              style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.1),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: CouleursApp.carteSurface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: CouleursApp.bordureLegere),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sublimez votre style capillaire',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Tresses soignées, poses de perruques naturelles et soins hydratants sur mesure.',
                  style: TextStyle(color: CouleursApp.grisTexte),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => onChoisirCategorie('Tout'),
                  child: const Text('Découvrir les prestations'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Catégories',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 105,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: categoriesSalon.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (_, i) {
                final cat = categoriesSalon[i];
                return InkWell(
                  onTap: () => onChoisirCategorie(cat.titre),
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    width: 100,
                    child: Column(
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.asset(
                              cat.imageAsset,
                              width: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          cat.titre,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Prestations populaires',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: servicesInitiaux.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.75,
            ),
            itemBuilder: (_, i) {
              final srv = servicesInitiaux[i];
              return CarteService(
                service: srv,
                onTap: () => onOuvrirService(srv),
              );
            },
          ),
        ],
      ),
    );
  }
}