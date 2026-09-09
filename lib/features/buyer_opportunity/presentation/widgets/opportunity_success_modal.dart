import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/buyer_opportunity_provider.dart';

class OpportunitySuccessModal extends ConsumerWidget {
  const OpportunitySuccessModal({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notifier = ref.read(buyerOpportunityProvider.notifier);

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.deepBronze,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.warmSand,
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.done_all, color: AppColors.deepBronze, size: 24),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Quote Sent Successfully!',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.surfaceWhite,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Buyer will respond within 4 hours',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.surfaceWhite.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: () => notifier.dismissToast(),
            icon: const Icon(Icons.close, color: AppColors.surfaceWhite, size: 20),
          ),
        ],
      ),
    );
  }
}
