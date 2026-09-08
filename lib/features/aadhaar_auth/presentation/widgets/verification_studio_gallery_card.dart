import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class VerificationStudioGalleryCard extends StatelessWidget {
  const VerificationStudioGalleryCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.workspace_premium, color: AppColors.deepRust, size: 22),
                  SizedBox(width: 6),
                  Text(
                    'Verified Studio Gallery',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                  ),
                ],
              ),
              Text(
                '3 Works Audited',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.deepBronze),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // Image 1: Clay Workshop
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    height: 110,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuCOXWPBRCZUE6BxsdUeee0t8sSq0jgUTiHciur24v1N1QrHn2-JIrr_J-lmahzRR6HXnL6HCT1vcn6gVOYlweixrUdhBrSO490u3eOdQUcv3L4x3aQTKBvQU9L0te8dUp08b2IFYSHj3iMBqsf3AbVEUNcJVO0JfMX-BxEMQdHjYGSuV8S_0wJPLtJHuFNt1ujjy1tpLsK6ZVeJbizNuvsPqTLaDjutFDu14GNao3x0bCmlooiLsEou',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: AppColors.warmSand,
                            child: const Icon(Icons.brush, size: 36, color: AppColors.deepRust),
                          ),
                        ),
                        Container(
                          color: Colors.black.withValues(alpha: 0.25),
                        ),
                        Positioned(
                          bottom: 6,
                          left: 6,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              'Clay Workshop',
                              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.surfaceWhite),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Image 2: Handcrafted Works
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: SizedBox(
                    height: 110,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.network(
                          'https://lh3.googleusercontent.com/aida-public/AB6AXuBDNL1mrXkHCBrLELj6HRSjelexiuT51gyl0BJhvhf6TUz7141DmlAFwKw8l8V-u5SytAm2riXjDvKFi5oMz8QQOCn7ZlA670V8v19co_PMmiLOtWEK2Kscc6pcWrch3ufjFVUxuATap8fWc_U7mhAACHP3Lz40Qx4O_lA49l_CMI3vbe_opXInWhID1uTj3aeRdbKrlMlGp5n6T1mEDnp0HgJDTrXgAG94eFmxaDcGrDVlOug7FDn5',
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: AppColors.warmSand,
                            child: const Icon(Icons.palette, size: 36, color: AppColors.deepRust),
                          ),
                        ),
                        Container(
                          color: Colors.black.withValues(alpha: 0.25),
                        ),
                        Positioned(
                          bottom: 6,
                          left: 6,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.7),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: const Text(
                              'Handcrafted Works',
                              style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.surfaceWhite),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
