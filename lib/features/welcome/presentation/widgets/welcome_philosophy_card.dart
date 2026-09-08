import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class WelcomePhilosophyCard extends StatelessWidget {
  const WelcomePhilosophyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(Icons.handshake_outlined, size: 18, color: AppColors.deepBronze),
                  SizedBox(width: 4),
                  Text(
                    'SIMPLE BUSINESS SYSTEM',
                    style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.deepBronze, letterSpacing: 0.5),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.warmSand.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.auto_awesome, size: 12, color: AppColors.deepRust),
                    SizedBox(width: 3),
                    Text(
                      'Voice-First',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: AppColors.deepRust),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // 3-Step Strip
          Row(
            children: [
              // Step 1: Photo
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSubtle,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.photo_camera, size: 22, color: AppColors.deepBronze),
                      SizedBox(height: 4),
                      Text('Photo', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
                      Text('फोटो लें', style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Step 2: Voice (Highlighted Pill)
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                  decoration: BoxDecoration(
                    color: AppColors.deepRust,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.deepRust.withValues(alpha: 0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.mic, size: 22, color: AppColors.warmSand),
                      SizedBox(height: 4),
                      Text('Voice', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.surfaceWhite)),
                      Text('बोलें', style: TextStyle(fontSize: 10, color: AppColors.warmSand)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Step 3: Sell
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSubtle,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Column(
                    children: [
                      Icon(Icons.payments_outlined, size: 22, color: AppColors.deepBronze),
                      SizedBox(height: 4),
                      Text('Sell', style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
                      Text('बेचें', style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          // Audio Prompt Callout
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: AppColors.warmCream,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              children: [
                Icon(Icons.volume_up, size: 20, color: AppColors.deepRust),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '"Added one red clay pot for ₹450 / एक लाल मिट्टी का मटका ₹450 में जोड़ा"',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.deepBronze),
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
