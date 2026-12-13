import 'package:flutter/material.dart';
import '../donnees/donnees_salon.dart';
import '../modeles/coiffeuse.dart';
import '../modeles/service.dart';
import '../theme/couleurs.dart';
import '../utilitaires/formats.dart';

class PageReservation extends StatefulWidget {
  final Service service;

  const PageReservation({super.key, required this.service});

  @override
  State<PageReservation> createState() => _PageReservationState();
}

class _PageReservationState extends State<PageReservation> {
  late Coiffeuse _coiffeuseChoisie;

  @override
  void initState() {
    super.initState();
    _coiffeuseChoisie = coiffeusesInitiales.first;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Réserver un rendez-vous')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  widget.service.imageAsset,
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                widget.service.nom,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                '${FormatsUtil.formaterDuree(widget.service.dureeMinutes)} • ${FormatsUtil.formaterPrix(widget.service.prix)}',
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Choisir une coiffeuse',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ...coiffeusesInitiales.map((c) {
            final selectionnee = c.id == _coiffeuseChoisie.id;
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: selectionnee ? CouleursApp.orChaud : CouleursApp.bordureLegere,
                  width: selectionnee ? 2 : 1,
                ),
              ),
              child: RadioListTile<Coiffeuse>(
                value: c,
                groupValue: _coiffeuseChoisie,
                onChanged: (val) {
                  if (val != null) setState(() => _coiffeuseChoisie = val);
                },
                secondary: CircleAvatar(
                  backgroundImage: AssetImage(c.photoAsset),
                ),
                title: Text(c.nom, style: const TextStyle(fontWeight: FontWeight.bold)),
                subtitle: Text('${c.specialite} • ★ ${c.note}'),
              ),
            );
          }),
        ],
      ),
    );
  }
}