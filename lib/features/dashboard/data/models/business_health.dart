class BusinessHealth {
  final int totalOrders;
  final double monthlyEarnings;
  final int activeListings;
  final Map<String, bool> marketplaceSyncStatus;

  BusinessHealth({
    required this.totalOrders,
    required this.monthlyEarnings,
    required this.activeListings,
    required this.marketplaceSyncStatus,
  });
}
