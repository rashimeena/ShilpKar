import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/smart_pricing_provider.dart';

class PricingVoiceSheet extends ConsumerStatefulWidget {
  const PricingVoiceSheet({super.key});

  @override
  ConsumerState<PricingVoiceSheet> createState() => _PricingVoiceSheetState();
}

class _PricingVoiceSheetState extends ConsumerState<PricingVoiceSheet>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(smartPricingProvider.notifier);

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            blurRadius: 24,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag Handle Top Line
          Container(
            width: 48,
            height: 5,
            decoration: BoxDecoration(
              color: AppColors.warmSand,
              borderRadius: BorderRadius.circular(10),
            ),
          ),

          const SizedBox(height: 16),

          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.mic, size: 28, color: AppColors.deepRust),
                  SizedBox(width: 8),
                  Text(
                    'बोलिए / Speak Now',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.deepBronze,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () => notifier.closeVoiceOverlay(),
                icon: Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.warmCream,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.close, size: 18, color: AppColors.deepBronze),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'उदा: “मेरी कीमत 880 रुपये रखो” / “Set price to 880 rupees”',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ),

          const SizedBox(height: 20),

          // Pulsing Waveform Visual Box
          Container(
            height: 68,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.warmCream,
              borderRadius: BorderRadius.circular(16),
            ),
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                final value = _animationController.value;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    _buildWaveBar(height: 24 + (12 * value), color: AppColors.deepRust),
                    _buildWaveBar(height: 36 - (16 * value), color: AppColors.warmTerracotta),
                    _buildWaveBar(height: 48 + (10 * value), color: AppColors.deepBronze),
                    _buildWaveBar(height: 30 + (18 * value), color: AppColors.terracottaAmber),
                    _buildWaveBar(height: 52 - (20 * value), color: AppColors.deepRust),
                    _buildWaveBar(height: 20 + (14 * value), color: AppColors.warmTerracotta),
                    _buildWaveBar(height: 40 - (10 * value), color: AppColors.deepBronze),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: 20),

          // Confirm Apply Button
          GestureDetector(
            onTap: () {
              notifier.setCustomPrice(880.0);
            },
            child: Container(
              width: double.infinity,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.deepBronze,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.deepBronze.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.done, color: AppColors.surfaceWhite, size: 22),
                  SizedBox(width: 8),
                  Text(
                    'लागू करें / Apply Custom Price (₹880)',
                    style: TextStyle(
                      fontSize: 15,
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
    );
  }

  Widget _buildWaveBar({required double height, required Color color}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3.5),
      width: 6,
      height: height.clamp(12.0, 56.0),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }
}
