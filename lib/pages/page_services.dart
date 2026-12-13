import 'package:flutter/material.dart';
import '../donnees/donnees_salon.dart';
import '../modeles/service.dart';
import '../widgets/carte_service.dart';

class PageServices extends StatefulWidget {
  final String categorieInitiale;
  final void Function(Service service) onOuvrirService;

  const PageServices({
    super.key,
    this.categorieInitiale = 'Tout',
    required this.onOuvrirService,
  });

  @override
  State<PageServices> createState() => _PageServicesState();
}

class _PageServicesState extends State<PageServices> {
  late String _categorieSelectionnee;
  String _recherche = '';
  final List<String> _categories = const ['Tout', 'Tresses', 'Perruques', 'Soins'];

  @override
  void initState() {
    super.initState();
    _categorieSelectionnee = widget.categorieInitiale;
  }

  @override
  void didUpdateWidget(covariant PageServices oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.categorieInitiale != widget.categorieInitiale) {
      setState(() => _categorieSelectionnee = widget.categorieInitiale);
    }
  }

  @override
  Widget build(BuildContext context) {
    final servicesFiltres = servicesInitiaux.where((s) {
      final okCat = _categorieSelectionnee == 'Tout' || s.categorie == _categorieSelectionnee;
      final okQuery = _recherche.trim().isEmpty ||
          s.nom.toLowerCase().contains(_recherche.trim().toLowerCase()) ||
          s.description.toLowerCase().contains(_recherche.trim().toLowerCase());
      return okCat && okQuery;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Nos Services')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              onChanged: (val) => setState(() => _recherche = val),
              decoration: const InputDecoration(
                hintText: 'Rechercher une coiffure, un soin...',
                prefixIcon: Icon(Icons.search),
              ),
            ),
          ),
          SizedBox(
            height: 50,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = _categories[i];
                return ChoiceChip(
                  label: Text(cat),
                  selected: cat == _categorieSelectionnee,
                  onSelected: (_) => setState(() => _categorieSelectionnee = cat),
                );
              },
            ),
          ),
          Expanded(
            child: servicesFiltres.isEmpty
                ? const Center(child: Text('Aucune prestation ne correspond à votre recherche.'))
                : GridView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: servicesFiltres.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (_, i) {
                      final srv = servicesFiltres[i];
                      return CarteService(
                        service: srv,
                        onTap: () => widget.onOuvrirService(srv),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}