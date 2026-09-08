import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/features/dashboard/data/models/business_health.dart';

final dashboardProvider = Provider<BusinessHealth>((ref) {
  return BusinessHealth(
    totalOrders: 42,
    monthlyEarnings: 18450.0,
    activeListings: 12,
    marketplaceSyncStatus: {
      'ONDC DigiHaat': true,
      'GeM': true,
      'Amazon Karigar': true,
      'Flipkart Samarth': false,
    },
  );
});
