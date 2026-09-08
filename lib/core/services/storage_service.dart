import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Hive / Local Database offline-first storage service interface
abstract class StorageService {
  Future<void> save(String key, dynamic value);
  Future<dynamic> get(String key);
  Future<void> delete(String key);
}

class MockStorageService implements StorageService {
  final Map<String, dynamic> _memoryDb = {};

  @override
  Future<void> save(String key, dynamic value) async {
    _memoryDb[key] = value;
  }

  @override
  Future<dynamic> get(String key) async {
    return _memoryDb[key];
  }

  @override
  Future<void> delete(String key) async {
    _memoryDb.remove(key);
  }
}

final storageServiceProvider = Provider<StorageService>((ref) {
  return MockStorageService();
});
