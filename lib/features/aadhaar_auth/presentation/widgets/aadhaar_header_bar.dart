import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import 'package:shilpkar/shared/widgets/language_switch_button.dart';

/// Header bar for Aadhaar Verification screen matching reference design.
class AadhaarHeaderBar extends StatelessWidget implements PreferredSizeWidget {
  final String? title;
  final bool showBackButton;

  const AadhaarHeaderBar({
    super.key,
    this.title,
    this.showBackButton = true,
  });

  @override
  Size get preferredSize => const Size.fromHeight(60);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF3D1208), // Dark maroon
            Color(0xFF6B2615), // Deep rust
          ],
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Back Arrow Button (or empty placeholder if disabled)
            if (showBackButton)
              IconButton(
                icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.warmCream, size: 20),
                onPressed: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go('/');
                  }
                },
              )
            else
              const SizedBox(width: 48),

            // Center Title
            Text(
              title ?? l10n.aadhaarAuthTitle,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.warmCream,
                letterSpacing: 0.3,
              ),
            ),

            // Right Actions: Language Switch & Security Shield
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const LanguageSwitchButton(isDarkBackground: true),
                const SizedBox(width: 8),
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppColors.warmSand.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.warmSand.withValues(alpha: 0.5),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.shield_outlined,
                    size: 18,
                    color: AppColors.warmSand,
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

