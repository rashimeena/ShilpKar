import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class AadhaarTrustHaloCard extends StatelessWidget {
  const AadhaarTrustHaloCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Step indicator pill
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppColors.surfaceSubtle,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.workspace_premium, size: 14, color: AppColors.deepBronze),
              SizedBox(width: 4),
              Text(
                'Step 2 of 3',
                style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Verify Your Identity',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: AppColors.deepRust),
        ),
        const SizedBox(height: 2),
        const Text(
          'Build trust with buyers worldwide',
          style: TextStyle(fontSize: 14, color: AppColors.deepBronze),
        ),
        const SizedBox(height: 16),

        // Halo Shield Pride Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              // Shield Graphic with Circular Glow
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 120,
                    height: 120,
                    decoration: BoxDecoration(
                      color: AppColors.warmSand.withValues(alpha: 0.25),
                      shape: BoxShape.circle,
                    ),
                  ),
                  Container(
                    width: 96,
                    height: 96,
                    decoration: const BoxDecoration(
                      color: AppColors.surfaceWhite,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(color: Colors.black12, blurRadius: 6),
                      ],
                    ),
                    padding: const EdgeInsets.all(8),
                    child: Image.network(
                      'https://lh3.googleusercontent.com/aida/AEtjO1VR2agRTFUedf5D-GwgP_Kv7bWp7ltoqhT7erqabA2QR_2Z0t1GL6jvOmvwWMvorcRX6NO7xRrpOdSodvGKyz2g-KKMzRCV4U7cgOfBfDEUK4d1DMyRW6_T12ZpzDmRDyDPOX3DzHWUQ7cpup70ax_SbAIFIEfcaNgNUP6Ui2vN4KhS1XWml5cru6w0St2yHzTDAO1XOI6tOgJTG2KYtSU2wCViiGk8SL3wdp0_T2vt4xZBac235UrqGQ',
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) => const Icon(
                        Icons.shield,
                        size: 54,
                        color: AppColors.deepRust,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 4,
                    right: 4,
                    child: Container(
                      width: 28,
                      height: 28,
                      decoration: const BoxDecoration(
                        color: AppColors.deepRust,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.verified, size: 16, color: AppColors.surfaceWhite),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              const Text(
                'Verified Artisan',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.deepRust),
              ),
              const SizedBox(height: 4),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.0),
                child: Text(
                  'Build trust with buyers and showcase your authentic craft.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 13, color: AppColors.deepBronze),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
