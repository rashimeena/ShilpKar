import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/utils/currency_formatter.dart';
import '../providers/buyer_opportunity_provider.dart';

class OpportunityActionButtons extends ConsumerWidget {
  const OpportunityActionButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(buyerOpportunityProvider);
    final notifier = ref.read(buyerOpportunityProvider.notifier);

    final isSending = state.isSendingQuote;
    final isSent = state.isQuoteSent;
    final totalDeal = state.totalDealValue;

    return Column(
      children: [
        // Primary Big Send Quote Button
        GestureDetector(
          onTap: isSending || isSent ? null : () => notifier.sendQuote(),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              color: isSent ? AppColors.deepBronze : AppColors.warmTerracotta,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: (isSent ? AppColors.deepBronze : AppColors.warmTerracotta)
                      .withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                if (isSending) ...[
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
                    'Sending Quote...',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.surfaceWhite,
                    ),
                  ),
                ] else if (isSent) ...[
                  const Icon(Icons.check_circle, color: AppColors.surfaceWhite, size: 24),
                  const SizedBox(width: 8),
                  const Text(
                    'Quote Sent Successfully! ✓',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.surfaceWhite,
                    ),
                  ),
                ] else ...[
                  Text(
                    'Send Quote ${CurrencyFormatter.formatRupee(totalDeal)}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.surfaceWhite,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.rocket_launch, color: AppColors.surfaceWhite, size: 22),
                ],
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Secondary Voice Advice Button
        Container(
          width: double.infinity,
          height: 50,
          decoration: BoxDecoration(
            color: AppColors.surfaceSubtle,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.5)),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.mic, color: AppColors.deepRust, size: 20),
              SizedBox(width: 8),
              Text(
                'Ask Shilpkaar AI for Advice',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepBronze,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 12),

        // Safe Escrow Footer Note
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.security, size: 16, color: AppColors.deepRust),
            SizedBox(width: 6),
            Text(
              'Payment is guaranteed in escrow upon dispatch.',
              style: TextStyle(
                fontSize: 12,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
