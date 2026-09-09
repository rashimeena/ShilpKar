import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class BuyerMatchExpoShowcaseCard extends StatelessWidget {
  const BuyerMatchExpoShowcaseCard({super.key});

  static const String expoImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuAjdIMC-fXw_HNBx9GfJ-yIllWxQ_hepfD1kijcec1VA2GvLEd3Zfk0enZYRWOt4X9sLi8ExETP98ukfVqaT7LDLgsddP-1rj0HKcSgIwfPcOrRui49JHzv3j3SSwud-fuyHuDDtxIdlx4vkbHXSrx3cSTdCmtVX3szBL6Jjuw6KjdHDuJceiFxLFQgkSY9Yo6XMWoVf1hNYWvCzf-_nVomCJvJbv1ft0m4wyRsz3bxgsiZ-231ekud';

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 140,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                expoImageUrl,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppColors.deepBronze,
                  child: const Icon(Icons.store, color: AppColors.warmSand, size: 40),
                ),
              ),
            ),
            Positioned.fill(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.85),
                      Colors.black.withValues(alpha: 0.3),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              bottom: 14,
              left: 16,
              right: 16,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'UPCOMING DELHI HAAT EXPO',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.8,
                      color: AppColors.warmSand,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'National Handicraft Expo 2026',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.surfaceWhite,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Bulk buyer registration closes in 6 days.',
                    style: TextStyle(
                      fontSize: 12,
                      color: AppColors.warmCream,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
