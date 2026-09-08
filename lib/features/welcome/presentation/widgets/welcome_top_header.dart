import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class WelcomeTopHeader extends StatelessWidget {
  const WelcomeTopHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Block Print Ornament Motif
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.deepBronze, shape: BoxShape.circle)),
            const SizedBox(width: 6),
            Container(width: 32, height: 2, decoration: BoxDecoration(color: AppColors.deepBronze, borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 6),
            const Icon(Icons.filter_vintage, size: 16, color: AppColors.deepRust),
            const SizedBox(width: 6),
            Container(width: 32, height: 2, decoration: BoxDecoration(color: AppColors.deepBronze, borderRadius: BorderRadius.circular(2))),
            const SizedBox(width: 6),
            Container(width: 8, height: 8, decoration: const BoxDecoration(color: AppColors.deepBronze, shape: BoxShape.circle)),
          ],
        ),
        const SizedBox(height: 12),
        // Logo emblem & India badge
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 72,
              height: 72,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(
                  'https://lh3.googleusercontent.com/aida/AEtjO1Xc65txN__fHjLtwstsmScOYTIUTThOej49Mh1sfCYwUBeMNAei62ke99g57lww7eLkExPCHVqUCSotNqd238en6zQ5UoqLKlsgWW8IDa9N_PnlcZMdjWqBSGdxGurHyWAk5BdzmzzdxsxD65Mrr09uHPxVEWUIX0fZVf-lVQ0TMkjFfEcHDjTcQu6jqTxYoPvjZLXN-RU7j769AbsyXjS4nm6jDKSHbq81HECmVAvRn3Hpd0vaUkQ5jWk',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.palette, size: 36, color: AppColors.deepRust),
                ),
              ),
            ),
            Positioned(
              bottom: -4,
              right: -4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: AppColors.warmSand,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: const Text(
                  'India',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBronze,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        // App Name Title
        RichText(
          text: const TextSpan(
            style: TextStyle(fontSize: 30, fontWeight: FontWeight.w800, color: AppColors.deepRust),
            children: [
              TextSpan(text: 'Shilp'),
              TextSpan(text: 'Kaar', style: TextStyle(color: AppColors.warmTerracotta)),
            ],
          ),
        ),
        const SizedBox(height: 2),
        const Text(
          'Artisan Business Manager',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.deepBronze),
        ),
        const SizedBox(height: 8),
        // Verified Badge
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.surfaceSubtle,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.warmSand),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.verified, size: 16, color: AppColors.deepRust),
              SizedBox(width: 4),
              Text(
                'Digital Ledger & Store',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.deepBronze),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
