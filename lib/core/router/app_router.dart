import 'package:go_router/go_router.dart';
import '../../features/welcome/presentation/screens/welcome_screen.dart';
import '../../features/aadhaar_auth/presentation/screens/aadhaar_auth_screen.dart';
import '../../features/aadhaar_auth/presentation/screens/verification_success_screen.dart';
import '../../features/voice_onboarding/presentation/screens/voice_onboarding_screen.dart';
import '../../features/dashboard/presentation/screens/dashboard_screen.dart';
import '../../features/dashboard/presentation/screens/main_shell_screen.dart';
import '../../features/add_product/presentation/screens/add_product_screen.dart';
import '../../features/ai_studio/presentation/screens/ai_studio_screen.dart';
import '../../features/catalog/presentation/screens/catalog_screen.dart';
import '../../features/smart_pricing/presentation/screens/smart_pricing_screen.dart';
import '../../features/buyer_match/presentation/screens/buyer_match_screen.dart';
import '../../features/buyer_opportunity/presentation/screens/buyer_opportunity_screen.dart';
import '../../features/product_details/presentation/screens/product_details_screen.dart';

abstract class AppRoutes {
  static const welcome = '/';
  static const aadhaarAuth = '/aadhaar-auth';
  static const verificationSuccess = '/verification-success';
  static const voiceOnboarding = '/voice-onboarding';
  static const dashboard = '/dashboard';
  static const addProduct = '/add-product';
  static const aiStudio = '/ai-studio';
  static const catalog = '/catalog';
  static const smartPricing = '/smart-pricing';
  static const buyerMatch = '/buyer-match';
  static const buyerOpportunity = '/buyer-opportunity';
  static const productDetails = '/product-details';
}

final appRouter = GoRouter(
  initialLocation: AppRoutes.welcome,
  routes: [
    // Fullscreen / onboarding flows (no bottom bar)
    GoRoute(
      path: AppRoutes.welcome,
      builder: (context, state) => const WelcomeScreen(),
    ),
    GoRoute(
      path: AppRoutes.aadhaarAuth,
      builder: (context, state) => const AadhaarAuthScreen(),
    ),
    GoRoute(
      path: AppRoutes.voiceOnboarding,
      builder: (context, state) => const VoiceOnboardingScreen(),
    ),
    GoRoute(
      path: AppRoutes.addProduct,
      builder: (context, state) => const AddProductScreen(),
    ),
    GoRoute(
      path: AppRoutes.aiStudio,
      builder: (context, state) => const AiStudioScreen(),
    ),
    GoRoute(
      path: AppRoutes.buyerOpportunity,
      builder: (context, state) => const BuyerOpportunityScreen(),
    ),
    GoRoute(
      path: AppRoutes.productDetails,
      builder: (context, state) => const ProductDetailsScreen(),
    ),

    // Persistent bottom navigation tabs hosted within MainShellScreen
    ShellRoute(
      builder: (context, state, child) => MainShellScreen(child: child),
      routes: [
        GoRoute(
          path: AppRoutes.dashboard,
          builder: (context, state) => const DashboardScreen(),
        ),
        GoRoute(
          path: AppRoutes.catalog,
          builder: (context, state) => const CatalogScreen(),
        ),
        GoRoute(
          path: AppRoutes.smartPricing,
          builder: (context, state) => const SmartPricingScreen(),
        ),
        GoRoute(
          path: AppRoutes.verificationSuccess,
          builder: (context, state) => const VerificationSuccessScreen(),
        ),
        GoRoute(
          path: AppRoutes.buyerMatch,
          builder: (context, state) => const BuyerMatchScreen(),
        ),
      ],
    ),
  ],
);

