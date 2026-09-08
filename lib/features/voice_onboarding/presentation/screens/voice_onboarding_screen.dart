import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/custom_button.dart';
import 'package:shilpkar/shared/widgets/voice_mic_button.dart';
import 'package:shilpkar/shared/widgets/warli_header.dart';
import '../providers/voice_onboarding_provider.dart';

/// Screen 3: Voice Onboarding ("Aap kya banate hain?" -> Kumhar/Bunkar tags by voice)
class VoiceOnboardingScreen extends ConsumerWidget {
  const VoiceOnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(voiceOnboardingProvider);

    return Scaffold(
      body: Column(
        children: [
          const WarliHeader(
            title: 'Aap Kya Banate Hain?',
            subtitle: 'Bolke Apni Kala ke baare mein bataayein',
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  VoiceMicButton(
                    isListening: state.isListening,
                    onPressed: () {
                      ref.read(voiceOnboardingProvider.notifier).toggleListening();
                    },
                  ),
                  const SizedBox(height: 24),
                  if (state.transcription.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceWhite,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.terracottaLight),
                      ),
                      child: Text(
                        '"${state.transcription}"',
                        style: const TextStyle(fontStyle: FontStyle.italic, fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Chip(
                      avatar: const Icon(Icons.check_circle, color: AppColors.forestGreen),
                      label: Text('Detected: ${state.recognizedCraft}'),
                      backgroundColor: AppColors.surfaceSubtle,
                    ),
                  ],
                  const Spacer(),
                  CustomButton(
                    label: 'Dashboard Par Jayein / डैशबोर्ड पर जाएं',
                    onPressed: () {
                      context.go('/dashboard');
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
