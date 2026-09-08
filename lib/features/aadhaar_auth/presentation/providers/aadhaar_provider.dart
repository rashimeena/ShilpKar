import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/features/aadhaar_auth/data/models/artisan_profile.dart';

class AadhaarAuthState {
  final bool isLoading;
  final bool isLivenessPassed;
  final ArtisanProfile? profile;
  final String? errorMessage;

  AadhaarAuthState({
    this.isLoading = false,
    this.isLivenessPassed = false,
    this.profile,
    this.errorMessage,
  });
}

class AadhaarAuthNotifier extends StateNotifier<AadhaarAuthState> {
  AadhaarAuthNotifier() : super(AadhaarAuthState());

  Future<void> verifyAadhaarOtp(String aadhaarNumber, String otp) async {
    state = AadhaarAuthState(isLoading: true);
    await Future.delayed(const Duration(seconds: 1));
    state = AadhaarAuthState(
      isLoading: false,
      isLivenessPassed: true,
      profile: ArtisanProfile(
        id: 'artisan_123',
        name: 'Ramkishore Prajapati',
        aadhaarHash: 'XXXX-XXXX-8921',
        isVerified: true,
        eligibleGovtSchemes: ['PM Vishwakarma Yojana', 'Mudra Artisan Credit'],
      ),
    );
  }
}

final aadhaarAuthProvider = StateNotifierProvider<AadhaarAuthNotifier, AadhaarAuthState>((ref) {
  return AadhaarAuthNotifier();
});
