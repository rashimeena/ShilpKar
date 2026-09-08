class CatalogItem {
  final String id;
  final String title;
  final String story;
  final double price;
  final List<String> bulletPoints;
  final Map<String, bool> marketplaceListings;

  CatalogItem({
    required this.id,
    required this.title,
    required this.story,
    required this.price,
    required this.bulletPoints,
    required this.marketplaceListings,
  });
}
