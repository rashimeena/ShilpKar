import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

class DashboardMarketplacesSection extends StatelessWidget {
  const DashboardMarketplacesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.marketplaceConnections,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
            ),
            const Icon(Icons.sync, size: 20, color: AppColors.textSecondary),
          ],
        ),
        const SizedBox(height: 10),

        // Marketplace 1: Amazon Karigar
        _buildMarketplaceCard(
          initialLetter: 'A',
          initialColor: AppColors.deepRust,
          name: 'Amazon Karigar',
          subtitle: l10n.amazonSubtitle,
          statusText: l10n.synced,
          statusBgColor: AppColors.warmSand,
          statusTextColor: AppColors.deepBronze,
          statusIcon: Icons.check,
        ),
        const SizedBox(height: 8),

        // Marketplace 2: Flipkart Samarth
        _buildMarketplaceCard(
          initialLetter: 'F',
          initialColor: AppColors.deepBronze,
          name: 'Flipkart Samarth',
          subtitle: l10n.flipkartSubtitle,
          statusText: l10n.synced,
          statusBgColor: AppColors.warmSand,
          statusTextColor: AppColors.deepBronze,
          statusIcon: Icons.check,
        ),
        const SizedBox(height: 8),

        // Marketplace 3: Meesho
        _buildMarketplaceCard(
          initialLetter: 'M',
          initialColor: AppColors.warmTerracotta,
          name: 'Meesho',
          subtitle: l10n.meeshoSubtitle,
          statusText: l10n.needsReview,
          statusBgColor: AppColors.error.withValues(alpha: 0.15),
          statusTextColor: AppColors.error,
          statusIcon: Icons.pending_outlined,
        ),
      ],
    );
  }

  Widget _buildMarketplaceCard({
    required String initialLetter,
    required Color initialColor,
    required String name,
    required String subtitle,
    required String statusText,
    required Color statusBgColor,
    required Color statusTextColor,
    required IconData statusIcon,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(14),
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.warmSand.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    initialLetter,
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: initialColor),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
                  Text(subtitle, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                ],
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: statusBgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Icon(statusIcon, size: 12, color: statusTextColor),
                const SizedBox(width: 4),
                Text(statusText, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: statusTextColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
