import 'package:flutter/material.dart';
import '../modeles/service.dart';
import '../theme/couleurs.dart';
import 'page_accueil.dart';
import 'page_detail_service.dart';
import 'page_services.dart';
import 'page_profil.dart';
import 'page_mes_rendez_vous.dart';


class PagePrincipale extends StatefulWidget {
  final int indexInitial;

  const PagePrincipale({super.key, this.indexInitial = 0});

  @override
  State<PagePrincipale> createState() => _PagePrincipaleState();
}

class _PagePrincipaleState extends State<PagePrincipale> {
  late int _indexCourant;
  String _categorieActive = 'Tout';

  @override
  void initState() {
    super.initState();
    _indexCourant = widget.indexInitial;
  }

  void _allerVersServicesAvecCategorie(String categorie) {
    setState(() {
      _categorieActive = categorie;
      _indexCourant = 1;
    });
  }

  void _ouvrirDetailService(Service service) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => PageDetailService(service: service)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ecrans = [
      PageAccueil(
        onChoisirCategorie: _allerVersServicesAvecCategorie,
        onOuvrirService: _ouvrirDetailService,
      ),
      PageServices(
        categorieInitiale: _categorieActive,
        onOuvrirService: _ouvrirDetailService,
      ),
      const PageMesRendezVous(),
      const PageProfil(),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _indexCourant,
        children: ecrans,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _indexCourant,
        indicatorColor: CouleursApp.carteSurface,
        onDestinationSelected: (index) {
          setState(() => _indexCourant = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.spa_outlined),
            selectedIcon: Icon(Icons.spa),
            label: 'Services',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_today_outlined),
            selectedIcon: Icon(Icons.calendar_today),
            label: 'RDV',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}