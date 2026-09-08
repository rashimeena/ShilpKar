import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/app/app.dart';

import 'package:shilpkar/core/router/app_router.dart';
import 'package:shilpkar/features/dashboard/presentation/widgets/dashboard_bottom_nav_bar.dart';

void main() {
  testWidgets('App initializes cleanly test', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ShilpkarApp(),
      ),
    );
    expect(find.byType(ShilpkarApp), findsOneWidget);
  });

  testWidgets('Bottom navigation bar persists across shell routes', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ShilpkarApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Navigate to Dashboard
    appRouter.go(AppRoutes.dashboard);
    await tester.pumpAndSettle();
    expect(find.byType(DashboardBottomNavBar), findsOneWidget);

    // Navigate to Catalog
    appRouter.go(AppRoutes.catalog);
    await tester.pumpAndSettle();
    expect(find.byType(DashboardBottomNavBar), findsOneWidget);

    // Navigate to Smart Pricing
    appRouter.go(AppRoutes.smartPricing);
    await tester.pumpAndSettle();
    expect(find.byType(DashboardBottomNavBar), findsOneWidget);

    // Navigate to Verification Success (Profile)
    appRouter.go(AppRoutes.verificationSuccess);
    await tester.pumpAndSettle();
    expect(find.byType(DashboardBottomNavBar), findsOneWidget);
  });
}
