import 'package:flutter/material.dart';
import '../widgets/dashboard_bottom_nav_bar.dart';

/// Main persistent shell hosting the DashboardBottomNavBar across primary tabs
class MainShellScreen extends StatelessWidget {
  final Widget child;

  const MainShellScreen({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: child,
      bottomNavigationBar: const DashboardBottomNavBar(),
    );
  }
}
