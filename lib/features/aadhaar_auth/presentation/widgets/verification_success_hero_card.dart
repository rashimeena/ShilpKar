import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class VerificationSuccessHeroCard extends StatelessWidget {
  const VerificationSuccessHeroCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Celebration Badge
        Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.deepBronze,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 4,
                ),
              ],
            ),
            child: const Text(
              '✨ Verification Complete',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.warmSand),
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Hero Celebratory Artisan Card
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.08),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: Column(
              children: [
                // Top Block Print Gradient Strip
                Container(
                  height: 6,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.deepRust, AppColors.warmTerracotta, AppColors.terracottaAmber],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      // Golden Radiating Halo & Shield Badge
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 140,
                            height: 140,
                            decoration: BoxDecoration(
                              color: AppColors.warmSand.withValues(alpha: 0.25),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 110,
                            height: 110,
                            decoration: BoxDecoration(
                              color: AppColors.terracottaAmber.withValues(alpha: 0.2),
                              shape: BoxShape.circle,
                            ),
                          ),
                          Container(
                            width: 90,
                            height: 90,
                            decoration: const BoxDecoration(
                              color: AppColors.surfaceWhite,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(color: Colors.black12, blurRadius: 8),
                              ],
                            ),
                            padding: const EdgeInsets.all(6),
                            child: ClipOval(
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
                          ),
                          Positioned(
                            bottom: 2,
                            right: 2,
                            child: Container(
                              width: 30,
                              height: 30,
                              decoration: const BoxDecoration(
                                color: AppColors.deepRust,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.verified, size: 18, color: AppColors.surfaceWhite),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),

                      // VERIFIED ARTISAN Status Pill
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.deepRust,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.check_circle, size: 14, color: AppColors.surfaceWhite),
                            SizedBox(width: 6),
                            Text(
                              'VERIFIED ARTISAN',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.surfaceWhite, letterSpacing: 0.8),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),

                      // Artisan Profile Name & Category
                      const Text(
                        'Sita Devi',
                        style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.deepRust),
                      ),
                      const SizedBox(height: 4),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.palette_outlined, size: 16, color: AppColors.deepRust),
                          SizedBox(width: 4),
                          Text('Clay & Traditional Pottery', style: TextStyle(fontSize: 13, color: AppColors.deepBronze)),
                          SizedBox(width: 8),
                          Text('•', style: TextStyle(color: AppColors.textMuted)),
                          SizedBox(width: 8),
                          Icon(Icons.location_on_outlined, size: 16, color: AppColors.deepRust),
                          SizedBox(width: 4),
                          Text('Jaipur, Rajasthan', style: TextStyle(fontSize: 13, color: AppColors.deepBronze)),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Artisan ID Card Registry Box
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColors.surfaceSubtle,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 32,
                                  height: 32,
                                  decoration: BoxDecoration(
                                    color: AppColors.deepBronze.withValues(alpha: 0.1),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Icon(Icons.verified_user, size: 18, color: AppColors.deepBronze),
                                ),
                                const SizedBox(width: 10),
                                const Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text('Artisan ID #SK-84920', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
                                    Text('Craft Registry • Verified 2024', style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                                  ],
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: AppColors.warmSand,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text('Active', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),

                      // Congratulations Box
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: AppColors.warmCream,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: const Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '"Congratulations! Your artisan identity is now verified."',
                              style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.deepRust),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Your craft mastery is now verified. You hold direct trust credentials for global buyers, handloom boards, and marketplaces.',
                              style: TextStyle(fontSize: 12, color: AppColors.deepBronze),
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
        ),
      ],
    );
  }
}
