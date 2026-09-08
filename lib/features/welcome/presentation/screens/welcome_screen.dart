import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/constants/app_constants.dart';
import 'package:shilpkar/shared/widgets/custom_button.dart';
import '../providers/welcome_provider.dart';

/// Screen 1: Welcome & Vernacular Language Selection
class WelcomeScreen extends ConsumerWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(welcomeProvider);

    return Scaffold(
      backgroundColor: AppColors.warmCream,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.palette_outlined, size: 80, color: AppColors.terracotta),
              const SizedBox(height: 16),
              const Text(
                AppConstants.appName,
                style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: AppColors.terracotta),
              ),
              const SizedBox(height: 8),
              const Text(
                AppConstants.appTagline,
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 36),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Apni Bhasha Chunein / अपनी भाषा चुनें',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: AppConstants.supportedLanguages.map((lang) {
                  final isSelected = state.selectedLanguage == lang['code'];
                  return ChoiceChip(
                    label: Text(lang['name']!),
                    selected: isSelected,
                    selectedColor: AppColors.saffron,
                    backgroundColor: AppColors.surfaceWhite,
                    onSelected: (_) {
                      ref.read(welcomeProvider.notifier).setLanguage(lang['code']!);
                    },
                  );
                }).toList(),
              ),
              const Spacer(),
              CustomButton(
                label: 'Aage Badhein / आगे बढ़ें',
                icon: Icons.arrow_forward,
                onPressed: () {
                  context.push('/aadhaar-auth');
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
