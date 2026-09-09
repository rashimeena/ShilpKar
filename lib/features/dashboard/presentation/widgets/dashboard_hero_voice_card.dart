import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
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
        borderRadius: BorderRadius.circular(20),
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
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Mic button — large centered
                    GestureDetector(
                      onTap: () {
                        ref.read(dashboardProvider.notifier).toggleVoiceRecording();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 300),
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(
                          color: isRecording ? AppColors.error : AppColors.warmTerracotta,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: (isRecording ? AppColors.error : AppColors.warmTerracotta)
                                  .withValues(alpha: 0.45),
                              blurRadius: 20,
                              spreadRadius: 4,
                            ),
                          ],
                        ),
                        child: Icon(
                          isRecording ? Icons.stop : Icons.mic,
                          color: AppColors.surfaceWhite,
                          size: 34,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Bold title
                    Text(
                      isRecording ? 'सुन रहा हूँ...' : 'Bolke List Karo',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w800,
                        color: AppColors.warmSand,
                        letterSpacing: 0.3,
                      ),
                    ),
                    const SizedBox(height: 6),

                    // Subtitle
                    Text(
                      isRecording
                          ? 'Listening... please speak'
                          : 'बोलके लिस्ट करो • Tap or say to list your product via voice',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: AppColors.warmCream.withValues(alpha: 0.85),
                        fontWeight: FontWeight.w400,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Waveform indicator shown only while recording
                    if (isRecording) _WaveformRow(),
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

