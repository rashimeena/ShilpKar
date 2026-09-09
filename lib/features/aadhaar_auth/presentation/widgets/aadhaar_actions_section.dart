import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import '../providers/aadhaar_provider.dart';

/// Mic audio dialogue, Verification Badges, and "Verify Karein" CTA Action.
class AadhaarActionsSection extends ConsumerWidget {
  const AadhaarActionsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(aadhaarAuthProvider);
    final l10n = context.l10n;

    return Column(
      children: [
        // ── 1. Mic & Audio Guidance Dialogue Box ──
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFF521C0E), // Deep dark rust
                Color(0xFF3B1208), // Dark maroon
              ],
            ),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepRust.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Glowing mic icon circle
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: AppColors.warmTerracotta,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.warmTerracotta.withValues(alpha: 0.5),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.mic,
                  color: AppColors.surfaceWhite,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),

              // Dialogue Text
              Expanded(
                child: Text(
                  l10n.aadhaarVoiceDialogue,
                  style: TextStyle(
                    fontSize: 11.5,
                    fontStyle: FontStyle.italic,
                    color: AppColors.warmCream.withValues(alpha: 0.95),
                    height: 1.35,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // ── 2. Badges Row ──
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Badge 1: Verified Artisan
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.warmSand,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.verified, size: 16, color: AppColors.forestGreen),
                  const SizedBox(width: 6),
                  Text(
                    l10n.aadhaarBadgeVerified,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.deepRust,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),

            // Badge 2: Govt Scheme Eligible
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.surfaceWhite,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: AppColors.warmSand,
                  width: 1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.account_balance_rounded, size: 16, color: Color(0xFFD97706)),
                  const SizedBox(width: 6),
                  Text(
                    l10n.aadhaarBadgeGovtScheme,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: AppColors.deepRust,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),

        // ── 3. Primary Action Button ("Verify Karein 🛡️") ──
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
            onPressed: state.isLoading
                ? null
                : () async {
                    final success = await ref.read(aadhaarAuthProvider.notifier).verifyIdentity();
                    if (success && context.mounted) {
                      context.push('/verification-success');
                    }
                  },
            child: state.isLoading
                ? Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.surfaceWhite),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        l10n.aadhaarVerifying,
                        style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                      ),
                    ],
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        l10n.aadhaarVerifyCta,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          color: AppColors.surfaceWhite,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.shield_outlined, size: 22, color: AppColors.surfaceWhite),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 10),

        // ── 4. Encryption Security Footnote ──
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.lock_rounded, size: 12, color: AppColors.deepBronze),
            const SizedBox(width: 4),
            Text(
              l10n.aadhaarSecureFootnote,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w500,
                color: AppColors.deepBronze.withValues(alpha: 0.8),
              ),
            ),
            const SizedBox(width: 4),
            const Icon(Icons.lock_rounded, size: 12, color: AppColors.deepBronze),
          ],
        ),
      ],
    );
  }
}

