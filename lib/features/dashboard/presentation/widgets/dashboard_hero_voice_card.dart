import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import '../providers/dashboard_provider.dart';

/// Hero voice card: "Bolke List Karo" — centered mic button with texture background.
/// Matches the reference homescreen design.
class DashboardHeroVoiceCard extends ConsumerWidget {
  const DashboardHeroVoiceCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);
    final isRecording = state.isVoiceRecording;

    return SizedBox(
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // ── Artisan texture background ──
            Positioned.fill(
              child: Image.asset(
                'assets/images/artisan_texture.jpg',
                fit: BoxFit.cover,
                errorBuilder: (context, error, _) => Container(color: AppColors.deepRust),
              ),
            ),
            // ── Dark overlay to deepen the background ──
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xCC772F1A), // deepRust 80%
                      Color(0xEE3D1A0A), // very dark rust 93%
                    ],
                  ),
                ),
              ),
            ),
            // ── Content ──
            SizedBox(
              width: double.infinity,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Mic button — centered
                    GestureDetector(
                      onTap: () {
                        ref.read(dashboardProvider.notifier).toggleVoiceRecording();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 64,
                        height: 64,
                        decoration: BoxDecoration(
                          color: isRecording ? AppColors.error : AppColors.warmTerracotta,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: (isRecording ? AppColors.error : AppColors.warmTerracotta)
                                  .withValues(alpha: 0.45),
                              blurRadius: 16,
                              spreadRadius: 3,
                            ),
                          ],
                        ),
                        child: Icon(
                          isRecording ? Icons.stop : Icons.mic,
                          color: AppColors.surfaceWhite,
                          size: 30,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Bold title
                    Text(
                      isRecording ? context.l10n.heroVoiceListeningTitle : context.l10n.heroVoiceTitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        color: AppColors.warmSand,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 4),

                    // Subtitle
                    Text(
                      isRecording
                          ? context.l10n.heroVoiceListening
                          : context.l10n.heroVoiceSubtitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.warmCream,
                        fontWeight: FontWeight.w400,
                        height: 1.3,
                      ),
                    ),
                    if (isRecording) ...[
                      const SizedBox(height: 12),
                      _WaveformRow(),
                    ],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Animated-style waveform bars shown while recording.
class _WaveformRow extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(9, (i) {
        final heights = [10.0, 18.0, 26.0, 20.0, 32.0, 20.0, 26.0, 18.0, 10.0];
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: 4,
          height: heights[i],
          decoration: BoxDecoration(
            color: AppColors.warmTerracotta.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(4),
          ),
        );
      }),
    );
  }
}

