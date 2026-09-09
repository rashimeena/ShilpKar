import 'package:flutter/material.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';

class AddProductRecentCraftsSection extends StatelessWidget {
  const AddProductRecentCraftsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.recentlyAddedCrafts,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
            ),
            Text(
              l10n.listingsCount(3),
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepRust),
            ),
          ],
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: 140,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _buildCraftCard(
                imagePath: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBBT1HPiZQXrFr3iPfFdHBEuoUXFlS-O5J74t0u9zqOc0xEyPyrlO35MnpAyJj2CUbQgQTlcbrjoymYt0oxugHF9NbqYcCK9ENSiz5zGi1OZ3PWjUfxiihXcXhIfLiZb0MNvYJPRiKhpZRyjHQbzPy4zR1_trhRQbQmaa8j-TzQUjoibnxCp-t9U-v-5RFHHzbXEHCsuW6ebeuATyN0G7Bnlpf3gxnWnwvlOx_rM50zACsLq04oSVjk',
                title: l10n.productClayDiyaTitle,
                price: '₹850',
              ),
              const SizedBox(width: 10),
              _buildCraftCard(
                imagePath: 'https://lh3.googleusercontent.com/aida-public/AB6AXuBvpGq0KTg-gRru-uphql1iOyfjTEnjl3h-cpLisr5ParZdkl4FNFlg-qOn8fPfBMQzJdutR59MHneo4C1K0jml7Of-EN4Fe_jW0FSGEN0qkNh4cGGTN-Ob6Xpsgx9H-dSUHGsjSHW5GX5sORXwg3Jw6ERxJsCPoyOPxl5FL7Ratb1z1hSJZMrKghzbVw3BbJcg3fOxrG9LgFfp752NjC-LJizfsXgnwMAcUgTRIsASgmH_dsL7iore',
                title: l10n.productKhadiStoleTitle,
                price: '₹1,200',
              ),
              const SizedBox(width: 10),
              _buildCraftCard(
                imagePath: 'https://lh3.googleusercontent.com/aida-public/AB6AXuCOFQ-TedONK9yWagttDSbSVf3MvMPBwu7SNn5pJpgCHRVDXH-Gq5oaW7GAhdK9y2-GzVdgxyMFVOzEN4EAnjqf4Vwv6pOK-8O9KAo20buP4tUGBB76TCHgYTuC-ryhS43pvfao4o-npEH-ut4wO1CdGScielYsSuWi6FuFfS1LO6bAhkUAGUpJFUPms3gHOOTT0ENR7x9VSNOj6UP6eETZbEDBxiy9NiAR7w0bogEDrNL3W8Ool5y8',
                title: l10n.productKulhadCupsTitle,
                price: '₹450',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCraftCard({
    required String imagePath,
    required String title,
    required String price,
  }) {
    return Container(
      width: 130,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 4,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              height: 80,
              width: double.infinity,
              child: Image.network(
                imagePath,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppColors.warmSand,
                  child: const Icon(Icons.palette_outlined, color: AppColors.deepRust),
                ),
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
          ),
          const SizedBox(height: 2),
          Text(
            price,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepRust),
          ),
        ],
      ),
    );
  }
}
