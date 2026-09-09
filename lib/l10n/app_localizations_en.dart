// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'ShilpKaar';

  @override
  String get appTagline => 'Artisan Business Manager';

  @override
  String get languageHindi => 'हिंदी • Hindi';

  @override
  String get languageEnglish => 'English';

  @override
  String get language => 'Language';

  @override
  String get save => 'Save';

  @override
  String get cancel => 'Cancel';

  @override
  String get back => 'Back';

  @override
  String get continueText => 'Continue';

  @override
  String get seeAll => 'See all';

  @override
  String get active => 'Active';

  @override
  String get synced => 'Synced';

  @override
  String get navHome => 'Home';

  @override
  String get navProducts => 'Products';

  @override
  String get navAdd => 'Add';

  @override
  String get navInsights => 'Insights';

  @override
  String get navProfile => 'Profile';

  @override
  String get welcomeBrandPrefix => 'शिल्प';

  @override
  String get welcomeBrandSuffix => 'kaar';

  @override
  String get welcomeHeroHeadline => 'Turn Your Craft Digital';

  @override
  String get welcomeHeroSubtitle =>
      'Voice-enabled marketplace for local artisans.\nList products & sell across marketplaces easily.';

  @override
  String get welcomeUsp1Title => 'List With Voice';

  @override
  String get welcomeUsp1Subtitle =>
      'Just speak to add your products in seconds';

  @override
  String get welcomeUsp2Title => 'List Once • Sell Everywhere';

  @override
  String get welcomeUsp2Subtitle =>
      'Connect to Amazon, Flipkart, Meesho & more instantly';

  @override
  String get welcomeUsp3Title => 'Grow Your Business';

  @override
  String get welcomeUsp3Subtitle =>
      'Track orders, earnings and grow your sales';

  @override
  String get welcomeStartButton => 'Get Started';

  @override
  String get welcomeAlreadyAccount => 'Already have account? ';

  @override
  String get welcomeLogin => 'Login';

  @override
  String get aadhaarAuthTitle => 'Aadhar Verification';

  @override
  String get aadhaarTrustTitle => 'Verify Your Aadhar';

  @override
  String get aadhaarTrustSubtitle =>
      'Secure & quick verification to become a Verified Artisan';

  @override
  String get aadhaarNumberLabel => 'Aadhar Number';

  @override
  String get aadhaarNumberHint => 'Enter 12-digit Aadhaar Number';

  @override
  String get aadhaarOtpVerification => 'OTP Verification';

  @override
  String get aadhaarOtpSentMessage =>
      'We sent 6-digit OTP to your Aadhar linked mobile ••••••• 7845';

  @override
  String get aadhaarResendOtpIn => 'Resend OTP in ';

  @override
  String get aadhaarVoiceDialogue =>
      '\"Aadhar verification will make you a verified artisan. This makes you eligible for Govt schemes and builds buyer trust.\"';

  @override
  String get aadhaarBadgeVerified => 'Verified Artisan';

  @override
  String get aadhaarBadgeGovtScheme => 'Govt Scheme Eligible';

  @override
  String get aadhaarVerifyCta => 'Verify Now';

  @override
  String get aadhaarVerifying => 'Verifying Aadhar...';

  @override
  String get aadhaarSecureFootnote =>
      'Your data is secure • 256-bit encrypted • UIDAI compliant';

  @override
  String get verificationSuccessTitle =>
      'Congratulations!\nYou are a Verified Artisan';

  @override
  String get verificationSuccessSubtitle =>
      'Your artisan identity has been successfully verified via UIDAI Aadhar secure gateway.';

  @override
  String get verificationCompleteBadge => 'Verification Complete';

  @override
  String get aadhaarVerifiedTitle => 'Aadhaar Verified!';

  @override
  String get aadhaarVerifiedSubtitle =>
      'Your Aadhaar has been successfully verified.';

  @override
  String get artisanNameLabel => 'Artisan Name';

  @override
  String get artisanIdLabel => 'Artisan ID';

  @override
  String get verificationStatusLabel => 'Verification Status';

  @override
  String get verifiedStatus => 'Verified ✓';

  @override
  String get artisanVoiceSetupCta => 'Setup Profile with Voice';

  @override
  String get viewVerifiedProfile => 'View Verified Profile';

  @override
  String get shareOnWhatsApp => 'Share on WhatsApp';

  @override
  String get badgeLinkCopiedMessage =>
      'Verified Badge Link Copied to Share on WhatsApp!';

  @override
  String get badgeLinkCopiedShort => 'Badge Link Copied!';

  @override
  String get verificationIdLabel => 'Artisan ID';

  @override
  String get verificationSchemeLabel => 'Govt Scheme Status';

  @override
  String get verificationEligible => 'Eligible for PM Vishwakarma';

  @override
  String get verificationSetupVoiceCta => 'Setup Profile with Voice';

  @override
  String get verificationDashboardCta => 'Go to Dashboard';

  @override
  String get greetingHello => 'Hello';

  @override
  String get greetingSub => 'Good Morning • Let\'s grow your craft today';

  @override
  String get heroVoiceTitle => 'List With Voice';

  @override
  String get heroVoiceSubtitle => 'Tap or speak to list your product via voice';

  @override
  String get heroVoiceListening => 'Listening... please speak';

  @override
  String get heroVoiceListeningTitle => 'Listening...';

  @override
  String get orders => 'ORDERS';

  @override
  String get earnings => 'EARNINGS';

  @override
  String get stores => 'STORES';

  @override
  String get ordersToday => '+3 today';

  @override
  String get earningsThisWeek => '+₹1.2k this week';

  @override
  String get autoSyncing => 'Auto-syncing';

  @override
  String get yourProducts => 'Your Products';

  @override
  String get inStock => 'In Stock';

  @override
  String get lowStock => 'Low Stock';

  @override
  String itemsLeft(int count) {
    return '$count left';
  }

  @override
  String viewsCount(int count) {
    return '$count views';
  }

  @override
  String get marketplaceConnections => 'Marketplace Connections';

  @override
  String get artisanTipTitle => 'Artisan Tip';

  @override
  String get artisanTipDesc =>
      'Say \"Today\'s Ledger\" anytime to check your daily orders without touching the screen.';

  @override
  String get defaultArtisanName => 'Rajesh';

  @override
  String get productClayDiyaTitle => 'Handcrafted Clay Diya';

  @override
  String get productClayDiyaSubtitle =>
      'Natural terracotta traditional clay lamp';

  @override
  String get productHandwovenStoleTitle => 'Handwoven Stole';

  @override
  String get productHandwovenStoleSubtitle =>
      'Pure cotton handloom artisan stole';

  @override
  String sharingOnWhatsapp(String product) {
    return 'Sharing $product on WhatsApp!';
  }

  @override
  String get amazonSubtitle => '8 products active • Auto-sync on';

  @override
  String get flipkartSubtitle => '5 products active • Auto-sync on';

  @override
  String get meeshoSubtitle => '1 item needs photo update';

  @override
  String get needsReview => '1 Review';

  @override
  String get voiceOnboardingTitle => 'Voice Onboarding';

  @override
  String get voiceOnboardingSubtitle => 'Artisan Profile Setup';

  @override
  String get voiceProfileTitle => 'Fill Profile With Voice';

  @override
  String get voiceProfileTitleListening => 'Listening... please speak';

  @override
  String get voiceProfileTitleRecorded => 'Voice Recorded! Fields Filled';

  @override
  String get voiceProfileHint =>
      'Tap mic & say: \"My name is Ramkishore, from Jaipur, I make pottery\"';

  @override
  String get voiceProfileHintListening =>
      'Speaking details... (Name, Craft, City)';

  @override
  String get voiceAutoFilledHeader => 'Voice Auto-Filled Profile';

  @override
  String get autoFilledCheck => 'Auto-filled ✓';

  @override
  String get craftAndArtformLabel => 'Craft & Artform';

  @override
  String get cityAndStateLabel => 'City & State';

  @override
  String get craftExperienceLabel => 'Craft Experience';

  @override
  String get yesCorrectCta => 'Yes, That\'s Correct';

  @override
  String get tapToSpeak => 'Tap to Speak';

  @override
  String get listeningPrompt => 'Listening to your voice...';

  @override
  String get craftCategoryLabel => 'Craft Category';

  @override
  String get locationLabel => 'Location';

  @override
  String get experienceLabel => 'Experience';

  @override
  String get saveAndContinue => 'Save & Continue';

  @override
  String get catalogTitle => 'AI Catalog';

  @override
  String get catalogSubtitle => 'Products Organized & Ready';

  @override
  String get searchProducts => 'Search products...';

  @override
  String get addProduct => 'Add Product';

  @override
  String get demoArtisanName => 'Ramkishore Prajapati';

  @override
  String get demoCraft => 'Terracotta & Clay Pottery';

  @override
  String get demoLocation => 'Jaipur, Rajasthan';

  @override
  String get demoExperience => '12+ Years Master Artisan';

  @override
  String get demoSpeechTranscription =>
      'My name is Ramkishore Prajapati. I am from Jaipur and make terracotta clay pottery, 12 years of experience.';

  @override
  String get catalogHeroTitle =>
      'AI Auto-Categorized • 12 products organized & ready';

  @override
  String get catalogHeroSubtitle =>
      'We analyzed & grouped your products for better marketplace listing';

  @override
  String get viewDetails => 'View Details';

  @override
  String get categoryAll => 'All';

  @override
  String get categoryPottery => 'Pottery';

  @override
  String get categoryTextile => 'Textile';

  @override
  String get categoryWoodcraft => 'Woodcraft';

  @override
  String get categoryBestSeller => 'Best Seller';

  @override
  String selectedCount(int count) {
    return '$count Selected';
  }

  @override
  String get publishAll => 'Publish All';

  @override
  String get updatePrice => 'Update Price';

  @override
  String get publishingSelectedProducts =>
      'Publishing selected products to Amazon, Flipkart & Meesho...';

  @override
  String get bulkPriceEditorOpened => 'Bulk Price Editor opened.';

  @override
  String badgeListed(int count) {
    return 'Listed • $count';
  }

  @override
  String badgeDraft(int count) {
    return 'Draft • $count';
  }

  @override
  String inStockWithPcs(int count) {
    return 'In Stock • $count pcs';
  }

  @override
  String lowStockWithPcs(int count) {
    return 'Low Stock • $count pcs';
  }

  @override
  String get outOfStockWithPcs => 'Out of Stock • 0 pcs';

  @override
  String get updatedJustNow => 'Updated just now';

  @override
  String get bulkEdit => 'Bulk Edit';

  @override
  String get syncToMarketplaces => 'Sync to Marketplaces';

  @override
  String get addProductSubtitle => 'Zero-Typing Voice Product Listing';

  @override
  String get tapAndSpeak => 'Tap & Speak';

  @override
  String get listeningVoice => 'Listening Voice...';

  @override
  String get addNewDiyaHint => '\"Add new diya...\"';

  @override
  String get saveDraft => 'Save Draft';

  @override
  String get draftSavedSuccess => 'Draft saved successfully!';

  @override
  String get zeroTypingListing => 'ZERO TYPING LISTING';

  @override
  String get hundredPercentEasy => '100% Easy';

  @override
  String get newProduct => 'New Product';

  @override
  String get takePhotoOrSpeak => 'Take a photo or speak details ';

  @override
  String get noTypingRequired => '• No typing required';

  @override
  String get takePhoto => 'TAKE PHOTO';

  @override
  String get takePhotoDesc => 'Take a photo of your handcrafted product';

  @override
  String get photoLightHint1 => 'Clear photo in good light gives ';

  @override
  String get photoLightHint2 => '3x better sales';

  @override
  String get photoCapturedFeedback => 'Photo Captured! Clear light detected.';

  @override
  String get gallery => 'Gallery';

  @override
  String get chooseFromGallery => 'Choose from Gallery';

  @override
  String get speakDetails => 'Speak Details';

  @override
  String get describeYourCraft => 'Describe your craft';

  @override
  String get recentlyAddedCrafts => 'Recently Added Crafts';

  @override
  String listingsCount(int count) {
    return '$count Listings';
  }

  @override
  String get productKhadiStoleTitle => 'Khadi Cotton Stole';

  @override
  String get productKulhadCupsTitle => 'Kulhad Cups (Set of 6)';

  @override
  String get aiVoiceAssisting => 'AI VOICE ASSISTING • ACTIVE';

  @override
  String get activeLangBadge => 'English';

  @override
  String get listeningPleaseSpeak => 'Listening... please speak';

  @override
  String get demoVoiceTranscript =>
      '“It\'s a handmade 6-inch clay diya, selling for ₹850.”';

  @override
  String get demoVoiceNote =>
      'Natural terracotta finish, artisanal festive collection';

  @override
  String tagItem(String value) {
    return 'Item: $value';
  }

  @override
  String tagSize(String value) {
    return 'Size: $value';
  }

  @override
  String tagPrice(String value) {
    return 'Price: $value';
  }

  @override
  String get itemClayDiya => 'Clay Diya';

  @override
  String get sizeSixInch => '6 Inch';

  @override
  String get step1Label => '1. Listening... (Voice captured)';

  @override
  String get step1Status => 'Done ✓';

  @override
  String get step2Label => '2. Understanding product (AI analyzing...)';

  @override
  String get step2Status => 'In Progress ⏳';

  @override
  String get step3Label => '3. Creating listing (Adding to catalog)...';

  @override
  String get step3Status => 'Pending';

  @override
  String get pricingTitle => 'Pricing';

  @override
  String get pricingSubtitle => 'Smart AI Price Optimizer';

  @override
  String get pricingSmartPricingTitle => 'Smart Pricing';

  @override
  String get pricingSmartPricingSubtitle =>
      'AI recommended optimal selling price';

  @override
  String get pricingProductLabel => 'PRODUCT';

  @override
  String get pricingProductTitle =>
      'Handcrafted Terracotta Carved Pot Set (4 pcs)';

  @override
  String get pricingProductCategory => 'Terracotta Carved Pot Set (4 pcs)';

  @override
  String get pricingHighFestivalDemand => 'HIGH FESTIVAL DEMAND';

  @override
  String get pricingPerPiece => 'per piece';

  @override
  String get pricingFairPriceCertified => '100% Certified Artisan Fair-Price';

  @override
  String pricingMarketPriceRange(String min, String max) {
    return 'Market Price Range ($min – $max)';
  }

  @override
  String get pricingBestMarginWinRate => 'Best Margin & Win Rate';

  @override
  String get pricingLowCompetitor => 'Low / Competitor';

  @override
  String get pricingRecommendedFairPrice => 'Recommended Fair Price';

  @override
  String get pricingHighPremium => 'High / Premium';

  @override
  String get pricingCostBreakdownTitle =>
      'Cost Breakdown (Where does the money go?)';

  @override
  String get pricingCraftsmanshipTitle => 'Craftsmanship & Raw Materials';

  @override
  String get pricingCraftsmanshipSubtitle => 'Clay, glazes, kiln fire';

  @override
  String get pricingPlatformFeeTitle => 'Platform & Safe Packaging Fee';

  @override
  String get pricingPlatformFeeSubtitle => 'Platform & packing fee';

  @override
  String get pricingDirectProfitTitle => 'Your Direct Profit in Pocket';

  @override
  String get pricingDirectProfitSubtitle => 'Direct Profit in Your Pocket';

  @override
  String pricingNetMargin(int percent) {
    return '$percent% Net Margin';
  }

  @override
  String get pricingAiAdvisorTitle => 'AI Business Advisor';

  @override
  String get pricingAiAdvisorMessage =>
      'Festival demand is rising. ₹850 gives you a healthy ₹280 margin per item while staying 12% more competitive than machine-made alternatives.';

  @override
  String get pricingDemandLabel => 'DEMAND';

  @override
  String get pricingDemandHigh => 'High ↑';

  @override
  String get pricingDemandSubtitle => 'Peak festive sales season';

  @override
  String get pricingGrowthLabel => 'GROWTH';

  @override
  String get pricingGrowthSubtitle => 'Vs. previous month';

  @override
  String pricingConfirmedButton(String price) {
    return '$price Confirmed!';
  }

  @override
  String pricingAcceptButton(String price) {
    return 'Accept Recommended $price';
  }

  @override
  String get pricingCustomVoiceButton => 'Custom Price / Enter by Voice';

  @override
  String get pricingVoiceSheetTitle => 'Speak Now';

  @override
  String get pricingVoiceSheetExample => 'Ex: “Set price to 880 rupees”';

  @override
  String pricingVoiceApplyButton(String price) {
    return 'Apply Custom Price ($price)';
  }
}
