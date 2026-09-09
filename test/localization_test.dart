import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shilpkar/app/app.dart';
import 'package:shilpkar/core/localization/locale_provider.dart';
import 'package:shilpkar/core/router/app_router.dart';
import 'package:shilpkar/shared/widgets/language_switch_button.dart';

void main() {
  testWidgets('Multi-language support renders Hindi by default and toggles to English', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ShilpkarApp(),
      ),
    );
    await tester.pumpAndSettle();

    // 1. Check default Hindi strings on Welcome Screen
    expect(find.text('अपनी कला को डिजिटल बनाओ'), findsOneWidget);
    expect(find.text('शुरू करें'), findsOneWidget);
    expect(find.text('बोलकर लिस्ट करें'), findsOneWidget);
    expect(find.text('हिंदी • Hindi'), findsOneWidget);

    // 2. Scroll until English language pill is visible and tap it
    final englishPillFinder = find.text('English');
    expect(englishPillFinder, findsOneWidget);
    await tester.ensureVisible(englishPillFinder);
    await tester.pumpAndSettle();
    await tester.tap(englishPillFinder);
    await tester.pumpAndSettle();

    // 3. Verify that text updated to English
    expect(find.text('Turn Your Craft Digital'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('List With Voice'), findsOneWidget);

    // 4. Tap Hindi pill in footer to toggle back to Hindi
    final hindiPillFinder = find.text('हिंदी • Hindi');
    expect(hindiPillFinder, findsOneWidget);
    await tester.ensureVisible(hindiPillFinder);
    await tester.pumpAndSettle();
    await tester.tap(hindiPillFinder);
    await tester.pumpAndSettle();

    // 5. Verify text reverted to Hindi
    expect(find.text('अपनी कला को डिजिटल बनाओ'), findsOneWidget);
    expect(find.text('शुरू करें'), findsOneWidget);
  });

  testWidgets('LanguageSwitchButton in top bar toggles locale reactively', (WidgetTester tester) async {
    final container = ProviderContainer();
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: const MaterialApp(
          home: Scaffold(
            appBar: PreferredSize(
              preferredSize: Size.fromHeight(60),
              child: SafeArea(
                child: Row(
                  children: [
                    LanguageSwitchButton(isDarkBackground: false),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Default locale in container is Hindi
    expect(container.read(localeProvider), const Locale('hi'));

    // Tap switch button
    await tester.tap(find.byType(LanguageSwitchButton));
    await tester.pumpAndSettle();

    // Should now be English
    expect(container.read(localeProvider), const Locale('en'));

    // Tap switch button again
    await tester.tap(find.byType(LanguageSwitchButton));
    await tester.pumpAndSettle();

    // Should be back to Hindi
    expect(container.read(localeProvider), const Locale('hi'));
  });

  testWidgets('VerificationSuccessScreen localizes in Hindi and English', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ShilpkarApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Navigate to Verification Success Screen
    appRouter.go('/verification-success');
    await tester.pumpAndSettle();

    // Verify Hindi strings (default)
    expect(find.text('आधार सत्यापित!'), findsOneWidget);
    expect(find.text('सत्यापन पूर्ण'), findsWidgets);
    expect(find.text('कारीगर का नाम'), findsOneWidget);
    expect(find.text('सत्यापित ✓'), findsOneWidget);
    expect(find.text('आवाज़ से प्रोफाइल बनाएं'), findsOneWidget);
    expect(find.text('सत्यापित प्रोफाइल देखें'), findsOneWidget);
    expect(find.text('व्हाट्सएप पर शेयर करें'), findsOneWidget);

    // Switch to English using the top header switch button
    await tester.tap(find.byType(LanguageSwitchButton).first);
    await tester.pumpAndSettle();

    // Verify English strings
    expect(find.text('Aadhaar Verified!'), findsOneWidget);
    expect(find.text('Verification Complete'), findsWidgets);
    expect(find.text('Artisan Name'), findsOneWidget);
    expect(find.text('Verified ✓'), findsOneWidget);
    expect(find.text('Setup Profile with Voice'), findsOneWidget);
    expect(find.text('View Verified Profile'), findsOneWidget);
    expect(find.text('Share on WhatsApp'), findsOneWidget);
  });

  testWidgets('VoiceOnboardingScreen localizes in Hindi and English', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ShilpkarApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Navigate to Voice Onboarding Screen
    appRouter.go('/voice-onboarding');
    await tester.pumpAndSettle();

    // Verify default Hindi strings
    expect(find.text('बोलकर प्रोफाइल भरें'), findsOneWidget);
    expect(find.text('आवाज़ द्वारा भरी गई प्रोफाइल'), findsOneWidget);
    expect(find.text('स्वतः भरा गया ✓'), findsOneWidget);
    expect(find.text('कारीगर का नाम'), findsOneWidget);
    expect(find.text('शिल्प व कला विधा'), findsOneWidget);
    expect(find.text('शहर व राज्य'), findsOneWidget);
    expect(find.text('शिल्प अनुभव'), findsOneWidget);
    expect(find.text('हाँ, यह सही है'), findsOneWidget);

    // Switch to English using the top header switch button
    await tester.tap(find.byType(LanguageSwitchButton).first);
    await tester.pumpAndSettle();

    // Verify English strings
    expect(find.text('Fill Profile With Voice'), findsOneWidget);
    expect(find.text('Voice Auto-Filled Profile'), findsOneWidget);
    expect(find.text('Auto-filled ✓'), findsOneWidget);
    expect(find.text('Artisan Name'), findsOneWidget);
    expect(find.text('Craft & Artform'), findsOneWidget);
    expect(find.text('City & State'), findsOneWidget);
    expect(find.text('Craft Experience'), findsOneWidget);
    expect(find.text("Yes, That's Correct"), findsOneWidget);
  });

  testWidgets('DashboardScreen localizes in Hindi and English', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ShilpkarApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Navigate to Dashboard Screen
    appRouter.go('/dashboard');
    await tester.pumpAndSettle();

    // 1. Verify default Hindi content
    expect(find.text('नमस्ते, राजेश!'), findsOneWidget);
    expect(find.text('बोलकर लिस्ट करें'), findsOneWidget);
    expect(find.text('ऑर्डर'), findsOneWidget);
    expect(find.text('कमाई'), findsOneWidget);
    expect(find.text('स्टोर्स'), findsOneWidget);
    expect(find.text('आपके उत्पाद'), findsOneWidget);
    expect(find.text('सब देखें'), findsOneWidget);
    expect(find.text('हस्तनिर्मित मिट्टी का दीया'), findsOneWidget);
    expect(find.text('हथकरघा स्टोल'), findsOneWidget);
    expect(find.text('मार्केटप्लेस कनेक्शन'), findsOneWidget);

    // 2. Switch to English using the top header switch button
    await tester.tap(find.byType(LanguageSwitchButton).first);
    await tester.pumpAndSettle();

    // 3. Verify English content
    expect(find.text('Hello, Rajesh!'), findsOneWidget);
    expect(find.text('List With Voice'), findsOneWidget);
    expect(find.text('ORDERS'), findsOneWidget);
    expect(find.text('EARNINGS'), findsOneWidget);
    expect(find.text('STORES'), findsOneWidget);
    expect(find.text('Your Products'), findsOneWidget);
    expect(find.text('See all'), findsOneWidget);
    expect(find.text('Handcrafted Clay Diya'), findsOneWidget);
    expect(find.text('Handwoven Stole'), findsOneWidget);
    expect(find.text('Marketplace Connections'), findsOneWidget);
  });

  testWidgets('CatalogScreen localizes in Hindi and English', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ShilpkarApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Navigate to Catalog Screen
    appRouter.go('/catalog');
    await tester.pumpAndSettle();

    // 1. Verify default Hindi content
    expect(find.text('एआई द्वारा वर्गीकृत • 12 उत्पाद व्यवस्थित और तैयार'), findsOneWidget);
    expect(find.text('विवरण देखें'), findsOneWidget);
    expect(find.text('सभी'), findsOneWidget);
    expect(find.text('मिट्टी शिल्प'), findsOneWidget);
    expect(find.text('7 चुने गए'), findsOneWidget);
    expect(find.text('सभी प्रकाशित करें'), findsOneWidget);
    expect(find.text('कीमत बदलें'), findsOneWidget);
    expect(find.text('बल्क एडिट'), findsOneWidget);
    expect(find.text('मार्केटप्लेस पर सिंक करें'), findsOneWidget);

    // 2. Switch to English using the top header switch button
    await tester.tap(find.byType(LanguageSwitchButton).first);
    await tester.pumpAndSettle();

    // 3. Verify English content
    expect(find.text('AI Auto-Categorized • 12 products organized & ready'), findsOneWidget);
    expect(find.text('View Details'), findsOneWidget);
    expect(find.text('All'), findsOneWidget);
    expect(find.text('Pottery'), findsOneWidget);
    expect(find.text('7 Selected'), findsOneWidget);
    expect(find.text('Publish All'), findsOneWidget);
    expect(find.text('Update Price'), findsOneWidget);
    expect(find.text('Bulk Edit'), findsOneWidget);
    expect(find.text('Sync to Marketplaces'), findsOneWidget);
  });

  testWidgets('AddProductScreen localizes in Hindi and English', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ShilpkarApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Navigate to Add Product Screen
    appRouter.go('/add-product');
    await tester.pumpAndSettle();

    // 1. Verify default Hindi content
    expect(find.text('टैप करें और बोलें'), findsOneWidget);
    expect(find.text('ड्राफ्ट सहेजें'), findsOneWidget);
    expect(find.text('बिना टाइप किए लिस्टिंग'), findsOneWidget);
    expect(find.text('100% आसान'), findsOneWidget);
    expect(find.text('नया उत्पाद'), findsOneWidget);
    expect(find.text('फोटो खींचें'), findsOneWidget);
    expect(find.text('गैलरी'), findsOneWidget);
    expect(find.text('बोलकर बताएं'), findsOneWidget);
    expect(find.text('हाल ही में जोड़े गए शिल्प'), findsOneWidget);
    expect(find.text('3 लिस्टिंग'), findsOneWidget);

    // 2. Switch to English using the top header switch button
    await tester.tap(find.byType(LanguageSwitchButton).first);
    await tester.pumpAndSettle();

    // 3. Verify English content
    expect(find.text('Tap & Speak'), findsOneWidget);
    expect(find.text('Save Draft'), findsOneWidget);
    expect(find.text('ZERO TYPING LISTING'), findsOneWidget);
    expect(find.text('100% Easy'), findsOneWidget);
    expect(find.text('New Product'), findsOneWidget);
    expect(find.text('TAKE PHOTO'), findsOneWidget);
    expect(find.text('Gallery'), findsOneWidget);
    expect(find.text('Speak Details'), findsOneWidget);
    expect(find.text('Recently Added Crafts'), findsOneWidget);
    expect(find.text('3 Listings'), findsOneWidget);
  });

  testWidgets('SmartPricingScreen localizes in Hindi and English', (WidgetTester tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: ShilpkarApp(),
      ),
    );
    await tester.pumpAndSettle();

    // Navigate to Smart Pricing Screen
    appRouter.go('/smart-pricing');
    await tester.pumpAndSettle();

    // 1. Verify default Hindi content
    expect(find.text('स्मार्ट मूल्य निर्धारण'), findsWidgets);
    expect(find.text('एआई अनुशंसित सर्वोत्तम विक्रय मूल्य'), findsOneWidget);
    expect(find.text('उत्पाद'), findsWidgets);
    expect(find.text('हस्तनिर्मित टेराकोटा नक्काशीदार बर्तन सेट (4 पीस)'), findsOneWidget);
    expect(find.text('त्योहारों में भारी मांग'), findsOneWidget);
    expect(find.text('प्रति पीस'), findsOneWidget);
    expect(find.text('100% प्रमाणित कारीगर उचित मूल्य'), findsOneWidget);
    expect(find.text('बाज़ार मूल्य दायरा (₹750 – ₹920)'), findsOneWidget);
    expect(find.text('सर्वोत्तम मार्जिन और बिक्री दर'), findsOneWidget);
    expect(find.text('कम / प्रतिस्पर्धी'), findsOneWidget);
    expect(find.text('अनुशंसित उचित मूल्य'), findsOneWidget);
    expect(find.text('अधिक / प्रीमियम'), findsOneWidget);
    expect(find.text('लागत विवरण (पैसे कहाँ खर्च होते हैं?)'), findsOneWidget);
    expect(find.text('कारीगरी व कच्चा माल'), findsOneWidget);
    expect(find.text('मिट्टी, चमक, भट्टी की आग'), findsOneWidget);
    expect(find.text('प्लेटफ़ॉर्म व सुरक्षित पैकेजिंग शुल्क'), findsOneWidget);
    expect(find.text('सीधे आपकी जेब में मुनाफ़ा'), findsOneWidget);
    expect(find.text('एआई व्यापार सलाहकार'), findsOneWidget);
    expect(find.text('मांग'), findsOneWidget);
    expect(find.text('उच्च ↑'), findsOneWidget);
    expect(find.text('वृद्धि'), findsOneWidget);
    expect(find.text('कस्टम मूल्य / बोलकर दर्ज करें'), findsOneWidget);

    // 2. Switch to English using the top header switch button
    await tester.tap(find.byType(LanguageSwitchButton).first);
    await tester.pumpAndSettle();

    // 3. Verify English content
    expect(find.text('Smart Pricing'), findsWidgets);
    expect(find.text('AI recommended optimal selling price'), findsOneWidget);
    expect(find.text('PRODUCT'), findsOneWidget);
    expect(find.text('Handcrafted Terracotta Carved Pot Set (4 pcs)'), findsOneWidget);
    expect(find.text('HIGH FESTIVAL DEMAND'), findsOneWidget);
    expect(find.text('per piece'), findsOneWidget);
    expect(find.text('100% Certified Artisan Fair-Price'), findsOneWidget);
    expect(find.text('Market Price Range (₹750 – ₹920)'), findsOneWidget);
    expect(find.text('Best Margin & Win Rate'), findsOneWidget);
    expect(find.text('Low / Competitor'), findsOneWidget);
    expect(find.text('Recommended Fair Price'), findsOneWidget);
    expect(find.text('High / Premium'), findsOneWidget);
    expect(find.text('Cost Breakdown (Where does the money go?)'), findsOneWidget);
    expect(find.text('Craftsmanship & Raw Materials'), findsOneWidget);
    expect(find.text('Clay, glazes, kiln fire'), findsOneWidget);
    expect(find.text('Platform & Safe Packaging Fee'), findsOneWidget);
    expect(find.text('Your Direct Profit in Pocket'), findsOneWidget);
    expect(find.text('AI Business Advisor'), findsOneWidget);
    expect(find.text('DEMAND'), findsOneWidget);
    expect(find.text('High ↑'), findsOneWidget);
    expect(find.text('GROWTH'), findsOneWidget);
    expect(find.text('Custom Price / Enter by Voice'), findsOneWidget);
  });
}




