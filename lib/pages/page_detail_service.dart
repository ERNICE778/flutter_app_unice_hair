import 'package:flutter/material.dart';
import '../modeles/service.dart';
import '../theme/couleurs.dart';
import '../utilitaires/formats.dart';
import 'page_reservation.dart';

class PageDetailService extends StatelessWidget {
  final Service service;

  const PageDetailService({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(service.nom)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Image.asset(
            service.imageAsset,
            height: 240,
            fit: BoxFit.cover,
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Chip(
                    label: Text(service.categorie),
                    backgroundColor: CouleursApp.carteSurface,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    service.nom,
                    style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        FormatsUtil.formaterPrix(service.prix),
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: CouleursApp.orChaud,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Icon(Icons.schedule, size: 18, color: CouleursApp.grisTexte),
                      const SizedBox(width: 4),
                      Text(
                        FormatsUtil.formaterDuree(service.dureeMinutes),
                        style: const TextStyle(color: CouleursApp.grisTexte),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Description',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    service.description,
                    style: const TextStyle(height: 1.45, color: CouleursApp.grisTexte),
                  ),
                  const Spacer(),
                  ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PageReservation(service: service),
                        ),
                      );
                    },
                    child: const Text('Réserver ce service'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}