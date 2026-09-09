import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/buyer_match_provider.dart';

class BuyerMatchTitleBanner extends ConsumerWidget {
  const BuyerMatchTitleBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(buyerMatchProvider);
    final isListening = state.isListeningAudio;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppColors.warmSand.withValues(alpha: 0.4),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.storefront, size: 20, color: AppColors.deepBronze),
                ),
                const SizedBox(width: 8),
                const Text(
                  'Market & Buyer Matches',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBronze,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
            GestureDetector(
              onTap: () {
                ref.read(buyerMatchProvider.notifier).toggleAudioListen();
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: isListening ? AppColors.deepRust : AppColors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.deepBronze.withValues(alpha: 0.05),
                      blurRadius: 4,
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    Icon(
                      isListening ? Icons.pause : Icons.volume_up,
                      size: 16,
                      color: isListening ? AppColors.surfaceWhite : AppColors.deepRust,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      isListening ? 'Playing' : 'Listen',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: isListening ? AppColors.surfaceWhite : AppColors.deepBronze,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        const Text(
          'Live buyer opportunities & craft demand',
          style: TextStyle(
            fontSize: 13,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }
}
