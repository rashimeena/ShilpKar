import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

/// Voice Assistant Banner inspired by Homescreen's "Bolke List Karo" card.
class CatalogVoiceBanner extends StatelessWidget {
  final VoidCallback? onTapMic;

  const CatalogVoiceBanner({super.key, this.onTapMic});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF521C0E), // Deep dark rust
            Color(0xFF3B1208), // Dark maroon
          ],
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepRust.withValues(alpha: 0.22),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Glowing Mic Icon Circle
          GestureDetector(
            onTap: onTapMic,
            child: Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: AppColors.warmTerracotta,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: AppColors.warmTerracotta.withValues(alpha: 0.45),
                    blurRadius: 14,
                    spreadRadius: 2,
                  ),
                ],
              ),
              child: const Icon(
                Icons.mic,
                color: AppColors.surfaceWhite,
                size: 28,
              ),
            ),
          ),
          const SizedBox(width: 14),

          // Title & Subtitle
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Bolke Edit Karein',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: AppColors.warmSand,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Tap mic to update title, category, or description via voice',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.warmCream.withValues(alpha: 0.85),
                    height: 1.25,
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

