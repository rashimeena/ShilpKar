import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/aadhaar_provider.dart';

class AadhaarActionsSection extends ConsumerWidget {
  const AadhaarActionsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(aadhaarAuthProvider);

    return Column(
      children: [
        // Primary CTA Button
        SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: state.isVerified ? AppColors.forestGreen : AppColors.deepRust,
              foregroundColor: AppColors.surfaceWhite,
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: state.isLoading
                ? null
                : () async {
                    if (state.isVerified) {
                      context.push('/verification-success');
                    } else {
                      final success = await ref.read(aadhaarAuthProvider.notifier).verifyIdentity();
                      if (success && context.mounted) {
                        context.push('/verification-success');
                      }
                    }
                  },
            child: state.isLoading
                ? const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.surfaceWhite),
                      ),
                      SizedBox(width: 10),
                      Text('Verifying... / सत्यापन जारी है', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(state.isVerified ? Icons.check_circle : Icons.verified_user_outlined, size: 22),
                      const SizedBox(width: 8),
                      Text(
                        state.isVerified ? 'Verified! View Status →' : 'Verify Identity →',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 10),

        // Secondary Skip Action Button
        TextButton(
          onPressed: () {
            context.push('/voice-onboarding');
          },
          child: const Text(
            'Skip for now',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.deepBronze),
          ),
        ),
        const SizedBox(height: 8),

        // Folk Artisan Quote
        const Text(
          '"Craft is our heritage, and authenticity is our pride."',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            fontStyle: FontStyle.italic,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
