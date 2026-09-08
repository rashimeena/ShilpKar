import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Custom in-app camera service with auto-shadow detection and studio grid
abstract class CameraService {
  Future<String?> captureProductImage();
}

class MockCameraService implements CameraService {
  @override
  Future<String?> captureProductImage() async {
    await Future.delayed(const Duration(milliseconds: 800));
    return 'assets/sample_diya.jpg';
  }
}

final cameraServiceProvider = Provider<CameraService>((ref) {
  return MockCameraService();
});
