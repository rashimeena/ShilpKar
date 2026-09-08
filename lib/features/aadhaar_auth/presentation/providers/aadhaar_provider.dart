import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/features/aadhaar_auth/data/models/artisan_profile.dart';

class AadhaarAuthState {
  final bool isLoading;
  final bool isVerified;
  final bool isListeningVoice;
  final String aadhaarNumber;
  final ArtisanProfile? profile;
  final String? errorMessage;

  AadhaarAuthState({
    this.isLoading = false,
    this.isVerified = false,
    this.isListeningVoice = false,
    this.aadhaarNumber = '•••• •••• 1234',
    this.profile,
    this.errorMessage,
  });

  AadhaarAuthState copyWith({
    bool? isLoading,
    bool? isVerified,
    bool? isListeningVoice,
    String? aadhaarNumber,
    ArtisanProfile? profile,
    String? errorMessage,
  }) {
    return AadhaarAuthState(
      isLoading: isLoading ?? this.isLoading,
      isVerified: isVerified ?? this.isVerified,
      isListeningVoice: isListeningVoice ?? this.isListeningVoice,
      aadhaarNumber: aadhaarNumber ?? this.aadhaarNumber,
      profile: profile ?? this.profile,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class AadhaarAuthNotifier extends StateNotifier<AadhaarAuthState> {
  AadhaarAuthNotifier() : super(AadhaarAuthState());

  void setAadhaarNumber(String number) {
    state = state.copyWith(aadhaarNumber: number);
  }

  void toggleVoiceInput() {
    state = state.copyWith(
      isListeningVoice: !state.isListeningVoice,
      aadhaarNumber: state.isListeningVoice ? state.aadhaarNumber : '9876 5432 1234',
    );
  }

  Future<bool> verifyIdentity() async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(const Duration(milliseconds: 1200));
    state = state.copyWith(
      isLoading: false,
      isVerified: true,
      profile: ArtisanProfile(
        id: 'artisan_123',
        name: 'Ramkishore Prajapati',
        aadhaarHash: 'XXXX-XXXX-1234',
        isVerified: true,
        eligibleGovtSchemes: ['PM Vishwakarma Yojana', 'Mudra Artisan Credit'],
      ),
    );
    return true;
  }
}

final aadhaarAuthProvider = StateNotifierProvider<AadhaarAuthNotifier, AadhaarAuthState>((ref) {
  return AadhaarAuthNotifier();
});
