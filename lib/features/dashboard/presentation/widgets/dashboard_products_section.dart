import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

class DashboardProductsSection extends StatelessWidget {
  const DashboardProductsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.yourProducts,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
            ),
            InkWell(
              onTap: () => context.push('/catalog'),
              child: Row(
                children: [
                  Text(
                    l10n.seeAll,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.deepRust),
                  ),
                  const SizedBox(width: 2),
                  const Icon(Icons.arrow_forward, size: 14, color: AppColors.deepRust),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),

        // Product Card 1: In Stock
        _buildProductCard(
          context: context,
          imagePath: 'https://lh3.googleusercontent.com/aida-public/AB6AXuDqOC09xjapVBx6bxVXJV4iT7MyD5LD8uQB2wGfDWXfiovtxy-e6JMGyTwacj5sq-FjZQAg3h3Kn-8FmJh0RBZKeyYjg5TyaUdIhedY4W1M06xzWfV3Tm8jLvBXkk1bcA7ASUHP0DUZJLQ9qdxNqlZCNSHLF9XJlB8wH7QQdHI57x2E_qcZpU2u4JH4n6sig8NHZ-N59s8i_xRfxvsLdr4xy_YqWfO2bBxc7tPDj9eEa9OEAGf_4TAt',
          title: l10n.productClayDiyaTitle,
          price: '₹850',
          subtitle: l10n.productClayDiyaSubtitle,
          badgeLabel: l10n.inStock,
          badgeBgColor: AppColors.warmSand,
          badgeTextColor: AppColors.deepBronze,
          badgeIcon: Icons.check_circle,
          stockLeft: l10n.itemsLeft(8),
          viewsCount: l10n.viewsCount(12),
        ),
        const SizedBox(height: 10),

        // Product Card 2: Low Stock
        _buildProductCard(
          context: context,
          imagePath: 'https://lh3.googleusercontent.com/aida-public/AB6AXuC7WCg5xt-VDfZJIVBANPYat4s0Ln3lRfpWdBZWXjIUyKfHbkFyGHzxwFpgGleOkuTrIYLODY1-MqqiOv9h1MahskInHQO_DTt-ueyuNuYVluuBCmfPrBVeJhx7pnIDcjR3OzjNWktEfROagX7LJBFgZJmJkgQKNRGL-lA40eO2VQIJN84mItuBxEnbvD-2Zj-oB7OKJC7RPOu0MfmMbDBHXOYwSha6fGVTq8VnixsB0m7JQ6p0p-mn',
          title: l10n.productHandwovenStoleTitle,
          price: '₹1,200',
          subtitle: l10n.productHandwovenStoleSubtitle,
          badgeLabel: l10n.lowStock,
          badgeBgColor: AppColors.error.withValues(alpha: 0.15),
          badgeTextColor: AppColors.error,
          badgeIcon: Icons.warning_amber_rounded,
          stockLeft: l10n.itemsLeft(2),
          viewsCount: l10n.viewsCount(5),
        ),
      ],
    );
  }

  Widget _buildProductCard({
    required BuildContext context,
    required String imagePath,
    required String title,
    required String price,
    required String subtitle,
    required String badgeLabel,
    required Color badgeBgColor,
    required Color badgeTextColor,
    required IconData badgeIcon,
    required String stockLeft,
    required String viewsCount,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepRust.withValues(alpha: 0.10),
            blurRadius: 16,
            spreadRadius: 0,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.07),
            blurRadius: 4,
            spreadRadius: 0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image thumbnail with stock tag
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(
              width: 72,
              height: 72,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      color: AppColors.warmSand,
                      child: const Icon(Icons.shopping_bag_outlined, color: AppColors.deepRust),
                    ),
                  ),
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        stockLeft,
                        style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: AppColors.surfaceWhite),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 12),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                      ),
                    ),
                    Text(
                      price,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.deepRust),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: badgeBgColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(badgeIcon, size: 12, color: badgeTextColor),
                          const SizedBox(width: 4),
                          Text(
                            badgeLabel,
                            style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeTextColor),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Row(
                      children: [
                        const Icon(Icons.visibility_outlined, size: 12, color: AppColors.textSecondary),
                        const SizedBox(width: 2),
                        Text(viewsCount, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),

          // Share Button
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: AppColors.surfaceSubtle,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: const Icon(Icons.share, size: 18, color: AppColors.deepRust),
              padding: EdgeInsets.zero,
              onPressed: () {
                final l10n = context.l10n;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text(l10n.sharingOnWhatsapp(title)), backgroundColor: AppColors.deepRust),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
