import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import '../providers/dashboard_provider.dart';

class DashboardMetricsGrid extends ConsumerWidget {
  const DashboardMetricsGrid({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);

    return Row(
      children: [
        // Metric 1: Orders
        Expanded(
          child: _buildMetricTile(
            title: 'ORDERS',
            icon: Icons.local_shipping_outlined,
            iconColor: AppColors.deepRust,
            value: '${state.totalOrders}',
            tagWidget: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.warmSand,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.arrow_upward, size: 10, color: AppColors.deepBronze),
                  SizedBox(width: 2),
                  Text('+3 today', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),

        // Metric 2: Earnings
        Expanded(
          child: _buildMetricTile(
            title: 'EARNINGS',
            icon: Icons.payments_outlined,
            iconColor: AppColors.deepBronze,
            value: state.monthlyEarnings,
            tagWidget: const Text(
              '+₹1.2k this week',
              style: TextStyle(fontSize: 10, color: AppColors.textSecondary),
            ),
          ),
        ),
        const SizedBox(width: 8),

        // Metric 3: Stores
        Expanded(
          child: _buildMetricTile(
            title: 'STORES',
            icon: Icons.storefront_outlined,
            iconColor: AppColors.deepRust,
            valueWidget: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('${state.activeStoresCount}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.deepBronze)),
                const SizedBox(width: 4),
                const Text('Active', style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
              ],
            ),
            tagWidget: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.circle, size: 6, color: AppColors.warmTerracotta),
                SizedBox(width: 4),
                Text('Auto-syncing', style: TextStyle(fontSize: 10, color: AppColors.textSecondary)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMetricTile({
    required String title,
    required IconData icon,
    required Color iconColor,
    String? value,
    Widget? valueWidget,
    required Widget tagWidget,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surfaceWhite,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          // Ambient large shadow
          BoxShadow(
            color: AppColors.deepRust.withValues(alpha: 0.10),
            blurRadius: 16,
            spreadRadius: 0,
            offset: const Offset(0, 6),
          ),
          // Tight contact shadow for depth
          BoxShadow(
            color: AppColors.deepBronze.withValues(alpha: 0.08),
            blurRadius: 4,
            spreadRadius: 0,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: AppColors.textSecondary, letterSpacing: 0.5),
              ),
              Icon(icon, size: 16, color: iconColor),
            ],
          ),
          const SizedBox(height: 6),
          valueWidget ??
              Text(
                value!,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.deepBronze),
              ),
          const SizedBox(height: 6),
          tagWidget,
        ],
      ),
    );
  }
}
