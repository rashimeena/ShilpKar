import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import '../providers/aadhaar_provider.dart';

/// Aadhaar Number & 6-Digit OTP Input Card matching the reference design.
class AadhaarInputCard extends ConsumerStatefulWidget {
  const AadhaarInputCard({super.key});

  @override
  ConsumerState<AadhaarInputCard> createState() => _AadhaarInputCardState();
}

class _AadhaarInputCardState extends ConsumerState<AadhaarInputCard> {
  late TextEditingController _aadhaarController;
  final List<TextEditingController> _otpControllers = List.generate(6, (_) => TextEditingController());
  final List<FocusNode> _otpFocusNodes = List.generate(6, (_) => FocusNode());

  @override
  void initState() {
    super.initState();
    _aadhaarController = TextEditingController();
    // Keep OTP boxes clean and empty by default
    for (int i = 0; i < 6; i++) {
      _otpControllers[i].text = '';
    }
  }

  @override
  void dispose() {
    _aadhaarController.dispose();
    for (var c in _otpControllers) {
      c.dispose();
    }
    for (var f in _otpFocusNodes) {
      f.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(aadhaarAuthProvider);
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── 1. Aadhaar Number Field ──
        Row(
          children: [
            const Icon(Icons.shield_outlined, size: 18, color: AppColors.deepRust),
            const SizedBox(width: 6),
            Text(
              l10n.aadhaarNumberLabel,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w700,
                color: AppColors.deepRust,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),

        // Input Box
        Container(
          height: 52,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.warmCream,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: AppColors.deepRust.withValues(alpha: 0.35),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepRust.withValues(alpha: 0.04),
                blurRadius: 6,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _aadhaarController,
                  keyboardType: TextInputType.number,
                  maxLength: 12,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(12),
                  ],
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.8,
                    color: AppColors.deepRust,
                  ),
                  decoration: InputDecoration(
                    counterText: '',
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    disabledBorder: InputBorder.none,
                    errorBorder: InputBorder.none,
                    contentPadding: EdgeInsets.zero,
                    hintText: l10n.aadhaarNumberHint,
                    hintStyle: TextStyle(
                      fontSize: 13.5,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w400,
                      color: AppColors.deepBronze.withValues(alpha: 0.45),
                    ),
                  ),
                  onChanged: (val) {
                    ref.read(aadhaarAuthProvider.notifier).setAadhaarNumber(val);
                    setState(() {});
                  },
                ),
              ),
              if (_aadhaarController.text.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    _aadhaarController.clear();
                    ref.read(aadhaarAuthProvider.notifier).setAadhaarNumber('');
                    setState(() {});
                  },
                  child: const Padding(
                    padding: EdgeInsets.only(right: 6.0),
                    child: Icon(Icons.cancel, size: 18, color: AppColors.textSecondary),
                  ),
                ),
              const Icon(
                Icons.lock_rounded,
                size: 20,
                color: AppColors.warmTerracotta,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // ── 2. OTP Verification Section ──
        Center(
          child: Column(
            children: [
              // Badge Pill
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.deepRust,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Text(
                  l10n.aadhaarOtpVerification,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: AppColors.warmCream,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
              const SizedBox(height: 6),

              // Description
              Text(
                l10n.aadhaarOtpSentMessage,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                  color: AppColors.deepBronze.withValues(alpha: 0.85),
                ),
              ),
              const SizedBox(height: 12),

              // 6 OTP Box Row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (index) {
                  return Container(
                    width: 44,
                    height: 48,
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(
                      color: AppColors.warmCream,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.deepRust.withValues(alpha: 0.4),
                        width: 1.2,
                      ),
                    ),
                    child: Center(
                      child: TextField(
                        controller: _otpControllers[index],
                        focusNode: _otpFocusNodes[index],
                        textAlign: TextAlign.center,
                        keyboardType: TextInputType.number,
                        maxLength: 1,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.deepRust,
                        ),
                        decoration: const InputDecoration(
                          counterText: '',
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          disabledBorder: InputBorder.none,
                          errorBorder: InputBorder.none,
                          contentPadding: EdgeInsets.zero,
                          hintText: '•',
                          hintStyle: TextStyle(
                            color: AppColors.textSecondary,
                            fontSize: 16,
                          ),
                        ),
                        onChanged: (val) {
                          if (val.isNotEmpty && index < 5) {
                            _otpFocusNodes[index + 1].requestFocus();
                          } else if (val.isEmpty && index > 0) {
                            _otpFocusNodes[index - 1].requestFocus();
                          }
                        },
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 8),

              // Resend OTP Timer
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    l10n.aadhaarResendOtpIn,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.deepBronze.withValues(alpha: 0.8),
                    ),
                  ),
                  const Text(
                    '00:27',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      color: AppColors.warmTerracotta,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

