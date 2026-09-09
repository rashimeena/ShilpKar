import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import '../providers/welcome_provider.dart';

/// Footer note for Welcome Screen — Login link and interactive Language Selector pills.
class WelcomeFooterNote extends ConsumerWidget {
  const WelcomeFooterNote({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final welcomeState = ref.watch(welcomeProvider);
    final isHindi = welcomeState.selectedLanguage == 'hi';
    final l10n = context.l10n;

    return Column(
      children: [
        // "Already have account? Login" link
        GestureDetector(
          onTap: () {
            context.push('/aadhaar-auth');
          },
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: const TextStyle(fontSize: 13, color: AppColors.deepBronze),
              children: [
                TextSpan(text: l10n.welcomeAlreadyAccount),
                TextSpan(
                  text: l10n.welcomeLogin,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    color: AppColors.deepRust,
                    decoration: TextDecoration.underline,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Language Selector Pills
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Hindi Pill
            GestureDetector(
              onTap: () {
                ref.read(welcomeProvider.notifier).setLanguage('hi');
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: isHindi ? AppColors.deepRust : AppColors.warmSand.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isHindi ? AppColors.deepRust : AppColors.warmSand,
                    width: 1,
                  ),
                  boxShadow: isHindi
                      ? [
                          BoxShadow(
                            color: AppColors.deepRust.withValues(alpha: 0.25),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  children: [
                    if (isHindi) ...[
                      const Icon(Icons.check, size: 14, color: AppColors.surfaceWhite),
                      const SizedBox(width: 4),
                    ],
                    Text(
                      l10n.languageHindi,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: isHindi ? FontWeight.w700 : FontWeight.w600,
                        color: isHindi ? AppColors.surfaceWhite : AppColors.deepBronze,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),

            // English Pill
            GestureDetector(
              onTap: () {
                ref.read(welcomeProvider.notifier).setLanguage('en');
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: !isHindi ? AppColors.deepRust : AppColors.warmSand.withValues(alpha: 0.3),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: !isHindi ? AppColors.deepRust : AppColors.warmSand,
                    width: 1,
                  ),
                  boxShadow: !isHindi
                      ? [
                          BoxShadow(
                            color: AppColors.deepRust.withValues(alpha: 0.25),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
                child: Row(
                  children: [
                    if (!isHindi) ...[
                      const Icon(Icons.check, size: 14, color: AppColors.surfaceWhite),
                      const SizedBox(width: 4),
                    ],
                    Text(
                      l10n.languageEnglish,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: !isHindi ? FontWeight.w700 : FontWeight.w600,
                        color: !isHindi ? AppColors.surfaceWhite : AppColors.deepBronze,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

