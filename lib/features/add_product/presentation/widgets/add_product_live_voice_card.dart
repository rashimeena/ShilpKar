import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

class AddProductLiveVoiceCard extends ConsumerWidget {
  const AddProductLiveVoiceCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final isHi = Localizations.localeOf(context).languageCode == 'hi';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header with Live Active Badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    width: 10,
                    height: 10,
                    decoration: const BoxDecoration(
                      color: AppColors.deepRust,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    l10n.aiVoiceAssisting,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.deepRust, letterSpacing: 0.5),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(l10n.activeLangBadge, style: const TextStyle(fontSize: 11, color: AppColors.deepBronze, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Glowing Mic & Soundbars Container
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.surfaceSubtle,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: AppColors.deepRust,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.deepRust.withValues(alpha: 0.35),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: const Icon(Icons.mic, color: AppColors.surfaceWhite, size: 32),
                ),
                const SizedBox(height: 12),

                // Soundbar Waveform Visualizer
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(9, (index) {
                    final heights = [10.0, 24.0, 14.0, 32.0, 20.0, 36.0, 16.0, 28.0, 12.0];
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 2.5),
                      width: 4,
                      height: heights[index],
                      decoration: BoxDecoration(
                        color: AppColors.deepRust,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.listeningPleaseSpeak,
                  style: const TextStyle(fontSize: 12, color: AppColors.textSecondary, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Speech Transcript Speech Bubble
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surfaceSubtle,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.format_quote, color: AppColors.deepRust, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.demoVoiceTranscript,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        l10n.demoVoiceNote,
                        style: const TextStyle(fontSize: 12, fontStyle: FontStyle.italic, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Extracted Live Product Tags
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildTag(icon: Icons.sell_outlined, label: l10n.tagItem(isHi ? l10n.itemClayDiya : 'Clay Diya')),
              _buildTag(icon: Icons.straighten, label: l10n.tagSize(isHi ? l10n.sizeSixInch : '6 Inch')),
              _buildTag(icon: Icons.currency_rupee, label: l10n.tagPrice('₹850'), isGold: true),
            ],
          ),
          const SizedBox(height: 16),

          // AI Status Indicators Stepper
          _buildStepRow(
            stepNumber: '1',
            label: l10n.step1Label,
            status: l10n.step1Status,
            isDone: true,
          ),
          const SizedBox(height: 8),
          _buildStepRow(
            stepNumber: '2',
            label: l10n.step2Label,
            status: l10n.step2Status,
            isInProgress: true,
          ),
          const SizedBox(height: 8),
          _buildStepRow(
            stepNumber: '3',
            label: l10n.step3Label,
            status: l10n.step3Status,
            isPending: true,
          ),
        ],
      ),
    );
  }

  Widget _buildTag({required IconData icon, required String label, bool isGold = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isGold ? AppColors.warmSand : AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: AppColors.deepBronze),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(fontSize: 11, fontWeight: isGold ? FontWeight.bold : FontWeight.w600, color: AppColors.deepBronze),
          ),
        ],
      ),
    );
  }

  Widget _buildStepRow({
    required String stepNumber,
    required String label,
    required String status,
    bool isDone = false,
    bool isInProgress = false,
    bool isPending = false,
  }) {
    Color bg = AppColors.surfaceSubtle;
    Color circleBg = AppColors.deepBronze;
    Color circleTextColor = AppColors.surfaceWhite;
    Color textColor = AppColors.deepBronze;

    if (isInProgress) {
      bg = AppColors.terracottaAmber.withValues(alpha: 0.2);
      circleBg = AppColors.deepRust;
      textColor = AppColors.deepRust;
    } else if (isDone) {
      circleBg = AppColors.deepBronze;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: circleBg,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: isDone
                      ? const Icon(Icons.check, size: 14, color: AppColors.surfaceWhite)
                      : Text(stepNumber, style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: circleTextColor)),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                label,
                style: TextStyle(fontSize: 12, fontWeight: isInProgress ? FontWeight.bold : FontWeight.w600, color: textColor),
              ),
            ],
          ),
          Text(
            status,
            style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: textColor),
          ),
        ],
      ),
    );
  }
}
