import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/ai_studio_provider.dart';

class AiStudioBeforeAfterSlider extends ConsumerWidget {
  const AiStudioBeforeAfterSlider({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(aiStudioProvider);
    final sliderVal = state.sliderValue;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: AspectRatio(
          aspectRatio: 1.0,
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;
              final splitX = width * sliderVal;

              return GestureDetector(
                onPanUpdate: (details) {
                  final newPos = details.localPosition.dx / width;
                  ref.read(aiStudioProvider.notifier).setSliderValue(newPos);
                },
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Right Base Layer: After (AI Enhanced Image)
                    Image.network(
                      state.afterImagePath,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: AppColors.warmCream,
                        child: const Center(
                          child: Icon(Icons.auto_fix_high, size: 64, color: AppColors.deepRust),
                        ),
                      ),
                    ),

                    // Left Layer Clipped: Before (Original Raw Photo)
                    ClipRect(
                      clipper: _SliderClipper(splitX),
                      child: Image.network(
                        state.beforeImagePath,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) => Container(
                          color: AppColors.warmSand,
                          child: const Center(
                            child: Icon(Icons.camera_alt, size: 64, color: AppColors.deepBronze),
                          ),
                        ),
                      ),
                    ),

                    // Vertical Slider Line & Center Handle
                    Positioned(
                      left: splitX - 1.5,
                      top: 0,
                      bottom: 0,
                      child: Container(
                        width: 3,
                        color: AppColors.surfaceWhite,
                        child: Center(
                          child: Container(
                            width: 36,
                            height: 36,
                            decoration: const BoxDecoration(
                              color: AppColors.surfaceWhite,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(color: Colors.black26, blurRadius: 8),
                              ],
                            ),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.chevron_left, size: 16, color: AppColors.deepBronze),
                                Icon(Icons.chevron_right, size: 16, color: AppColors.deepBronze),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Top-Left Badge: Before
                    Positioned(
                      top: 12,
                      left: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.75),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.circle, size: 6, color: AppColors.surfaceSubtle),
                            SizedBox(width: 4),
                            Text(
                              'Before (Original Photo)',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.surfaceWhite),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Top-Right Badge: After
                    Positioned(
                      top: 12,
                      right: 12,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.deepRust.withValues(alpha: 0.85),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: const Row(
                          children: [
                            Icon(Icons.stars, size: 12, color: AppColors.warmSand),
                            SizedBox(width: 4),
                            Text(
                              'After (AI Enhanced)',
                              style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.surfaceWhite),
                            ),
                          ],
                        ),
                      ),
                    ),

                    // Bottom-Center Overlay: Drag to Inspect
                    Positioned(
                      bottom: 12,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.7),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.touch_app, size: 14, color: AppColors.surfaceWhite),
                              SizedBox(width: 6),
                              Text(
                                'Drag to inspect',
                                style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.surfaceWhite),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class _SliderClipper extends CustomClipper<Rect> {
  final double splitX;
  _SliderClipper(this.splitX);

  @override
  Rect getClip(Size size) {
    return Rect.fromLTRB(0, 0, splitX, size.height);
  }

  @override
  bool shouldReclip(covariant _SliderClipper oldClipper) {
    return oldClipper.splitX != splitX;
  }
}
