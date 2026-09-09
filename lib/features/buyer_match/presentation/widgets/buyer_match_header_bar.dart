import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class BuyerMatchHeaderBar extends StatelessWidget implements PreferredSizeWidget {
  const BuyerMatchHeaderBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(70);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.warmCream.withValues(alpha: 0.95),
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                ClipOval(
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida/AEtjO1Xc65txN__fHjLtwstsmScOYTIUTThOej49Mh1sfCYwUBeMNAei62ke99g57lww7eLkExPCHVqUCSotNqd238en6zQ5UoqLKlsgWW8IDa9N_PnlcZMdjWqBSGdxGurHyWAk5BdzmzzdxsxD65Mrr09uHPxVEWUIX0fZVf-lVQ0TMkjFfEcHDjTcQu6jqTxYoPvjZLXN-RU7j769AbsyXjS4nm6jDKSHbq81HECmVAvRn3Hpd0vaUkQ5jWk',
                    width: 32,
                    height: 32,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        const Icon(Icons.palette, size: 28, color: AppColors.deepRust),
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Text(
                          'Shilpkaar',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.deepBronze,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.warmTerracotta.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Text(
                            'Insights',
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepRust,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Text(
                      'Artisan Business Manager',
                      style: TextStyle(
                        fontSize: 11,
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Row(
              children: [
                IconButton(
                  icon: const Icon(Icons.notifications_none, color: AppColors.deepBronze, size: 24),
                  onPressed: () {},
                ),
                ClipOval(
                  child: Image.network(
                    'https://lh3.googleusercontent.com/aida-public/AB6AXuCux2GUoPuDwXNp-E67uq2hCNO_dWzjK5FkjEnEiT65a-4UJanBB1PHKTV6vAUzDHL7iwEl2v4hDsy5YvXCoJrEU8xVOWexgMu35s16nIfiG98acnyDHNNqC18tJvsW_j8zWvfZM5YawFA-y10C50GikzcKeL_MlYlVFonoTJh-jqWKPxrEPvwej3Zhdd84fHXkAAcoCt1wHYvuXQx0agefSGJ1aNsb8p7XNutk-eLMiM8llhgQHOiA',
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
