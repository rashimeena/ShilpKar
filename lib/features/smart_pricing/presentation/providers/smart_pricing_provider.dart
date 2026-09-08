import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/features/smart_pricing/data/models/pricing_breakdown.dart';

final smartPricingProvider = Provider<PricingBreakdown>((ref) {
  return PricingBreakdown(
    materialCost: 470.0,
    marketplaceFees: 100.0,
    profitMargin: 280.0,
    suggestedPrice: 850.0,
    competitorAveragePrice: 920.0,
    demandIncreasePercentage: 68.0,
    voiceAdviceText: 'Diwali demand badh rahi hai, ₹850 par profit accha rahega',
  );
});
