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
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: AppColors.deepRust.withValues(alpha: 0.12),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Background Image
            AspectRatio(
              aspectRatio: 16 / 10,
              child: Image.network(
                productImageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppColors.deepRust,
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
                      Colors.black.withValues(alpha: 0.15),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.8),
                    ],
                    stops: const [0.0, 0.45, 1.0],
                  ),
                ),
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
                  width: 38,
                  height: 38,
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
                    size: 20,
                    color: isPlaying ? AppColors.error : AppColors.deepRust,
                  ),
                ),
              ),
            ),

            // Bottom Info Row (Title, Price & Change Photo action)
            Positioned(
              bottom: 12,
              left: 14,
              right: 14,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            color: AppColors.surfaceWhite,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Terracotta Pottery • In Stock',
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                            color: AppColors.warmSand,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 8),

                  // Change Photo Button
                  GestureDetector(
                    onTap: () {
                      context.push('/ai-studio');
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white.withValues(alpha: 0.35)),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.photo_camera_outlined, size: 14, color: AppColors.surfaceWhite),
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
      ),
    );
  }
}

