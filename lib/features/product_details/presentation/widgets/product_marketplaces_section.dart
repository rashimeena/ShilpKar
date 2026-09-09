import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';

class ProductMarketplacesSection extends StatelessWidget {
  const ProductMarketplacesSection({super.key});

  static const String meeshoThumbUrl =
      'https://lh3.googleusercontent.com/aida-public/AB6AXuDgBHnXtCt2oxz27zKHQLBbQhpljT-Sm1EeDUh0czxETRyGMj3Vs8niGeC_mEn6SsL7Pcftpa8Mf-gOzCMm6COdiN4LS79JLjVV-mYw2HeWYosDej2opcChfv884I_eQXzRCLKmJ-l1Hd2mXHDd_EpL9X7ObtDzcPoOvxRXFyvGAJOszQErTUfix0Qb71HUx8IRMq62kEIAX8kX6OD3Csy-YpTPIJa0QrDdn-3QQt--tLfO3LAPUvuL';

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Connected Marketplaces & Live Feeds',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.deepBronze,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: AppColors.warmSand,
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Text(
                '2/3 Active',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.bold,
                  color: AppColors.deepBronze,
                ),
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        // Card 1: Amazon Karigar
        _buildMarketplaceCard(
          icon: Icons.storefront,
          name: 'Amazon Karigar',
          subtext: '8 Lamps Listed • Auto-Sync Active',
          status: 'Live',
          statusColor: AppColors.forestGreen,
          lastSynced: '12 mins ago',
        ),

        const SizedBox(height: 12),

        // Card 2: Flipkart Samarth
        _buildMarketplaceCard(
          icon: Icons.local_mall,
          name: 'Flipkart Samarth',
          subtext: '5 Lamps Listed • Auto-Sync Active',
          status: 'Live',
          statusColor: AppColors.forestGreen,
          lastSynced: '45 mins ago',
        ),

        const SizedBox(height: 12),

        // Card 3: Meesho (Paused Action Required)
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: AppColors.warmSand.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.warmSand.withValues(alpha: 0.6)),
          ),
          child: Column(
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
                          color: AppColors.surfaceWhite,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.store, size: 22, color: AppColors.deepRust),
                      ),
                      const SizedBox(width: 10),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Meesho',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepBronze,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Paused • Action Required: 1 photo needed',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepRust,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.warmSand,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Text(
                      'Paused',
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: AppColors.deepBronze,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 10),

              // Action sub-bar for Meesho
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.surfaceWhite,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.network(
                            meeshoThumbUrl,
                            width: 36,
                            height: 36,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) => Container(
                              width: 36,
                              height: 36,
                              color: AppColors.warmSand,
                              child: const Icon(Icons.image, size: 18, color: AppColors.deepRust),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'Add white background photo',
                          style: TextStyle(
                            fontSize: 11,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.deepRust,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.add_a_photo, size: 14, color: AppColors.surfaceWhite),
                          SizedBox(width: 4),
                          Text(
                            'Update',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: AppColors.surfaceWhite,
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
        ),
      ],
    );
  }

  Widget _buildMarketplaceCard({
    required IconData icon,
    required String name,
    required String subtext,
    required String status,
    required Color statusColor,
    required String lastSynced,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surfaceSubtle,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.04),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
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
                      color: AppColors.surfaceWhite,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(icon, size: 22, color: AppColors.deepBronze),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.deepBronze,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Icon(Icons.verified, size: 16, color: AppColors.deepBronze),
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        subtext,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    Icon(Icons.check_circle, size: 12, color: statusColor),
                    const SizedBox(width: 4),
                    Text(
                      status,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: statusColor,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),
          const Divider(height: 1),
          const SizedBox(height: 8),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Last synced: $lastSynced',
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textMuted,
                ),
              ),
              const Row(
                children: [
                  Text(
                    'View Store',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: AppColors.deepBronze,
                    ),
                  ),
                  SizedBox(width: 4),
                  Icon(Icons.open_in_new, size: 14, color: AppColors.deepBronze),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
