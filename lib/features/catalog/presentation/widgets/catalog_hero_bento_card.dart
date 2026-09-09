import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/catalog_provider.dart';

class CatalogHeroBentoCard extends ConsumerWidget {
  const CatalogHeroBentoCard({super.key});

  static const String productImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuDXotda76-WoUunZhOa8tXiJEtM6cndztH6hkbfbZOPEJzO3i_I0fnq0wEXriGvRnMuSWC-H07FbjNLrNHpwUIaEdQYd0N-ejbNtqRn3okYV8i-08tJM0bEyn0T-svYXS_RWHedU9EECqj2OO3Ike1gLxw06kL9jxOJ1iH72CPdD78OVjR1RtLKArOlkXaLo18--93FlRg_DyVWdSFPzRA9ZZ2GHa8eHpnoFr8oJkoGOywlSJ8f0uqy';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(catalogProvider);
    final isPlaying = state.isPlayingAudio;

    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Stack(
        children: [
          // Background Image
          AspectRatio(
            aspectRatio: 16 / 11,
            child: Image.network(
              productImageUrl,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                color: AppColors.deepBronze,
                child: const Center(
                  child: Icon(Icons.image, size: 48, color: AppColors.warmSand),
                ),
              ),
            ),
          ),

          // Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.3),
                    Colors.transparent,
                    AppColors.deepBronze.withValues(alpha: 0.85),
                  ],
                  stops: const [0.0, 0.4, 1.0],
                ),
              ),
            ),
          ),

          // Top Badges
          Positioned(
            top: 12,
            left: 12,
            right: 64,
            child: Wrap(
              spacing: 8,
              runSpacing: 6,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.warmSand,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.15),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.auto_fix_high, size: 14, color: AppColors.deepBronze),
                      SizedBox(width: 4),
                      Text(
                        '✨ AI Generated',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepBronze,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceWhite.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.verified, size: 14, color: AppColors.deepRust),
                      SizedBox(width: 4),
                      Text(
                        'Original Craft',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.deepBronze,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Audio Preview Button (Top Right)
          Positioned(
            top: 12,
            right: 12,
            child: GestureDetector(
              onTap: () {
                ref.read(catalogProvider.notifier).toggleAudioPlayback();
              },
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite.withValues(alpha: 0.9),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: Icon(
                  isPlaying ? Icons.pause : Icons.volume_up,
                  size: 22,
                  color: isPlaying ? AppColors.error : AppColors.deepRust,
                ),
              ),
            ),
          ),

          // Bottom Info & Action
          Positioned(
            bottom: 14,
            left: 14,
            right: 14,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'JAIPUR POTTERY • CRAFT ID #4829',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                          color: AppColors.warmSand.withValues(alpha: 0.95),
                        ),
                      ),
                      const SizedBox(height: 2),
                      const Text(
                        'Handcrafted Terracotta Diya',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.surfaceWhite,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    context.push('/ai-studio');
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.photo_camera, size: 14, color: AppColors.surfaceWhite),
                        SizedBox(width: 4),
                        Text(
                          'Change Photo',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: AppColors.surfaceWhite,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
