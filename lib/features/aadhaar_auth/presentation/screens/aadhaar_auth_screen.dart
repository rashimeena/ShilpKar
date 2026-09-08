import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/custom_button.dart';
import 'package:shilpkar/shared/widgets/warli_header.dart';
import '../providers/aadhaar_provider.dart';

/// Screen 2: Aadhaar Verification (OTP + Liveness Check -> Verified Artisan Badge)
class AadhaarAuthScreen extends ConsumerWidget {
  const AadhaarAuthScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(aadhaarAuthProvider);

    return Scaffold(
      body: Column(
        children: [
          const WarliHeader(
            title: 'Aadhaar Verification',
            subtitle: 'UIDAI Compliant - Data Encrypted Trust Layer',
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                children: [
                  const Icon(Icons.fingerprint, size: 72, color: AppColors.terracotta),
                  const SizedBox(height: 16),
                  const TextField(
                    decoration: InputDecoration(
                      labelText: 'Aadhaar Number (12 Digits)',
                      border: OutlineInputBorder(),
                      prefixIcon: Icon(Icons.badge),
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 16),
                  CustomButton(
                    label: state.isLoading ? 'Verifying...' : 'Verify OTP & Liveness',
                    onPressed: () async {
                      await ref.read(aadhaarAuthProvider.notifier).verifyAadhaarOtp('123456789012', '123456');
                      if (context.mounted) {
                        context.push('/voice-onboarding');
                      }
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
