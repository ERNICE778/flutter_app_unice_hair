import 'package:flutter/material.dart';
import '../modeles/service.dart';
import '../theme/couleurs.dart';
import '../utilitaires/formats.dart';

class CarteService extends StatelessWidget {
  final Service service;
  final VoidCallback onTap;

  const CarteService({
    super.key,
    required this.service,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Image.asset(
                service.imageAsset,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    service.categorie.toUpperCase(),
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: CouleursApp.orFonce,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    service.nom,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        FormatsUtil.formaterPrix(service.prix),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: CouleursApp.orChaud,
                        ),
                      ),
                      Text(
                        FormatsUtil.formaterDuree(service.dureeMinutes),
                        style: const TextStyle(
                          fontSize: 12,
                          color: CouleursApp.grisTexte,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}