import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class AiStudioHeaderBar extends StatelessWidget implements PreferredSizeWidget {
  const AiStudioHeaderBar({super.key});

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
                const SizedBox(width: 8),
                ClipOval(
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida/AEtjO1Xc65txN__fHjLtwstsmScOYTIUTThOej49Mh1sfCYwUBeMNAei62ke99g57lww7eLkExPCHVqUCSotNqd238en6zQ5UoqLKlsgWW8IDa9N_PnlcZMdjWqBSGdxGurHyWAk5BdzmzzdxsxD65Mrr09uHPxVEWUIX0fZVf-lVQ0TMkjFfEcHDjTcQu6jqTxYoPvjZLXN-RU7j769AbsyXjS4nm6jDKSHbq81HECmVAvRn3Hpd0vaUkQ5jWk',
                    width: 28,
                    height: 28,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Icon(Icons.palette, size: 22, color: AppColors.deepRust),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'AI Product Studio',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBronze,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.mic, color: AppColors.deepRust, size: 22),
                  onPressed: () {},
                ),
                ClipOval(
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida/AEtjO1X9E94H4TuGhf7KPsyH3kWAOcES3gHxtSNymMKQ605255W9msb4udE4SvjAxizvuySIGocUepWWfcm4v5_GttyD9_v2fD2lgUjvBcyOKyWZavRADzsOm2EEdrBebLzOMxk9wzLAGYjfQx4EcKp03kNNBweK5GcbkgWzdunbgfLLMioRF3kQxbkI0pVDf4qc_Pf6ZeYTf2ZbY1T7MdJGueHBrYyAvQHzhPR5rC2oXZl48W3lzzPThnTRJ30',
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 32,
                      height: 32,
                      color: AppColors.deepRust,
                      child: const Icon(Icons.person, size: 18, color: AppColors.surfaceWhite),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
