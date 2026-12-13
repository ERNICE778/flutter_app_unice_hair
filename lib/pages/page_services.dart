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
    final servicesFiltres = _categorieSelectionnee == 'Tout'
        ? servicesInitiaux
        : servicesInitiaux
            .where((s) => s.categorie == _categorieSelectionnee)
            .toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Nos Services')),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = _categories[i];
                final actif = cat == _categorieSelectionnee;
                return ChoiceChip(
                  label: Text(cat),
                  selected: actif,
                  onSelected: (_) => setState(() => _categorieSelectionnee = cat),
                );
              },
            ),
          ),
          Expanded(
            child: GridView.builder(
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