import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/features/buyer_match/data/models/buyer_match_deal.dart';

final buyerMatchProvider = Provider<List<BuyerMatchDeal>>((ref) {
  return [
    BuyerMatchDeal(
      buyerName: 'Crafts of Bharat',
      city: 'Delhi',
      requiredQuantity: 200,
      matchPercentage: 92.0,
      productRequested: 'Meenakari Clay Diya Sets',
    ),
    BuyerMatchDeal(
      buyerName: 'Heritage Huts Emporium',
      city: 'Mumbai',
      requiredQuantity: 500,
      matchPercentage: 88.0,
      productRequested: 'Terracotta Festive Kalash',
    ),
  ];
});
