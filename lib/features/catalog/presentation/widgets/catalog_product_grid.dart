import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

class CatalogProductGrid extends StatelessWidget {
  const CatalogProductGrid({super.key});

  static const List<Map<String, dynamic>> products = [
    {
      'titleEn': 'Mitti ka Diya Set - 6 pieces',
      'titleHi': 'मिट्टी का दिया सेट - 6 टुकड़े',
      'price': '₹850',
      'stockPcs': 25,
      'stockType': 'in',
      'stockColor': AppColors.forestGreen,
      'hasUpdated': true,
      'badgeCount': 3,
      'isDraft': false,
      'imageUrl':
          'https://lh3.googleusercontent.com/aida-public/AB6AXuDXotda76-WoUunZhOa8tXiJEtM6cndztH6hkbfbZOPEJzO3i_I0fnq0wEXriGvRnMuSWC-H07FbjNLrNHpwUIaEdQYd0N-ejbNtqRn3okYV8i-08tJM0bEyn0T-svYXS_RWHedU9EECqj2OO3Ike1gLxw06kL9jxOJ1iH72CPdD78OVjR1RtLKArOlkXaLo18--93FlRg_DyVWdSFPzRA9ZZ2GHa8eHpnoFr8oJkoGOywlSJ8f0uqy',
    },
    {
      'titleEn': 'Handwoven Cotton Stole',
      'titleHi': 'हाथ बुना कॉटन स्टोल',
      'price': '₹1,200',
      'stockPcs': 5,
      'stockType': 'low',
      'stockColor': Color(0xFFD97706),
      'hasUpdated': false,
      'badgeCount': 3,
      'isDraft': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1606744888344-493238951221?q=80&w=600&auto=format&fit=crop',
    },
    {
      'titleEn': 'Terracotta Pot Planter',
      'titleHi': 'मिट्टी का गमला प्लांटर',
      'price': '₹450',
      'stockPcs': 18,
      'stockType': 'in',
      'stockColor': AppColors.forestGreen,
      'hasUpdated': true,
      'badgeCount': 3,
      'isDraft': false,
      'imageUrl':
          'https://images.unsplash.com/photo-1485955900006-10f4d324d411?q=80&w=600&auto=format&fit=crop',
    },
    {
      'titleEn': 'Warli Cotton Cushion Cover',
      'titleHi': 'वारली कॉटन कुशन कवर',
      'price': '₹600',
      'stockPcs': 0,
      'stockType': 'out',
      'stockColor': AppColors.error,
      'hasUpdated': false,
      'badgeCount': 1,
      'isDraft': true,
      'imageUrl':
          'https://images.unsplash.com/photo-1584100936595-c0654b55a2e2?q=80&w=600&auto=format&fit=crop',
    },
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isHi = Localizations.localeOf(context).languageCode == 'hi';
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.56,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final product = products[index];
        final isDraft = product['isDraft'] as bool;
        final statusBadge = isDraft
            ? l10n.badgeDraft(product['badgeCount'] as int)
            : l10n.badgeListed(product['badgeCount'] as int);

        final String stockText;
        if (product['stockType'] == 'in') {
          stockText = l10n.inStockWithPcs(product['stockPcs'] as int);
        } else if (product['stockType'] == 'low') {
          stockText = l10n.lowStockWithPcs(product['stockPcs'] as int);
        } else {
          stockText = l10n.outOfStockWithPcs;
        }

        final primaryTitle = isHi ? product['titleHi'] as String : product['titleEn'] as String;
        final secondaryTitle = isHi ? product['titleEn'] as String : product['titleHi'] as String;
        final updatedText = (product['hasUpdated'] as bool) ? l10n.updatedJustNow : '';

        return GestureDetector(
          onTap: () {
            context.push('/product-details');
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.warmCream,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: AppColors.deepRust.withValues(alpha: 0.25),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.deepRust.withValues(alpha: 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Image Container with Checkbox & Status Badge
                Stack(
                  children: [
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(15)),
                      child: AspectRatio(
                        aspectRatio: 1.15,
                        child: Image.network(
                          product['imageUrl'],
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => Container(
                            color: AppColors.warmSand.withValues(alpha: 0.3),
                            child: const Icon(Icons.image, size: 32, color: AppColors.deepRust),
                          ),
                        ),
                      ),
                    ),

                    // Top Left Checkbox
                    Positioned(
                      top: 6,
                      left: 6,
                      child: Container(
                        width: 18,
                        height: 18,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceWhite,
                          borderRadius: BorderRadius.circular(4),
                          border: Border.all(
                            color: AppColors.deepRust.withValues(alpha: 0.4),
                            width: 1.2,
                          ),
                        ),
                      ),
                    ),

                    // Top Right Status Badge
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: isDraft
                              ? const Color(0xFFFEF3C7) // Yellow draft
                              : const Color(0xFF0284C7), // Blue listed badge
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isDraft ? Icons.bolt : Icons.check_circle,
                              size: 10,
                              color: isDraft ? const Color(0xFFD97706) : AppColors.surfaceWhite,
                            ),
                            const SizedBox(width: 3),
                            Text(
                              statusBadge,
                              style: TextStyle(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w800,
                                color: isDraft ? const Color(0xFF92400E) : AppColors.surfaceWhite,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                // Product Details Info
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              primaryTitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: AppColors.deepRust,
                              ),
                            ),
                            const SizedBox(height: 1),
                            Text(
                              secondaryTitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w500,
                                color: AppColors.deepBronze.withValues(alpha: 0.8),
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              product['price'],
                              style: const TextStyle(
                                fontSize: 13.5,
                                fontWeight: FontWeight.w900,
                                color: AppColors.deepRust,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: product['stockColor'] as Color,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Expanded(
                                  child: Text(
                                    stockText,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.w700,
                                      color: product['stockColor'] as Color,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            if (updatedText.isNotEmpty) ...[
                              const SizedBox(height: 1),
                              Text(
                                updatedText,
                                style: TextStyle(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w400,
                                  color: AppColors.deepBronze.withValues(alpha: 0.6),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

