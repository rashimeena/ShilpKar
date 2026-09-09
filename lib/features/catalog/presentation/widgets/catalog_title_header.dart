import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/catalog_provider.dart';

class CatalogTitleHeader extends ConsumerWidget {
  const CatalogTitleHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(catalogProvider);
    final isHindi = state.selectedLanguage == 'hi';

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          'Product Catalog',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w800,
            color: AppColors.deepRust,
            letterSpacing: -0.3,
          ),
        ),

        // Language Toggle Switch (English / Hindi)
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: AppColors.warmSand.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: AppColors.deepRust.withValues(alpha: 0.15),
            ),
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  ref.read(catalogProvider.notifier).setLanguage('en');
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: !isHindi ? AppColors.deepRust : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'English',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                      color: !isHindi ? AppColors.surfaceWhite : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () {
                  ref.read(catalogProvider.notifier).setLanguage('hi');
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: isHindi ? AppColors.deepRust : Colors.transparent,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'हिन्दी',
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.bold,
                      color: isHindi ? AppColors.surfaceWhite : AppColors.textSecondary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

