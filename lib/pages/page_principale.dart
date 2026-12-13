import 'package:flutter/material.dart';
import '../theme/couleurs.dart';

class PagePrincipale extends StatefulWidget {
  final int indexInitial;

  const PagePrincipale({super.key, this.indexInitial = 0});

  @override
  State<PagePrincipale> createState() => _PagePrincipaleState();
}

class _PagePrincipaleState extends State<PagePrincipale> {
  late int _indexCourant;

  @override
  void initState() {
    super.initState();
    _indexCourant = widget.indexInitial;
  }

  @override
  Widget build(BuildContext context) {
    final ecransTemporaires = [
      const Center(child: Text('Accueil')),
      const Center(child: Text('Services')),
      const Center(child: Text('Mes RDV')),
      const Center(child: Text('Profil')),
    ];

    return Scaffold(
      body: IndexedStack(
        index: _indexCourant,
        children: ecransTemporaires,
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