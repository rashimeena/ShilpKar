import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shilpkar/core/constants/app_colors.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import '../providers/dashboard_provider.dart';

class DashboardBottomNavBar extends ConsumerWidget {
  const DashboardBottomNavBar({super.key});

  int _calculateActiveIndex(BuildContext context, int fallbackIndex) {
    try {
      final location = GoRouterState.of(context).matchedLocation;
      if (location.startsWith('/catalog')) return 1;
      if (location.startsWith('/smart-pricing')) return 3;
      if (location.startsWith('/verification-success')) return 4;
      if (location.startsWith('/dashboard')) return 0;
    } catch (_) {}
    return fallbackIndex;
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(dashboardProvider);
    final activeIndex = _calculateActiveIndex(context, state.activeBottomTab);
    final l10n = context.l10n;

    return Container(
      height: 80,
      decoration: BoxDecoration(
        color: AppColors.warmCream.withValues(alpha: 0.95),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(
                context: context,
                ref: ref,
                index: 0,
                icon: Icons.home,
                label: l10n.navHome,
                isActive: activeIndex == 0,
                route: '/dashboard',
              ),
              _buildNavItem(
                context: context,
                ref: ref,
                index: 1,
                icon: Icons.inventory_2_outlined,
                label: l10n.navProducts,
                isActive: activeIndex == 1,
                route: '/catalog',
              ),
              const SizedBox(width: 56), // Gap for center FAB button
              _buildNavItem(
                context: context,
                ref: ref,
                index: 3,
                icon: Icons.insights,
                label: l10n.navInsights,
                isActive: activeIndex == 3,
                route: '/smart-pricing',
              ),
              _buildNavItem(
                context: context,
                ref: ref,
                index: 4,
                icon: Icons.person_outline,
                label: l10n.navProfile,
                isActive: activeIndex == 4,
                route: '/verification-success',
              ),
            ],
          ),

          // Center Floating Mic Button "+ Mic Add"
          Positioned(
            top: -24,
            child: GestureDetector(
              onTap: () {
                context.push('/add-product');
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.warmTerracotta,
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.warmTerracotta.withValues(alpha: 0.4),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.add, color: AppColors.surfaceWhite, size: 20),
                        Icon(Icons.mic, color: AppColors.surfaceWhite, size: 20),
                      ],
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l10n.navAdd,
                    style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.deepRust),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required WidgetRef ref,
    required int index,
    required IconData icon,
    required String label,
    required bool isActive,
    required String route,
  }) {
    final color = isActive ? AppColors.deepRust : AppColors.textSecondary;
    return InkWell(
      onTap: () {
        ref.read(dashboardProvider.notifier).setBottomTab(index);
        context.go(route);
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 11, fontWeight: isActive ? FontWeight.bold : FontWeight.w500, color: color),
          ),
        ],
      ),
    );
  }
}
