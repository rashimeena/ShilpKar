import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/utils/currency_formatter.dart';
import '../providers/product_details_provider.dart';

class ProductSpotlightBanner extends ConsumerWidget {
  const ProductSpotlightBanner({super.key});

  static const String lampImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCO4puIrtJJbkDqdgxw_4pVqE5ykSgiMBX6lCXfcTMFTPI4n4eFKT31pzYw9mF-Q86hKbTu3jItFm6ULGLoZV7IyhwtYO7HTXVxhpgkEDHpCXuOMSCSr-0ob0btPMNRGCWGnd43VdPuImSiaQ0xCZlMARFUNypp2gm2LCpPMuD6EOxH3nCny_6ke5U5evKV7ISWEyxPWqH9gjSqV2jI2TpYfeHeXkSD4LL-suMozm5QpUAXUbdRdYkG';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(productDetailsProvider);
    final isPlaying = state.isAudioPlaying;
    final price = state.price;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceWhite,
          boxShadow: [
            BoxShadow(
              color: AppColors.deepBronze.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Stack(
          children: [
            // Image
            AspectRatio(
              aspectRatio: 4 / 3,
              child: Image.network(
                lampImageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppColors.deepBronze,
                  child: const Center(
                    child: Icon(Icons.light, size: 48, color: AppColors.warmSand),
                  ),
                ),
              ),
            ),

            // Gradient Overlay
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.75),
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.3),
                    ],
                    stops: const [0.0, 0.5, 1.0],
                  ),
                ),
              ),
            ),

            // Top Left Active Status Badge
            Positioned(
              top: 12,
              left: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: AppColors.deepBronze.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.circle, size: 8, color: AppColors.warmSand),
                    SizedBox(width: 6),
                    Text(
                      'Active & Listed • In Stock',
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

            // Top Right Quick Action Buttons
            Positioned(
              top: 12,
              right: 12,
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite.withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.share, size: 18, color: AppColors.deepBronze),
                  ),
                  const SizedBox(width: 8),
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceWhite.withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.edit, size: 18, color: AppColors.deepBronze),
                  ),
                ],
              ),
            ),

            // Bottom Overlay Price & Listen Pill
            Positioned(
              bottom: 14,
              left: 14,
              right: 14,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'SELLING PRICE',
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.8,
                          color: AppColors.warmSand,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        CurrencyFormatter.formatRupee(price),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w900,
                          color: AppColors.surfaceWhite,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),
                  GestureDetector(
                    onTap: () {
                      ref.read(productDetailsProvider.notifier).toggleAudioPlayback();
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: isPlaying ? AppColors.error : AppColors.warmTerracotta,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.warmTerracotta.withValues(alpha: 0.3),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isPlaying ? Icons.pause : Icons.volume_up,
                            size: 18,
                            color: AppColors.surfaceWhite,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            isPlaying ? 'Pause' : 'Listen',
                            style: const TextStyle(
                              fontSize: 12,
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
