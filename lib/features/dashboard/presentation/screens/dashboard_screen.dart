import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/utils/currency_formatter.dart';
import 'package:shilpkar/shared/widgets/custom_card.dart';
import 'package:shilpkar/shared/widgets/verified_artisan_badge.dart';
import 'package:shilpkar/shared/widgets/warli_header.dart';
import '../providers/dashboard_provider.dart';

/// Screen 4: Home / Dashboard (Orders, Earnings, Marketplace Sync Status)
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final health = ref.watch(dashboardProvider);

    return Scaffold(
      body: Column(
        children: [
          const WarliHeader(
            title: 'Mera Vyapar Dashboard',
            subtitle: 'One glance business health & sync status',
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const VerifiedArtisanBadge(artisanName: 'Ramkishore Prajapati'),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: CustomCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Monthly Earnings', style: TextStyle(color: AppColors.textSecondary)),
                              const SizedBox(height: 4),
                              Text(
                                CurrencyFormatter.formatRupee(health.monthlyEarnings),
                                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.forestGreen),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: CustomCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Total Orders', style: TextStyle(color: AppColors.textSecondary)),
                              const SizedBox(height: 4),
                              Text(
                                '${health.totalOrders}',
                                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.terracotta),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('Marketplace Sync Status', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  ...health.marketplaceSyncStatus.entries.map((entry) {
                    return ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: Icon(
                        entry.value ? Icons.check_circle : Icons.sync_problem,
                        color: entry.value ? AppColors.forestGreen : AppColors.warning,
                      ),
                      title: Text(entry.key, style: const TextStyle(fontWeight: FontWeight.w600)),
                      trailing: Text(
                        entry.value ? 'Synced' : 'Pending',
                        style: TextStyle(color: entry.value ? AppColors.forestGreen : AppColors.warning),
                      ),
                    );
                  }),
                  const SizedBox(height: 24),
                  ElevatedButton.icon(
                    onPressed: () => context.push('/add-product'),
                    icon: const Icon(Icons.add_a_photo),
                    label: const Text('Naya Product Jodein (Bolke Add Product)'),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        selectedItemColor: AppColors.terracotta,
        onTap: (index) {
          if (index == 1) context.push('/catalog');
          if (index == 2) context.push('/smart-pricing');
          if (index == 3) context.push('/buyer-match');
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view), label: 'Catalog'),
          BottomNavigationBarItem(icon: Icon(Icons.trending_up), label: 'Pricing'),
          BottomNavigationBarItem(icon: Icon(Icons.storefront), label: 'B2B Mandi'),
        ],
      ),
    );
  }
}
