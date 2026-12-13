import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../gestion/gestion_utilisateurs.dart';
import '../theme/couleurs.dart';
import '../theme/app_theme.dart';
import 'page_connexion.dart';
import '../providers/app_provider.dart';
import '../widgets/custom_bottom_nav.dart';

class PageProfil extends StatefulWidget {
  const PageProfil({super.key});

 Widget _buildInfoCard({
    required IconData icon,
    required String titre,
    required String valeur,
    Widget? trailing,
  }) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.darkBrown, width: 1.2),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 20, color: AppColors.darkBrown),
              const SizedBox(width: 8),
              Text(titre, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(valeur, style: const TextStyle(fontWeight: FontWeight.w600)),
              if (trailing != null) trailing,
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AppProvider>().utilisateur;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const Text(
                'MON PROFIL',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              _buildInfoCard(
                icon: Icons.person_outline,
                titre: 'Nom',
                valeur: user?.nom ?? 'Miss Ernice Kenna',
              ),
              _buildInfoCard(
                icon: Icons.home_outlined,
                titre: 'Adresse du client',
                valeur: user?.adresse ?? 'Warden Avenue Scarborough',
              ),
              _buildInfoCard(
                icon: Icons.phone_outlined,
                titre: 'Téléphone',
                valeur: user?.telephone ?? '+1(742)237-1555',
                trailing: GestureDetector(
                  onTap: () {
                    // Ouvrir une boîte de dialogue pour modifier le numéro
                  },
                  child: const Text(
                    '>modifier',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ),
              ),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.darkBrown, width: 1.2),
                ),
                child: const Column(
                  children: [
                    Text(
                      'À PROPOS DE NOUS',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Instagram'),
                        Text('@UniceHair', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Tiktok'),
                        Text('@UniceHair', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Téléphone'),
                        Text('+1(457)695-3651', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Adresse'),
                        Text('145 La Fontaine , ON', style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 12),
                    Text(
                      'Contacter le support 💬',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(),
    );
  }
}