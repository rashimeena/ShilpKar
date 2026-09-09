import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import 'package:shilpkar/core/utils/currency_formatter.dart';
import '../providers/smart_pricing_provider.dart';

class PricingActionButtons extends ConsumerWidget {
  const PricingActionButtons({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(smartPricingProvider);
    final notifier = ref.read(smartPricingProvider.notifier);
    final isAccepted = state.isPriceAccepted;
    final activePrice = state.activePrice;
    final l10n = context.l10n;

    return Column(
      children: [
        // Primary Accept Button
        GestureDetector(
          onTap: () {
            notifier.acceptPrice();
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            width: double.infinity,
            height: 54,
            decoration: BoxDecoration(
              color: isAccepted ? AppColors.deepBronze : AppColors.warmTerracotta,
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: (isAccepted ? AppColors.deepBronze : AppColors.warmTerracotta)
                      .withValues(alpha: 0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  isAccepted ? Icons.verified : Icons.check_circle,
                  color: AppColors.surfaceWhite,
                  size: 24,
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    isAccepted
                        ? l10n.pricingConfirmedButton(CurrencyFormatter.formatRupee(activePrice))
                        : l10n.pricingAcceptButton(CurrencyFormatter.formatRupee(activePrice)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: AppColors.surfaceWhite,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Secondary Voice Custom Price Button
        GestureDetector(
          onTap: () {
            notifier.openVoiceOverlay();
          },
          child: Container(
            width: double.infinity,
            height: 54,
            decoration: BoxDecoration(
              color: AppColors.surfaceSubtle,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.6)),
              boxShadow: [
                BoxShadow(
                  color: AppColors.deepBronze.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  width: 28,
                  height: 28,
                  decoration: const BoxDecoration(
                    color: AppColors.deepRust,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.mic, size: 16, color: AppColors.surfaceWhite),
                ),
                const SizedBox(width: 8),
                Flexible(
                  child: Text(
                    l10n.pricingCustomVoiceButton,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: AppColors.deepBronze,
                    ),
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
