import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class BuyerMatchHighDemandSection extends StatelessWidget {
  const BuyerMatchHighDemandSection({super.key});

  static const String diyasImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuAbJx1xULDgEjSlYfFWGrryebnoUcaKrrL0w2C3gczHkFIV2LIQW5awfhuGqWNptv9zbYFjqN7Y2dnEaM4ZZoRdZh86L9uLZYD_tRvv5wpegE86LhRBNJYHDZlNGvzRKULPD7GLIJ1dPMzGVej2aPQ-tDpBlOiLvpyh9Uw0SLYHxS5OeBAFGtVv8V5rEumNOterff5-mIUA8m30vQCLFq-sr7gA4pBEZJFkilK-h9x65jD6SiSiKaqi';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Row(
              children: [
                Text('🔥', style: TextStyle(fontSize: 18)),
                SizedBox(width: 6),
                Text(
                  'High Demand Crafts ',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBronze,
                  ),
                ),
                Text(
                  '(Live Feed)',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
            Text(
              'Live Feed',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: AppColors.deepRust,
              ),
            ),
          ],
        ),

        const SizedBox(height: 10),

        // Demand Card: Clay Diyas
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: AppColors.deepBronze.withValues(alpha: 0.08),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          diyasImageUrl,
                          width: 72,
                          height: 72,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            width: 72,
                            height: 72,
                            color: AppColors.warmSand,
                            child: const Icon(Icons.fireplace, color: AppColors.deepRust),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 4,
                        left: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.deepRust,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: const Text(
                            'TRENDING',
                            style: TextStyle(
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                              color: AppColors.surfaceWhite,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Clay Diyas',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppColors.deepBronze,
                          ),
                        ),
                        SizedBox(height: 4),
                        Row(
                          children: [
                            Icon(Icons.trending_up, size: 18, color: AppColors.deepRust),
                            SizedBox(width: 4),
                            Text(
                              'Demand ↑ 31% this month',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: AppColors.deepRust,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Expected: 150–200 units / mo',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppColors.textMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              // Opportunity Micro Metric Bar
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.warmCream,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.groups, size: 20, color: AppColors.deepBronze),
                        SizedBox(width: 8),
                        Text(
                          '14 Active Wholesale Buyers',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.deepBronze,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: const [
                        Text(
                          'View Opportunity',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                            color: AppColors.deepRust,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(Icons.arrow_forward, size: 14, color: AppColors.deepRust),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
