import 'package:flutter/material.dart';
import '../donnees/donnees_salon.dart';
import '../modeles/coiffeuse.dart';
import '../modeles/service.dart';
import '../theme/couleurs.dart';
import '../utilitaires/formats.dart';
import 'page_recapitulatif.dart';
import 'package:provider/provider.dart';
import '../gestion/gestion_rendez_vous.dart';

class PageReservation extends StatefulWidget {
  final Service service;

  const PageReservation({super.key, required this.service});

  @override
  State<PageReservation> createState() => _PageReservationState();
}

class _PageReservationState extends State<PageReservation> {
  final _formKey = GlobalKey<FormState>();
  late Coiffeuse _coiffeuseChoisie;
  DateTime _dateChoisie = DateTime.now().add(const Duration(days: 1));
  String _heureChoisie = '10:00';
  final _notesController = TextEditingController();

  final List<String> _creneaux = const ['09:30', '10:00', '13:00', '15:30'];

  @override
  void initState() {
    super.initState();
    _coiffeuseChoisie = coiffeusesInitiales.first;
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _choisirDate() async {
    final selection = await showDatePicker(
      context: context,
      initialDate: _dateChoisie,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 90)),
    );
    if (selection != null) {
      setState(() => _dateChoisie = selection);
    }
  }

  DateTime _combinerDateHeure() {
    final parties = _heureChoisie.split(':');
    final heure = int.parse(parties[0]);
    final minute = int.parse(parties[1]);
    return DateTime(
      _dateChoisie.year,
      _dateChoisie.month,
      _dateChoisie.day,
      heure,
      minute,
    );
  }

  void _confirmerReservation() {
    if (!_formKey.currentState!.validate()) return;
    final rdv = context.read<GestionRendezVous>().ajouterRendezVous(
          service: widget.service,
          coiffeuseNom: _coiffeuseChoisie.nom,
          dateHeure: _combinerDateHeure(),
        );
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => PageRecapitulatif(rendezVous: rdv)),
    );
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
        const SizedBox(height: 16),
            const Text(
              'Date et créneau horaire',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _choisirDate,
              icon: const Icon(Icons.calendar_month),
              label: Text('Date : ${FormatsUtil.formaterDate(_dateChoisie)}'),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: _creneaux.map((h) {
                return ChoiceChip(
                  label: Text(h),
                  selected: _heureChoisie == h,
                  onSelected: (_) => setState(() => _heureChoisie = h),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _notesController,
              decoration: const InputDecoration(
                labelText: 'Précisions (longueur souhaitée, perruque apportée...)',
              ),
              validator: (v) {
                if (v != null && v.length > 160) {
                  return 'Maximum 160 caractères.';
                }
                return null;
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _confirmerReservation,
              child: const Text('Valider la réservation'),
            ),
          ],
        ),  
    );
    
  }
}