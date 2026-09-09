import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

/// Greeting card: "नमस्ते, राजेश!" / "Hello, Rajesh!" with artisan texture background.
/// Matches the reference homescreen warm card design.
class DashboardGreetingBar extends StatelessWidget {
  final String artisanName;

  const DashboardGreetingBar({
    super.key,
    required this.artisanName,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    final displayName = artisanName.isEmpty || artisanName == 'Rajesh'
        ? l10n.defaultArtisanName
        : artisanName;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepRust.withValues(alpha: 0.15),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          children: [
            // Texture fill
            Positioned.fill(
              child: Image.asset(
                'assets/images/artisan_texture.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, _) => Container(color: AppColors.warmTerracotta),
              ),
            ),
            // Warm gradient overlay for readability
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xD5EEC170), // warmSand ~83% opacity
                      Color(0xBBF2A65A), // terracottaAmber ~73% opacity
                    ],
                  ),
                ),
              ),
            ),
            // Content
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${l10n.greetingHello}, $displayName!',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: AppColors.deepRust,
                            letterSpacing: 0.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.greetingSub,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.deepBronze,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
