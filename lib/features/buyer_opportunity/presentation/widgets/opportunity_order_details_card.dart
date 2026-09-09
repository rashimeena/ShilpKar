import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class OpportunityOrderDetailsCard extends StatelessWidget {
  const OpportunityOrderDetailsCard({super.key});

  static const String diyasBoxImageUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuA4fKEudYYa2mCIdqCtxZGFl5qAPBkHGNTVj34nuXnXv8cu7yb2m3ELiuTTrWYxZGU-zPy3l-1LCzb3aAPbLI8HlYLCu5Nko8esqf5jU19AV1rkLaMkuMbAJIeoqMn3ic7VPfozr0yJrBsq8Ao6SaLr6LlFAaGYPn0o_490gOyltRRuPxI9aMrWdQblyh6lfbZQMywkVN3bNlKJiMTNOC-55wyy-aKdsMZD8K_BPXE1g0f3AQYy0DQz';

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Order Details & Requirements',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepBronze,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.warmSand.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Text(
                  'Bulk Tender',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: AppColors.deepBronze,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // Product item preview row
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  diyasBoxImageUrl,
                  width: 72,
                  height: 72,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    width: 72,
                    height: 72,
                    color: AppColors.warmSand,
                    child: const Icon(Icons.inventory_2, color: AppColors.deepRust),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Handmade Clay Diya Sets (Box of 4)',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepBronze,
                      ),
                    ),
                    const SizedBox(height: 2),
                    const Text(
                      'Pure Terracotta Handcrafted Diyas',
                      style: TextStyle(
                        fontSize: 12,
                        color: AppColors.textSecondary,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.warmCream,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.inventory_2, size: 14, color: AppColors.deepBronze),
                          SizedBox(width: 4),
                          Text(
                            '200 sets (800 pieces)',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepBronze,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // 2-Column Grid details
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.warmCream,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Buyer Budget',
                        style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                      ),
                      SizedBox(height: 2),
                      Text(
                        '₹700 – ₹900',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepRust,
                        ),
                      ),
                      Text(
                        'per set',
                        style: TextStyle(fontSize: 10, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.warmCream,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Destination',
                        style: TextStyle(fontSize: 11, color: AppColors.textMuted),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Delhi NCR',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: AppColors.deepBronze,
                        ),
                      ),
                      Text(
                        '14 Days window',
                        style: TextStyle(fontSize: 10, color: AppColors.textSecondary),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Delivery Date Banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.warmSand.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Row(
                  children: [
                    Icon(Icons.event, size: 18, color: AppColors.deepRust),
                    SizedBox(width: 6),
                    Text(
                      'Delivery Date: 20 October',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepBronze,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.deepRust,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    'Before Festival',
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: AppColors.surfaceWhite,
                    ),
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
