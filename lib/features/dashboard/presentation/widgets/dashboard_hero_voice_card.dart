import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/dashboard_provider.dart';

class DashboardHeroVoiceCard extends ConsumerWidget {
  const DashboardHeroVoiceCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);
    final isRecording = state.isVoiceRecording;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.deepRust,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepRust.withValues(alpha: 0.3),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.deepBronze.withValues(alpha: 0.8),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.graphic_eq, size: 14, color: AppColors.warmSand),
                    SizedBox(width: 4),
                    Text(
                      'VOICE FIRST • EASY LISTING',
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.warmSand, letterSpacing: 0.5),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.circle, size: 6, color: AppColors.warmTerracotta),
                    SizedBox(width: 4),
                    Text(
                      'English Active',
                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: AppColors.warmSand),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            'List by Voice',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.warmSand),
          ),
          const SizedBox(height: 2),
          const Text(
            'Tap or speak to list your product via voice • No typing required',
            style: TextStyle(fontSize: 13, color: AppColors.warmCream),
          ),
          const SizedBox(height: 14),

          // Interactive Voice Launch Bar
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.surfaceWhite.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Row(
                      children: List.generate(4, (index) {
                        return Container(
                          margin: const EdgeInsets.only(right: 3),
                          width: 3,
                          height: (index + 1) * 5.0,
                          decoration: BoxDecoration(
                            color: isRecording ? AppColors.error : AppColors.warmTerracotta,
                            borderRadius: BorderRadius.circular(2),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isRecording ? '"Listening voice note..."' : '"Add new clay diya for ₹850..."',
                      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.warmSand),
                    ),
                  ],
                ),
                GestureDetector(
                  onTap: () {
                    ref.read(dashboardProvider.notifier).toggleVoiceRecording();
                  },
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: isRecording ? AppColors.error : AppColors.warmTerracotta,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.2),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: const Icon(Icons.mic, color: AppColors.surfaceWhite, size: 24),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
