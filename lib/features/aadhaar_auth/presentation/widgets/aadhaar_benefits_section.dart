import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class AadhaarBenefitsSection extends StatelessWidget {
  const AadhaarBenefitsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Why Verify?',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
        ),
        const SizedBox(height: 10),

        // Benefit Card 1: Verified Badge
        _buildBenefitCard(
          icon: Icons.check_circle,
          iconBgColor: AppColors.deepBronze,
          iconColor: AppColors.surfaceWhite,
          title: 'Verified Artisan Badge',
          subtitle: 'Show buyers that your identity is verified',
          badgeText: 'BADGE',
          badgeBgColor: AppColors.warmSand.withValues(alpha: 0.35),
          badgeTextColor: AppColors.deepBronze,
        ),
        const SizedBox(height: 10),

        // Benefit Card 2: Build Buyer Trust
        _buildBenefitCard(
          icon: Icons.handshake,
          iconBgColor: AppColors.deepRust,
          iconColor: AppColors.surfaceWhite,
          title: 'Build Buyer Trust',
          subtitle: 'Help buyers feel confident about your authentic handmade craft',
          badgeText: 'TRUST',
          badgeBgColor: AppColors.warmSand,
          badgeTextColor: AppColors.deepBronze,
        ),
        const SizedBox(height: 10),

        // Benefit Card 3: Access Eligible Opportunities
        _buildBenefitCard(
          icon: Icons.hotel_class,
          iconBgColor: AppColors.warmTerracotta,
          iconColor: AppColors.surfaceWhite,
          title: 'Access Eligible Opportunities',
          subtitle: 'Unlock exclusive artisan showcases and market connections',
          badgeText: 'GROWTH',
          badgeBgColor: AppColors.terracottaAmber.withValues(alpha: 0.35),
          badgeTextColor: AppColors.deepRust,
        ),
      ],
    );
  }

  Widget _buildBenefitCard({
    required IconData icon,
    required Color iconBgColor,
    required Color iconColor,
    required String title,
    required String subtitle,
    required String badgeText,
    required Color badgeBgColor,
    required Color badgeTextColor,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 22),
          ),
          const SizedBox(width: 12),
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
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: badgeBgColor,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        badgeText,
                        style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: badgeTextColor),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
