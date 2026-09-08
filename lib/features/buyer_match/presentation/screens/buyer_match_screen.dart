import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/shared/widgets/custom_card.dart';
import 'package:shilpkar/shared/widgets/warli_header.dart';
import '../providers/buyer_match_provider.dart';

/// Screen 9: Buyer Match (India heatmap, Top matches with Chat / Negotiate)
class BuyerMatchScreen extends ConsumerWidget {
  const BuyerMatchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final matches = ref.watch(buyerMatchProvider);

    return Scaffold(
      body: Column(
        children: [
          const WarliHeader(
            title: 'B2B Mandi Connection',
            subtitle: 'Direct B2B Buyer Matching via Qdrant Vector DB',
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: matches.length,
              itemBuilder: (context, index) {
                final m = matches[index];
                return CustomCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(m.buyerName, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          Chip(
                            label: Text('${m.matchPercentage.toInt()}% Match'),
                            backgroundColor: AppColors.forestGreen.withValues(alpha: 0.15),
                            labelStyle: const TextStyle(color: AppColors.forestGreen, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text('${m.city} • Requires ${m.requiredQuantity} units of ${m.productRequested}'),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.chat_bubble_outline),
                              label: const Text('Chat / Connect'),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
