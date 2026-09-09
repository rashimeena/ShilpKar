import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

/// Horizontal category selector pills matching reference mockup.
class CatalogCategoryFilterBar extends StatefulWidget {
  const CatalogCategoryFilterBar({super.key});

  @override
  State<CatalogCategoryFilterBar> createState() => _CatalogCategoryFilterBarState();
}

class _CatalogCategoryFilterBarState extends State<CatalogCategoryFilterBar> {
  int _selectedIndex = 0;

  final List<Map<String, String>> _categories = [
    {'label': 'All', 'count': '12'},
    {'label': 'Pottery', 'count': '5'},
    {'label': 'Textile', 'count': '4'},
    {'label': 'Woodcraft', 'count': '3'},
    {'label': 'Best Seller', 'count': '⭐'},
  ];

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        separatorBuilder: (context, index) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final isSelected = index == _selectedIndex;
          final cat = _categories[index];

          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? AppColors.warmTerracotta : AppColors.warmCream,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? AppColors.warmTerracotta : AppColors.deepRust.withValues(alpha: 0.3),
                  width: 1.2,
                ),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: AppColors.warmTerracotta.withValues(alpha: 0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ]
                    : null,
              ),
              child: Row(
                children: [
                  Text(
                    cat['label']!,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: isSelected ? AppColors.surfaceWhite : AppColors.deepRust,
                    ),
                  ),
                  const SizedBox(width: 5),
                  Text(
                    '• ${cat['count']}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isSelected
                          ? AppColors.surfaceWhite.withValues(alpha: 0.9)
                          : AppColors.deepBronze.withValues(alpha: 0.7),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
