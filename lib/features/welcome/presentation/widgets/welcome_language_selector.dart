import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/welcome_provider.dart';

class WelcomeLanguageSelector extends ConsumerWidget {
  const WelcomeLanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(welcomeProvider);
    final selectedLang = state.selectedLanguage;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Row(
              children: [
                Icon(Icons.translate, size: 18, color: AppColors.deepRust),
                SizedBox(width: 6),
                Text(
                  'Choose Language / अपनी भाषा चुनें',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                ),
              ],
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.surfaceSubtle,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text(
                '2 Options',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            // English Option Card
            Expanded(
              child: InkWell(
                onTap: () {
                  ref.read(welcomeProvider.notifier).setLanguage('en');
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: selectedLang == 'en' ? AppColors.warmSand.withValues(alpha: 0.35) : AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selectedLang == 'en' ? AppColors.deepRust : AppColors.surfaceSubtle,
                      width: selectedLang == 'en' ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('🔤', style: TextStyle(fontSize: 20)),
                          if (selectedLang == 'en')
                            const Icon(Icons.check_circle, size: 20, color: AppColors.deepRust)
                          else
                            const Icon(Icons.circle_outlined, size: 20, color: AppColors.textMuted),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'English',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                      ),
                      const Text(
                        'Simple Business',
                        style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            // Hindi Option Card
            Expanded(
              child: InkWell(
                onTap: () {
                  ref.read(welcomeProvider.notifier).setLanguage('hi');
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: selectedLang == 'hi' ? AppColors.warmSand.withValues(alpha: 0.35) : AppColors.surfaceWhite,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: selectedLang == 'hi' ? AppColors.deepRust : AppColors.surfaceSubtle,
                      width: selectedLang == 'hi' ? 2 : 1,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text('🇮🇳', style: TextStyle(fontSize: 20)),
                          if (selectedLang == 'hi')
                            const Icon(Icons.check_circle, size: 20, color: AppColors.deepRust)
                          else
                            const Icon(Icons.circle_outlined, size: 20, color: AppColors.textMuted),
                        ],
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'हिन्दी',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                      ),
                      const Text(
                        'सरल बोलचाल',
                        style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
