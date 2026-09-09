import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

class VerificationSuccessActions extends StatefulWidget {
  const VerificationSuccessActions({super.key});

  @override
  State<VerificationSuccessActions> createState() => _VerificationSuccessActionsState();
}

class _VerificationSuccessActionsState extends State<VerificationSuccessActions> {
  bool _isShared = false;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      children: [
        // Primary Action CTA: Continue to Voice Onboarding
        SizedBox(
          width: double.infinity,
          height: 52,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.warmTerracotta,
              foregroundColor: AppColors.surfaceWhite,
              elevation: 4,
              shadowColor: AppColors.warmTerracotta.withValues(alpha: 0.4),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: () {
              context.push('/voice-onboarding');
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  l10n.artisanVoiceSetupCta,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: AppColors.surfaceWhite,
                    letterSpacing: 0.3,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_rounded, size: 22),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),

        // Secondary Action CTA: View Verified Profile
        SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.surfaceSubtle,
              foregroundColor: AppColors.deepBronze,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            onPressed: () {
              context.push('/dashboard');
            },
            icon: const Icon(Icons.visibility_outlined, size: 20, color: AppColors.deepRust),
            label: Text(
              l10n.viewVerifiedProfile,
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 6),

        // Share on WhatsApp Text Button
        TextButton.icon(
          onPressed: () {
            setState(() {
              _isShared = true;
            });
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(l10n.badgeLinkCopiedMessage),
                duration: const Duration(seconds: 2),
                backgroundColor: AppColors.deepRust,
              ),
            );
            Future.delayed(const Duration(seconds: 2), () {
              if (mounted) {
                setState(() {
                  _isShared = false;
                });
              }
            });
          },
          icon: Icon(
            _isShared ? Icons.check : Icons.share,
            size: 16,
            color: AppColors.deepRust,
          ),
          label: Text(
            _isShared ? l10n.badgeLinkCopiedShort : l10n.shareOnWhatsApp,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
              color: AppColors.deepBronze,
            ),
          ),
        ),
      ],
    );
  }
}
