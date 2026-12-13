import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../theme/theme_app.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<AppProvider>();
    final items = [
      {'icon': Icons.home_outlined, 'label': 'ACCUEIL'},
      {'icon': Icons.content_cut, 'label': 'SERVICES'},
      {'icon': Icons.calendar_today_outlined, 'label': 'RDV'},
      {'icon': Icons.person_outline, 'label': 'PROFIL'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      color: AppColors.background,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(items.length, (index) {
          final isSelected = provider.indexNavigation == index;
          return GestureDetector(
            onTap: () => provider.changerOnglet(index),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? AppColors.primaryGold : Colors.white,
                    border: Border.all(color: AppColors.darkBrown, width: 1.2),
                  ),
                  child: Icon(
                    items[index]['icon'] as IconData,
                    color: AppColors.darkBrown,
                    size: 22,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  items[index]['label'] as String,
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textDark,
                  ),
                ),
              ],
            ),
          );
        }),
      ),
    );
  }
}