import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/aadhaar_provider.dart';

class AadhaarInputCard extends ConsumerStatefulWidget {
  const AadhaarInputCard({super.key});

  @override
  ConsumerState<AadhaarInputCard> createState() => _AadhaarInputCardState();
}

class _AadhaarInputCardState extends ConsumerState<AadhaarInputCard> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(aadhaarAuthProvider);
    if (_controller.text != state.aadhaarNumber && state.aadhaarNumber.isNotEmpty) {
      _controller.text = state.aadhaarNumber;
    }

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Enter Your ID Details',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
              ),
              Icon(Icons.badge, color: AppColors.deepRust, size: 22),
            ],
          ),
          const SizedBox(height: 2),
          const Text(
            'Enter your official identification details to continue.',
            style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 14),

          // Label
          const Row(
            children: [
              Icon(Icons.credit_card, size: 16, color: AppColors.deepRust),
              SizedBox(width: 6),
              Text(
                'Aadhaar / Government ID Number',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.deepBronze),
              ),
            ],
          ),
          const SizedBox(height: 8),

          // Input field with Edit button
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: AppColors.surfaceSubtle),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 4,
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    keyboardType: TextInputType.number,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: AppColors.deepBronze),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      hintText: '12 Digits Aadhaar Number',
                    ),
                    onChanged: (val) {
                      ref.read(aadhaarAuthProvider.notifier).setAadhaarNumber(val);
                    },
                  ),
                ),
                TextButton(
                  style: TextButton.styleFrom(
                    backgroundColor: AppColors.surfaceSubtle,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                  onPressed: () {
                    _controller.clear();
                    ref.read(aadhaarAuthProvider.notifier).setAadhaarNumber('');
                  },
                  child: const Text('Edit', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Voice speak ID strip
          InkWell(
            onTap: () {
              ref.read(aadhaarAuthProvider.notifier).toggleVoiceInput();
            },
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: const BoxDecoration(
                          color: AppColors.deepRust,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.mic, color: AppColors.surfaceWhite, size: 18),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        state.isListeningVoice ? 'Listening...' : 'Speak ID Number',
                        style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                      ),
                    ],
                  ),
                  const Row(
                    children: [
                      Icon(Icons.volume_up, size: 16, color: AppColors.deepRust),
                      SizedBox(width: 4),
                      Text(
                        'Tap to speak',
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepRust),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Security Footnote
          const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.lock_outline, size: 14, color: AppColors.deepRust),
              SizedBox(width: 4),
              Text(
                'Your information is securely handled and encrypted',
                style: TextStyle(fontSize: 11, color: AppColors.textSecondary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
