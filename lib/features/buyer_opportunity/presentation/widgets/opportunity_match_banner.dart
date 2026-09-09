import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class OpportunityMatchBanner extends StatelessWidget {
  const OpportunityMatchBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.deepBronze,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.35),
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
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: const BoxDecoration(
                      color: AppColors.warmTerracotta,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.auto_awesome, color: AppColors.surfaceWhite, size: 24),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppColors.warmSand,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Text(
                          'HIGH PROBABILITY DEAL',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                            color: AppColors.deepBronze,
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        '92% Match Score',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.surfaceWhite,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const Text(
                '92%',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: AppColors.warmSand,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Checklist
          _buildCheckRow('Product matches your pottery workshop catalog (Handmade clay diyas)'),
          const SizedBox(height: 6),
          _buildCheckRow('Matches your listing rate of ₹850'),
          const SizedBox(height: 6),
          _buildCheckRow('Production capacity verified for 200 sets'),
        ],
      ),
    );
  }

  Widget _buildCheckRow(String text) {
    return Row(
      children: [
        const Icon(Icons.verified, size: 16, color: AppColors.warmSand),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.surfaceWhite.withValues(alpha: 0.9),
            ),
          ),
        ),
      ],
    );
  }
}
