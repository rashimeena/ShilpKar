import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/product_details_provider.dart';

class ProductDualActionDock extends ConsumerWidget {
  const ProductDualActionDock({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(productDetailsProvider);
    final notifier = ref.read(productDetailsProvider.notifier);

    final isSyncing = state.isSyncing;
    final isSuccess = state.isSyncedSuccess;

    return Column(
      children: [
        // Primary Big Sync Button
        GestureDetector(
          onTap: isSyncing ? null : () => notifier.syncAllMarketplaces(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              color: isSuccess ? AppColors.deepBronze : AppColors.warmTerracotta,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: (isSuccess ? AppColors.deepBronze : AppColors.warmTerracotta)
                      .withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isSyncing) ...[
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2.5,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.surfaceWhite),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Syncing Feeds...',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.surfaceWhite,
                    ),
                  ),
                ] else if (isSuccess) ...[
                  const Icon(Icons.check_circle, color: AppColors.surfaceWhite, size: 24),
                  const SizedBox(width: 8),
                  const Text(
                    '✓ All Marketplaces Synced!',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.surfaceWhite,
                    ),
                  ),
                ] else ...[
                  const Icon(Icons.sync, color: AppColors.surfaceWhite, size: 24),
                  const SizedBox(width: 8),
                  const Text(
                    'Sync All Marketplaces',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.surfaceWhite,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Secondary Mic Action Bar Row
        Row(
          children: [
            Expanded(
              child: Container(
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.5)),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.mic, color: AppColors.deepRust, size: 20),
                    SizedBox(width: 8),
                    Text(
                      'Edit Listing by Voice',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepBronze,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                color: AppColors.deepBronze,
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.record_voice_over, color: AppColors.surfaceWhite, size: 22),
            ),
          ],
        ),
      ],
    );
  }
}
