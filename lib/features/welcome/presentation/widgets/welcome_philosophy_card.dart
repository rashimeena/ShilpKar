import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

/// 3 Key Value Propositions / USP Cards matching the reference design.
class WelcomePhilosophyCard extends StatelessWidget {
  const WelcomePhilosophyCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        // Card 1: Voice Se List Karo
        _UspCard(
          icon: Icons.mic,
          iconBgColor: AppColors.warmTerracotta,
          title: l10n.welcomeUsp1Title,
          subtitle: l10n.welcomeUsp1Subtitle,
        ),
        const SizedBox(height: 10),

        // Card 2: Ek Baar List Karo • Har Marketplace Par Becho
        _UspCard(
          icon: Icons.link,
          iconBgColor: AppColors.deepRust,
          title: l10n.welcomeUsp2Title,
          subtitle: l10n.welcomeUsp2Subtitle,
        ),
        const SizedBox(height: 10),

        // Card 3: Apna Business Badhao
        _UspCard(
          icon: Icons.trending_up,
          iconBgColor: const Color(0xFFD97706),
          title: l10n.welcomeUsp3Title,
          subtitle: l10n.welcomeUsp3Subtitle,
        ),
      ],
    );
  }
}

/// Single USP Card item
class _UspCard extends StatelessWidget {
  final IconData icon;
  final Color iconBgColor;
  final String title;
  final String subtitle;

  const _UspCard({
    required this.icon,
    required this.iconBgColor,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.warmCream,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.warmSand.withValues(alpha: 0.5),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepRust.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon in colored circle
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBgColor,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: iconBgColor.withValues(alpha: 0.3),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              icon,
              color: AppColors.surfaceWhite,
              size: 22,
            ),
          ),
          const SizedBox(width: 12),

          // Title & Subtitle text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: AppColors.deepRust,
                    height: 1.25,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: AppColors.deepBronze.withValues(alpha: 0.85),
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

