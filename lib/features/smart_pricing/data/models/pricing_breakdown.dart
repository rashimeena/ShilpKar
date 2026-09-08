class PricingBreakdown {
  final double materialCost;
  final double marketplaceFees;
  final double profitMargin;
  final double suggestedPrice;
  final double competitorAveragePrice;
  final double demandIncreasePercentage;
  final String voiceAdviceText;

  PricingBreakdown({
    required this.materialCost,
    required this.marketplaceFees,
    required this.profitMargin,
    required this.suggestedPrice,
    required this.competitorAveragePrice,
    required this.demandIncreasePercentage,
    required this.voiceAdviceText,
  });
}
