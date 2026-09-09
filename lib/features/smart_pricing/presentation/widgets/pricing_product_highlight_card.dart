import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import 'package:shilpkar/core/utils/currency_formatter.dart';
import '../providers/smart_pricing_provider.dart';

class PricingProductHighlightCard extends ConsumerWidget {
  const PricingProductHighlightCard({super.key});

  static const String potImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuCpPHMO-o0vaDUvxw4AADNMDmOW9loDJfVcoUx7O1i6R4tfc-vQhgGE5QqiD_excVcSAIL_3_S45IvgM0MdoRZz5BKp6GUD28RmiBP6ao2yS_QAkiyn5LnEyYo53kjyc-mr2y4uaMXgQ2yGuZ5XIM2JdkpfvjeoNwAGYgGR9L5hiLAl3qHgKNWfGi29KB7JLBZeY8IHmU-87t6U2VJOwUfg5on5S2q7da828RFVz3JJ1rGNtnpCWvlU';

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(smartPricingProvider);
    final activePrice = state.activePrice;
    final l10n = context.l10n;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Product header info row
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  potImageUrl,
                  width: 64,
                  height: 64,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 64,
                    height: 64,
                    color: AppColors.warmSand,
                    child: const Icon(Icons.inventory_2, color: AppColors.deepRust),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.pricingProductLabel,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.0,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.pricingProductTitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepBronze,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.pricingProductCategory,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Inner Price & Demand Highlight Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.warmCream,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.5)),
            ),
            child: Column(
              children: [
                // 🔥 HIGH FESTIVAL DEMAND badge
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppColors.deepRust,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.deepRust.withValues(alpha: 0.25),
                        blurRadius: 4,
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.local_fire_department, size: 16, color: AppColors.surfaceWhite),
                      const SizedBox(width: 4),
                      Text(
                        l10n.pricingHighFestivalDemand,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                          color: AppColors.surfaceWhite,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),

                // Main Price Display
                Text(
                  CurrencyFormatter.formatRupee(activePrice),
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.w900,
                    color: AppColors.deepBronze,
                    letterSpacing: -1,
                  ),
                ),
                Text(
                  l10n.pricingPerPiece,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 12),

                // Fair price verification indicator
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.verified, size: 18, color: AppColors.deepBronze),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        l10n.pricingFairPriceCertified,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.deepBronze,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
