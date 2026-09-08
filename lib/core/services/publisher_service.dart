import 'package:flutter_riverpod/flutter_riverpod.dart';

/// ONDC Protocol Adapter & Multi-Marketplace Publisher Service Interface
abstract class PublisherService {
  Future<bool> publishToONDC(String productId);
  Future<bool> publishToGeM(String productId);
  Future<bool> publishToAmazon(String productId);
  Future<bool> publishToFlipkart(String productId);
}

class MockPublisherService implements PublisherService {
  @override
  Future<bool> publishToONDC(String productId) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true;
  }

  @override
  Future<bool> publishToGeM(String productId) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true;
  }

  @override
  Future<bool> publishToAmazon(String productId) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true;
  }

  @override
  Future<bool> publishToFlipkart(String productId) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return true;
  }
}

final publisherServiceProvider = Provider<PublisherService>((ref) {
  return MockPublisherService();
});
