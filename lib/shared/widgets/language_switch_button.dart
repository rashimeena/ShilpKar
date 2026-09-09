import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

/// A compact, artisanal language switch pill button ("हि | EN")
/// that can be placed in top headers, dialogs, or app bars.
class LanguageSwitchButton extends ConsumerWidget {
  final bool isDarkBackground;

  const LanguageSwitchButton({
    super.key,
    this.isDarkBackground = true,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(localeProvider);
    final isHindi = currentLocale.languageCode == 'hi';

    return GestureDetector(
      onTap: () {
        ref.read(localeProvider.notifier).toggleLocale();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 3),
        decoration: BoxDecoration(
          color: isDarkBackground
              ? AppColors.warmSand.withValues(alpha: 0.18)
              : AppColors.warmSand.withValues(alpha: 0.35),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isDarkBackground
                ? AppColors.warmSand.withValues(alpha: 0.4)
                : AppColors.deepRust.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Hindi indicator
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: isHindi ? AppColors.warmTerracotta : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
                boxShadow: isHindi
                    ? [
                        BoxShadow(
                          color: AppColors.warmTerracotta.withValues(alpha: 0.4),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                'हि',
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  color: isHindi
                      ? AppColors.surfaceWhite
                      : (isDarkBackground ? AppColors.warmCream : AppColors.deepBronze),
                ),
              ),
            ),

            // English indicator
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: !isHindi ? AppColors.warmTerracotta : Colors.transparent,
                borderRadius: BorderRadius.circular(14),
                boxShadow: !isHindi
                    ? [
                        BoxShadow(
                          color: AppColors.warmTerracotta.withValues(alpha: 0.4),
                          blurRadius: 4,
                          offset: const Offset(0, 1),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                'EN',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: !isHindi
                      ? AppColors.surfaceWhite
                      : (isDarkBackground ? AppColors.warmCream : AppColors.deepBronze),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
