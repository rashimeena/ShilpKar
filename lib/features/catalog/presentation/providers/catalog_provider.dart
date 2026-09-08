import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/features/catalog/data/models/catalog_item.dart';

final catalogProvider = Provider<List<CatalogItem>>((ref) {
  return [
    CatalogItem(
      id: 'cat_01',
      title: 'Handcrafted Clay Diya Set (6 Pcs)',
      story: 'Handmade by Ramkishore using traditional Mitti Meenakari techniques.',
      price: 850.0,
      bulletPoints: ['100% Eco-friendly Clay', 'GI Tagged Heritage Craft', 'Diwali Festive Edition'],
      marketplaceListings: {'ONDC': true, 'GeM': true, 'Amazon': true},
    ),
    CatalogItem(
      id: 'cat_02',
      title: 'Terracotta Kalash Decor Item',
      story: 'Crafted with organic red soil and baked in traditional bhatti.',
      price: 1250.0,
      bulletPoints: ['Natural Minerals', 'Weather Resistant Finish'],
      marketplaceListings: {'ONDC': true, 'GeM': false, 'Amazon': true},
    ),
  ];
});
