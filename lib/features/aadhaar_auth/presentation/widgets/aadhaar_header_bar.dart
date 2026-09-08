import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class AadhaarHeaderBar extends StatelessWidget implements PreferredSizeWidget {
  const AadhaarHeaderBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.warmCream.withValues(alpha: 0.9),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.deepBronze),
                  onPressed: () => context.pop(),
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                ),
                const SizedBox(width: 12),
                ClipOval(
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida/AEtjO1Xc65txN__fHjLtwstsmScOYTIUTThOej49Mh1sfCYwUBeMNAei62ke99g57lww7eLkExPCHVqUCSotNqd238en6zQ5UoqLKlsgWW8IDa9N_PnlcZMdjWqBSGdxGurHyWAk5BdzmzzdxsxD65Mrr09uHPxVEWUIX0fZVf-lVQ0TMkjFfEcHDjTcQu6jqTxYoPvjZLXN-RU7j769AbsyXjS4nm6jDKSHbq81HECmVAvRn3Hpd0vaUkQ5jWk',
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.palette, size: 24, color: AppColors.deepRust),
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'Artisan Id Verification',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBronze,
                  ),
                ),
              ],
            ),
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: AppColors.deepBronze,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.person, size: 18, color: AppColors.surfaceWhite),
            ),
          ],
        ),
      ),
    );
  }
}
