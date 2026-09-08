import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Abstract network client for HTTP/REST microservice calls
abstract class ApiClient {
  Future<Map<String, dynamic>> get(String endpoint, {Map<String, dynamic>? queryParams});
  Future<Map<String, dynamic>> post(String endpoint, {Map<String, dynamic>? body});
}

/// Stub implementation of ApiClient
class MockApiClient implements ApiClient {
  @override
  Future<Map<String, dynamic>> get(String endpoint, {Map<String, dynamic>? queryParams}) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {'status': 'success', 'data': {}};
  }

  @override
  Future<Map<String, dynamic>> post(String endpoint, {Map<String, dynamic>? body}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    return {'status': 'success', 'data': body ?? {}};
  }
}

/// Riverpod provider for ApiClient
final apiClientProvider = Provider<ApiClient>((ref) {
  return MockApiClient();
});
