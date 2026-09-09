import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class CatalogActionsFooter extends StatelessWidget {
  const CatalogActionsFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Voice hint footer
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.record_voice_over, size: 18, color: AppColors.deepRust),
            SizedBox(width: 6),
            Text(
              'Speak anytime to update • No typing required',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: AppColors.deepRust,
              ),
            ),
          ],
        ),

        const SizedBox(height: 14),

        // Primary Sticky Action CTA Button
        GestureDetector(
          onTap: () {
            context.push('/smart-pricing');
          },
          child: Container(
            width: double.infinity,
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.warmTerracotta, AppColors.deepRust],
              ),
              borderRadius: BorderRadius.circular(30),
              boxShadow: [
                BoxShadow(
                  color: AppColors.deepRust.withValues(alpha: 0.35),
                  blurRadius: 14,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.payments, color: AppColors.surfaceWhite, size: 24),
                    SizedBox(width: 8),
                    Text(
                      'Pricing Details',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: AppColors.surfaceWhite,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      'Continue to Pricing',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: AppColors.surfaceWhite,
                      ),
                    ),
                    SizedBox(width: 4),
                    Icon(Icons.arrow_forward, color: AppColors.surfaceWhite, size: 18),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
