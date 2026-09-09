import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'ShilpKaar'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Artisan Business Manager'**
  String get appTagline;

  /// No description provided for @languageHindi.
  ///
  /// In en, this message translates to:
  /// **'हिंदी • Hindi'**
  String get languageHindi;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @synced.
  ///
  /// In en, this message translates to:
  /// **'Synced'**
  String get synced;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navProducts.
  ///
  /// In en, this message translates to:
  /// **'Products'**
  String get navProducts;

  /// No description provided for @navAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get navAdd;

  /// No description provided for @navInsights.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get navInsights;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @welcomeBrandPrefix.
  ///
  /// In en, this message translates to:
  /// **'शिल्प'**
  String get welcomeBrandPrefix;

  /// No description provided for @welcomeBrandSuffix.
  ///
  /// In en, this message translates to:
  /// **'kaar'**
  String get welcomeBrandSuffix;

  /// No description provided for @welcomeHeroHeadline.
  ///
  /// In en, this message translates to:
  /// **'Turn Your Craft Digital'**
  String get welcomeHeroHeadline;

  /// No description provided for @welcomeHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Voice-enabled marketplace for local artisans.\nList products & sell across marketplaces easily.'**
  String get welcomeHeroSubtitle;

  /// No description provided for @welcomeUsp1Title.
  ///
  /// In en, this message translates to:
  /// **'List With Voice'**
  String get welcomeUsp1Title;

  /// No description provided for @welcomeUsp1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Just speak to add your products in seconds'**
  String get welcomeUsp1Subtitle;

  /// No description provided for @welcomeUsp2Title.
  ///
  /// In en, this message translates to:
  /// **'List Once • Sell Everywhere'**
  String get welcomeUsp2Title;

  /// No description provided for @welcomeUsp2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Connect to Amazon, Flipkart, Meesho & more instantly'**
  String get welcomeUsp2Subtitle;

  /// No description provided for @welcomeUsp3Title.
  ///
  /// In en, this message translates to:
  /// **'Grow Your Business'**
  String get welcomeUsp3Title;

  /// No description provided for @welcomeUsp3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Track orders, earnings and grow your sales'**
  String get welcomeUsp3Subtitle;

  /// No description provided for @welcomeStartButton.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get welcomeStartButton;

  /// No description provided for @welcomeAlreadyAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have account? '**
  String get welcomeAlreadyAccount;

  /// No description provided for @welcomeLogin.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get welcomeLogin;

  /// No description provided for @aadhaarAuthTitle.
  ///
  /// In en, this message translates to:
  /// **'Aadhar Verification'**
  String get aadhaarAuthTitle;

  /// No description provided for @aadhaarTrustTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Your Aadhar'**
  String get aadhaarTrustTitle;

  /// No description provided for @aadhaarTrustSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Secure & quick verification to become a Verified Artisan'**
  String get aadhaarTrustSubtitle;

  /// No description provided for @aadhaarNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Aadhar Number'**
  String get aadhaarNumberLabel;

  /// No description provided for @aadhaarNumberHint.
  ///
  /// In en, this message translates to:
  /// **'Enter 12-digit Aadhaar Number'**
  String get aadhaarNumberHint;

  /// No description provided for @aadhaarOtpVerification.
  ///
  /// In en, this message translates to:
  /// **'OTP Verification'**
  String get aadhaarOtpVerification;

  /// No description provided for @aadhaarOtpSentMessage.
  ///
  /// In en, this message translates to:
  /// **'We sent 6-digit OTP to your Aadhar linked mobile ••••••• 7845'**
  String get aadhaarOtpSentMessage;

  /// No description provided for @aadhaarResendOtpIn.
  ///
  /// In en, this message translates to:
  /// **'Resend OTP in '**
  String get aadhaarResendOtpIn;

  /// No description provided for @aadhaarVoiceDialogue.
  ///
  /// In en, this message translates to:
  /// **'\"Aadhar verification will make you a verified artisan. This makes you eligible for Govt schemes and builds buyer trust.\"'**
  String get aadhaarVoiceDialogue;

  /// No description provided for @aadhaarBadgeVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified Artisan'**
  String get aadhaarBadgeVerified;

  /// No description provided for @aadhaarBadgeGovtScheme.
  ///
  /// In en, this message translates to:
  /// **'Govt Scheme Eligible'**
  String get aadhaarBadgeGovtScheme;

  /// No description provided for @aadhaarVerifyCta.
  ///
  /// In en, this message translates to:
  /// **'Verify Now'**
  String get aadhaarVerifyCta;

  /// No description provided for @aadhaarVerifying.
  ///
  /// In en, this message translates to:
  /// **'Verifying Aadhar...'**
  String get aadhaarVerifying;

  /// No description provided for @aadhaarSecureFootnote.
  ///
  /// In en, this message translates to:
  /// **'Your data is secure • 256-bit encrypted • UIDAI compliant'**
  String get aadhaarSecureFootnote;

  /// No description provided for @verificationSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Congratulations!\nYou are a Verified Artisan'**
  String get verificationSuccessTitle;

  /// No description provided for @verificationSuccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your artisan identity has been successfully verified via UIDAI Aadhar secure gateway.'**
  String get verificationSuccessSubtitle;

  /// No description provided for @verificationCompleteBadge.
  ///
  /// In en, this message translates to:
  /// **'Verification Complete'**
  String get verificationCompleteBadge;

  /// No description provided for @aadhaarVerifiedTitle.
  ///
  /// In en, this message translates to:
  /// **'Aadhaar Verified!'**
  String get aadhaarVerifiedTitle;

  /// No description provided for @aadhaarVerifiedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your Aadhaar has been successfully verified.'**
  String get aadhaarVerifiedSubtitle;

  /// No description provided for @artisanNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Artisan Name'**
  String get artisanNameLabel;

  /// No description provided for @artisanIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Artisan ID'**
  String get artisanIdLabel;

  /// No description provided for @verificationStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Verification Status'**
  String get verificationStatusLabel;

  /// No description provided for @verifiedStatus.
  ///
  /// In en, this message translates to:
  /// **'Verified ✓'**
  String get verifiedStatus;

  /// No description provided for @artisanVoiceSetupCta.
  ///
  /// In en, this message translates to:
  /// **'Setup Profile with Voice'**
  String get artisanVoiceSetupCta;

  /// No description provided for @viewVerifiedProfile.
  ///
  /// In en, this message translates to:
  /// **'View Verified Profile'**
  String get viewVerifiedProfile;

  /// No description provided for @shareOnWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Share on WhatsApp'**
  String get shareOnWhatsApp;

  /// No description provided for @badgeLinkCopiedMessage.
  ///
  /// In en, this message translates to:
  /// **'Verified Badge Link Copied to Share on WhatsApp!'**
  String get badgeLinkCopiedMessage;

  /// No description provided for @badgeLinkCopiedShort.
  ///
  /// In en, this message translates to:
  /// **'Badge Link Copied!'**
  String get badgeLinkCopiedShort;

  /// No description provided for @verificationIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Artisan ID'**
  String get verificationIdLabel;

  /// No description provided for @verificationSchemeLabel.
  ///
  /// In en, this message translates to:
  /// **'Govt Scheme Status'**
  String get verificationSchemeLabel;

  /// No description provided for @verificationEligible.
  ///
  /// In en, this message translates to:
  /// **'Eligible for PM Vishwakarma'**
  String get verificationEligible;

  /// No description provided for @verificationSetupVoiceCta.
  ///
  /// In en, this message translates to:
  /// **'Setup Profile with Voice'**
  String get verificationSetupVoiceCta;

  /// No description provided for @verificationDashboardCta.
  ///
  /// In en, this message translates to:
  /// **'Go to Dashboard'**
  String get verificationDashboardCta;

  /// No description provided for @greetingHello.
  ///
  /// In en, this message translates to:
  /// **'Hello'**
  String get greetingHello;

  /// No description provided for @greetingSub.
  ///
  /// In en, this message translates to:
  /// **'Good Morning • Let\'s grow your craft today'**
  String get greetingSub;

  /// No description provided for @heroVoiceTitle.
  ///
  /// In en, this message translates to:
  /// **'List With Voice'**
  String get heroVoiceTitle;

  /// No description provided for @heroVoiceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tap or speak to list your product via voice'**
  String get heroVoiceSubtitle;

  /// No description provided for @heroVoiceListening.
  ///
  /// In en, this message translates to:
  /// **'Listening... please speak'**
  String get heroVoiceListening;

  /// No description provided for @heroVoiceListeningTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening...'**
  String get heroVoiceListeningTitle;

  /// No description provided for @orders.
  ///
  /// In en, this message translates to:
  /// **'ORDERS'**
  String get orders;

  /// No description provided for @earnings.
  ///
  /// In en, this message translates to:
  /// **'EARNINGS'**
  String get earnings;

  /// No description provided for @stores.
  ///
  /// In en, this message translates to:
  /// **'STORES'**
  String get stores;

  /// No description provided for @ordersToday.
  ///
  /// In en, this message translates to:
  /// **'+3 today'**
  String get ordersToday;

  /// No description provided for @earningsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'+₹1.2k this week'**
  String get earningsThisWeek;

  /// No description provided for @autoSyncing.
  ///
  /// In en, this message translates to:
  /// **'Auto-syncing'**
  String get autoSyncing;

  /// No description provided for @yourProducts.
  ///
  /// In en, this message translates to:
  /// **'Your Products'**
  String get yourProducts;

  /// No description provided for @inStock.
  ///
  /// In en, this message translates to:
  /// **'In Stock'**
  String get inStock;

  /// No description provided for @lowStock.
  ///
  /// In en, this message translates to:
  /// **'Low Stock'**
  String get lowStock;

  /// No description provided for @itemsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count} left'**
  String itemsLeft(int count);

  /// No description provided for @viewsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} views'**
  String viewsCount(int count);

  /// No description provided for @marketplaceConnections.
  ///
  /// In en, this message translates to:
  /// **'Marketplace Connections'**
  String get marketplaceConnections;

  /// No description provided for @artisanTipTitle.
  ///
  /// In en, this message translates to:
  /// **'Artisan Tip'**
  String get artisanTipTitle;

  /// No description provided for @artisanTipDesc.
  ///
  /// In en, this message translates to:
  /// **'Say \"Today\'s Ledger\" anytime to check your daily orders without touching the screen.'**
  String get artisanTipDesc;

  /// No description provided for @defaultArtisanName.
  ///
  /// In en, this message translates to:
  /// **'Rajesh'**
  String get defaultArtisanName;

  /// No description provided for @productClayDiyaTitle.
  ///
  /// In en, this message translates to:
  /// **'Handcrafted Clay Diya'**
  String get productClayDiyaTitle;

  /// No description provided for @productClayDiyaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Natural terracotta traditional clay lamp'**
  String get productClayDiyaSubtitle;

  /// No description provided for @productHandwovenStoleTitle.
  ///
  /// In en, this message translates to:
  /// **'Handwoven Stole'**
  String get productHandwovenStoleTitle;

  /// No description provided for @productHandwovenStoleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pure cotton handloom artisan stole'**
  String get productHandwovenStoleSubtitle;

  /// No description provided for @sharingOnWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Sharing {product} on WhatsApp!'**
  String sharingOnWhatsapp(String product);

  /// No description provided for @amazonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'8 products active • Auto-sync on'**
  String get amazonSubtitle;

  /// No description provided for @flipkartSubtitle.
  ///
  /// In en, this message translates to:
  /// **'5 products active • Auto-sync on'**
  String get flipkartSubtitle;

  /// No description provided for @meeshoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'1 item needs photo update'**
  String get meeshoSubtitle;

  /// No description provided for @needsReview.
  ///
  /// In en, this message translates to:
  /// **'1 Review'**
  String get needsReview;

  /// No description provided for @voiceOnboardingTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice Onboarding'**
  String get voiceOnboardingTitle;

  /// No description provided for @voiceOnboardingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Artisan Profile Setup'**
  String get voiceOnboardingSubtitle;

  /// No description provided for @voiceProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Fill Profile With Voice'**
  String get voiceProfileTitle;

  /// No description provided for @voiceProfileTitleListening.
  ///
  /// In en, this message translates to:
  /// **'Listening... please speak'**
  String get voiceProfileTitleListening;

  /// No description provided for @voiceProfileTitleRecorded.
  ///
  /// In en, this message translates to:
  /// **'Voice Recorded! Fields Filled'**
  String get voiceProfileTitleRecorded;

  /// No description provided for @voiceProfileHint.
  ///
  /// In en, this message translates to:
  /// **'Tap mic & say: \"My name is Ramkishore, from Jaipur, I make pottery\"'**
  String get voiceProfileHint;

  /// No description provided for @voiceProfileHintListening.
  ///
  /// In en, this message translates to:
  /// **'Speaking details... (Name, Craft, City)'**
  String get voiceProfileHintListening;

  /// No description provided for @voiceAutoFilledHeader.
  ///
  /// In en, this message translates to:
  /// **'Voice Auto-Filled Profile'**
  String get voiceAutoFilledHeader;

  /// No description provided for @autoFilledCheck.
  ///
  /// In en, this message translates to:
  /// **'Auto-filled ✓'**
  String get autoFilledCheck;

  /// No description provided for @craftAndArtformLabel.
  ///
  /// In en, this message translates to:
  /// **'Craft & Artform'**
  String get craftAndArtformLabel;

  /// No description provided for @cityAndStateLabel.
  ///
  /// In en, this message translates to:
  /// **'City & State'**
  String get cityAndStateLabel;

  /// No description provided for @craftExperienceLabel.
  ///
  /// In en, this message translates to:
  /// **'Craft Experience'**
  String get craftExperienceLabel;

  /// No description provided for @yesCorrectCta.
  ///
  /// In en, this message translates to:
  /// **'Yes, That\'s Correct'**
  String get yesCorrectCta;

  /// No description provided for @tapToSpeak.
  ///
  /// In en, this message translates to:
  /// **'Tap to Speak'**
  String get tapToSpeak;

  /// No description provided for @listeningPrompt.
  ///
  /// In en, this message translates to:
  /// **'Listening to your voice...'**
  String get listeningPrompt;

  /// No description provided for @craftCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Craft Category'**
  String get craftCategoryLabel;

  /// No description provided for @locationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get locationLabel;

  /// No description provided for @experienceLabel.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get experienceLabel;

  /// No description provided for @saveAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Save & Continue'**
  String get saveAndContinue;

  /// No description provided for @catalogTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Catalog'**
  String get catalogTitle;

  /// No description provided for @catalogSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Products Organized & Ready'**
  String get catalogSubtitle;

  /// No description provided for @searchProducts.
  ///
  /// In en, this message translates to:
  /// **'Search products...'**
  String get searchProducts;

  /// No description provided for @addProduct.
  ///
  /// In en, this message translates to:
  /// **'Add Product'**
  String get addProduct;

  /// No description provided for @demoArtisanName.
  ///
  /// In en, this message translates to:
  /// **'Ramkishore Prajapati'**
  String get demoArtisanName;

  /// No description provided for @demoCraft.
  ///
  /// In en, this message translates to:
  /// **'Terracotta & Clay Pottery'**
  String get demoCraft;

  /// No description provided for @demoLocation.
  ///
  /// In en, this message translates to:
  /// **'Jaipur, Rajasthan'**
  String get demoLocation;

  /// No description provided for @demoExperience.
  ///
  /// In en, this message translates to:
  /// **'12+ Years Master Artisan'**
  String get demoExperience;

  /// No description provided for @demoSpeechTranscription.
  ///
  /// In en, this message translates to:
  /// **'My name is Ramkishore Prajapati. I am from Jaipur and make terracotta clay pottery, 12 years of experience.'**
  String get demoSpeechTranscription;

  /// No description provided for @catalogHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Auto-Categorized • 12 products organized & ready'**
  String get catalogHeroTitle;

  /// No description provided for @catalogHeroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We analyzed & grouped your products for better marketplace listing'**
  String get catalogHeroSubtitle;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View Details'**
  String get viewDetails;

  /// No description provided for @categoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get categoryAll;

  /// No description provided for @categoryPottery.
  ///
  /// In en, this message translates to:
  /// **'Pottery'**
  String get categoryPottery;

  /// No description provided for @categoryTextile.
  ///
  /// In en, this message translates to:
  /// **'Textile'**
  String get categoryTextile;

  /// No description provided for @categoryWoodcraft.
  ///
  /// In en, this message translates to:
  /// **'Woodcraft'**
  String get categoryWoodcraft;

  /// No description provided for @categoryBestSeller.
  ///
  /// In en, this message translates to:
  /// **'Best Seller'**
  String get categoryBestSeller;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Selected'**
  String selectedCount(int count);

  /// No description provided for @publishAll.
  ///
  /// In en, this message translates to:
  /// **'Publish All'**
  String get publishAll;

  /// No description provided for @updatePrice.
  ///
  /// In en, this message translates to:
  /// **'Update Price'**
  String get updatePrice;

  /// No description provided for @publishingSelectedProducts.
  ///
  /// In en, this message translates to:
  /// **'Publishing selected products to Amazon, Flipkart & Meesho...'**
  String get publishingSelectedProducts;

  /// No description provided for @bulkPriceEditorOpened.
  ///
  /// In en, this message translates to:
  /// **'Bulk Price Editor opened.'**
  String get bulkPriceEditorOpened;

  /// No description provided for @badgeListed.
  ///
  /// In en, this message translates to:
  /// **'Listed • {count}'**
  String badgeListed(int count);

  /// No description provided for @badgeDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft • {count}'**
  String badgeDraft(int count);

  /// No description provided for @inStockWithPcs.
  ///
  /// In en, this message translates to:
  /// **'In Stock • {count} pcs'**
  String inStockWithPcs(int count);

  /// No description provided for @lowStockWithPcs.
  ///
  /// In en, this message translates to:
  /// **'Low Stock • {count} pcs'**
  String lowStockWithPcs(int count);

  /// No description provided for @outOfStockWithPcs.
  ///
  /// In en, this message translates to:
  /// **'Out of Stock • 0 pcs'**
  String get outOfStockWithPcs;

  /// No description provided for @updatedJustNow.
  ///
  /// In en, this message translates to:
  /// **'Updated just now'**
  String get updatedJustNow;

  /// No description provided for @bulkEdit.
  ///
  /// In en, this message translates to:
  /// **'Bulk Edit'**
  String get bulkEdit;

  /// No description provided for @syncToMarketplaces.
  ///
  /// In en, this message translates to:
  /// **'Sync to Marketplaces'**
  String get syncToMarketplaces;

  /// No description provided for @addProductSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Zero-Typing Voice Product Listing'**
  String get addProductSubtitle;

  /// No description provided for @tapAndSpeak.
  ///
  /// In en, this message translates to:
  /// **'Tap & Speak'**
  String get tapAndSpeak;

  /// No description provided for @listeningVoice.
  ///
  /// In en, this message translates to:
  /// **'Listening Voice...'**
  String get listeningVoice;

  /// No description provided for @addNewDiyaHint.
  ///
  /// In en, this message translates to:
  /// **'\"Add new diya...\"'**
  String get addNewDiyaHint;

  /// No description provided for @saveDraft.
  ///
  /// In en, this message translates to:
  /// **'Save Draft'**
  String get saveDraft;

  /// No description provided for @draftSavedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Draft saved successfully!'**
  String get draftSavedSuccess;

  /// No description provided for @zeroTypingListing.
  ///
  /// In en, this message translates to:
  /// **'ZERO TYPING LISTING'**
  String get zeroTypingListing;

  /// No description provided for @hundredPercentEasy.
  ///
  /// In en, this message translates to:
  /// **'100% Easy'**
  String get hundredPercentEasy;

  /// No description provided for @newProduct.
  ///
  /// In en, this message translates to:
  /// **'New Product'**
  String get newProduct;

  /// No description provided for @takePhotoOrSpeak.
  ///
  /// In en, this message translates to:
  /// **'Take a photo or speak details '**
  String get takePhotoOrSpeak;

  /// No description provided for @noTypingRequired.
  ///
  /// In en, this message translates to:
  /// **'• No typing required'**
  String get noTypingRequired;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'TAKE PHOTO'**
  String get takePhoto;

  /// No description provided for @takePhotoDesc.
  ///
  /// In en, this message translates to:
  /// **'Take a photo of your handcrafted product'**
  String get takePhotoDesc;

  /// No description provided for @photoLightHint1.
  ///
  /// In en, this message translates to:
  /// **'Clear photo in good light gives '**
  String get photoLightHint1;

  /// No description provided for @photoLightHint2.
  ///
  /// In en, this message translates to:
  /// **'3x better sales'**
  String get photoLightHint2;

  /// No description provided for @photoCapturedFeedback.
  ///
  /// In en, this message translates to:
  /// **'Photo Captured! Clear light detected.'**
  String get photoCapturedFeedback;

  /// No description provided for @gallery.
  ///
  /// In en, this message translates to:
  /// **'Gallery'**
  String get gallery;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @speakDetails.
  ///
  /// In en, this message translates to:
  /// **'Speak Details'**
  String get speakDetails;

  /// No description provided for @describeYourCraft.
  ///
  /// In en, this message translates to:
  /// **'Describe your craft'**
  String get describeYourCraft;

  /// No description provided for @recentlyAddedCrafts.
  ///
  /// In en, this message translates to:
  /// **'Recently Added Crafts'**
  String get recentlyAddedCrafts;

  /// No description provided for @listingsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Listings'**
  String listingsCount(int count);

  /// No description provided for @productKhadiStoleTitle.
  ///
  /// In en, this message translates to:
  /// **'Khadi Cotton Stole'**
  String get productKhadiStoleTitle;

  /// No description provided for @productKulhadCupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Kulhad Cups (Set of 6)'**
  String get productKulhadCupsTitle;

  /// No description provided for @aiVoiceAssisting.
  ///
  /// In en, this message translates to:
  /// **'AI VOICE ASSISTING • ACTIVE'**
  String get aiVoiceAssisting;

  /// No description provided for @activeLangBadge.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get activeLangBadge;

  /// No description provided for @listeningPleaseSpeak.
  ///
  /// In en, this message translates to:
  /// **'Listening... please speak'**
  String get listeningPleaseSpeak;

  /// No description provided for @demoVoiceTranscript.
  ///
  /// In en, this message translates to:
  /// **'“It\'s a handmade 6-inch clay diya, selling for ₹850.”'**
  String get demoVoiceTranscript;

  /// No description provided for @demoVoiceNote.
  ///
  /// In en, this message translates to:
  /// **'Natural terracotta finish, artisanal festive collection'**
  String get demoVoiceNote;

  /// No description provided for @tagItem.
  ///
  /// In en, this message translates to:
  /// **'Item: {value}'**
  String tagItem(String value);

  /// No description provided for @tagSize.
  ///
  /// In en, this message translates to:
  /// **'Size: {value}'**
  String tagSize(String value);

  /// No description provided for @tagPrice.
  ///
  /// In en, this message translates to:
  /// **'Price: {value}'**
  String tagPrice(String value);

  /// No description provided for @itemClayDiya.
  ///
  /// In en, this message translates to:
  /// **'Clay Diya'**
  String get itemClayDiya;

  /// No description provided for @sizeSixInch.
  ///
  /// In en, this message translates to:
  /// **'6 Inch'**
  String get sizeSixInch;

  /// No description provided for @step1Label.
  ///
  /// In en, this message translates to:
  /// **'1. Listening... (Voice captured)'**
  String get step1Label;

  /// No description provided for @step1Status.
  ///
  /// In en, this message translates to:
  /// **'Done ✓'**
  String get step1Status;

  /// No description provided for @step2Label.
  ///
  /// In en, this message translates to:
  /// **'2. Understanding product (AI analyzing...)'**
  String get step2Label;

  /// No description provided for @step2Status.
  ///
  /// In en, this message translates to:
  /// **'In Progress ⏳'**
  String get step2Status;

  /// No description provided for @step3Label.
  ///
  /// In en, this message translates to:
  /// **'3. Creating listing (Adding to catalog)...'**
  String get step3Label;

  /// No description provided for @step3Status.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get step3Status;

  /// No description provided for @pricingTitle.
  ///
  /// In en, this message translates to:
  /// **'Pricing'**
  String get pricingTitle;

  /// No description provided for @pricingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Smart AI Price Optimizer'**
  String get pricingSubtitle;

  /// No description provided for @pricingSmartPricingTitle.
  ///
  /// In en, this message translates to:
  /// **'Smart Pricing'**
  String get pricingSmartPricingTitle;

  /// No description provided for @pricingSmartPricingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'AI recommended optimal selling price'**
  String get pricingSmartPricingSubtitle;

  /// No description provided for @pricingProductLabel.
  ///
  /// In en, this message translates to:
  /// **'PRODUCT'**
  String get pricingProductLabel;

  /// No description provided for @pricingProductTitle.
  ///
  /// In en, this message translates to:
  /// **'Handcrafted Terracotta Carved Pot Set (4 pcs)'**
  String get pricingProductTitle;

  /// No description provided for @pricingProductCategory.
  ///
  /// In en, this message translates to:
  /// **'Terracotta Carved Pot Set (4 pcs)'**
  String get pricingProductCategory;

  /// No description provided for @pricingHighFestivalDemand.
  ///
  /// In en, this message translates to:
  /// **'HIGH FESTIVAL DEMAND'**
  String get pricingHighFestivalDemand;

  /// No description provided for @pricingPerPiece.
  ///
  /// In en, this message translates to:
  /// **'per piece'**
  String get pricingPerPiece;

  /// No description provided for @pricingFairPriceCertified.
  ///
  /// In en, this message translates to:
  /// **'100% Certified Artisan Fair-Price'**
  String get pricingFairPriceCertified;

  /// No description provided for @pricingMarketPriceRange.
  ///
  /// In en, this message translates to:
  /// **'Market Price Range ({min} – {max})'**
  String pricingMarketPriceRange(String min, String max);

  /// No description provided for @pricingBestMarginWinRate.
  ///
  /// In en, this message translates to:
  /// **'Best Margin & Win Rate'**
  String get pricingBestMarginWinRate;

  /// No description provided for @pricingLowCompetitor.
  ///
  /// In en, this message translates to:
  /// **'Low / Competitor'**
  String get pricingLowCompetitor;

  /// No description provided for @pricingRecommendedFairPrice.
  ///
  /// In en, this message translates to:
  /// **'Recommended Fair Price'**
  String get pricingRecommendedFairPrice;

  /// No description provided for @pricingHighPremium.
  ///
  /// In en, this message translates to:
  /// **'High / Premium'**
  String get pricingHighPremium;

  /// No description provided for @pricingCostBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Cost Breakdown (Where does the money go?)'**
  String get pricingCostBreakdownTitle;

  /// No description provided for @pricingCraftsmanshipTitle.
  ///
  /// In en, this message translates to:
  /// **'Craftsmanship & Raw Materials'**
  String get pricingCraftsmanshipTitle;

  /// No description provided for @pricingCraftsmanshipSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clay, glazes, kiln fire'**
  String get pricingCraftsmanshipSubtitle;

  /// No description provided for @pricingPlatformFeeTitle.
  ///
  /// In en, this message translates to:
  /// **'Platform & Safe Packaging Fee'**
  String get pricingPlatformFeeTitle;

  /// No description provided for @pricingPlatformFeeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Platform & packing fee'**
  String get pricingPlatformFeeSubtitle;

  /// No description provided for @pricingDirectProfitTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Direct Profit in Pocket'**
  String get pricingDirectProfitTitle;

  /// No description provided for @pricingDirectProfitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Direct Profit in Your Pocket'**
  String get pricingDirectProfitSubtitle;

  /// No description provided for @pricingNetMargin.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Net Margin'**
  String pricingNetMargin(int percent);

  /// No description provided for @pricingAiAdvisorTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Business Advisor'**
  String get pricingAiAdvisorTitle;

  /// No description provided for @pricingAiAdvisorMessage.
  ///
  /// In en, this message translates to:
  /// **'Festival demand is rising. ₹850 gives you a healthy ₹280 margin per item while staying 12% more competitive than machine-made alternatives.'**
  String get pricingAiAdvisorMessage;

  /// No description provided for @pricingDemandLabel.
  ///
  /// In en, this message translates to:
  /// **'DEMAND'**
  String get pricingDemandLabel;

  /// No description provided for @pricingDemandHigh.
  ///
  /// In en, this message translates to:
  /// **'High ↑'**
  String get pricingDemandHigh;

  /// No description provided for @pricingDemandSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Peak festive sales season'**
  String get pricingDemandSubtitle;

  /// No description provided for @pricingGrowthLabel.
  ///
  /// In en, this message translates to:
  /// **'GROWTH'**
  String get pricingGrowthLabel;

  /// No description provided for @pricingGrowthSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Vs. previous month'**
  String get pricingGrowthSubtitle;

  /// No description provided for @pricingConfirmedButton.
  ///
  /// In en, this message translates to:
  /// **'{price} Confirmed!'**
  String pricingConfirmedButton(String price);

  /// No description provided for @pricingAcceptButton.
  ///
  /// In en, this message translates to:
  /// **'Accept Recommended {price}'**
  String pricingAcceptButton(String price);

  /// No description provided for @pricingCustomVoiceButton.
  ///
  /// In en, this message translates to:
  /// **'Custom Price / Enter by Voice'**
  String get pricingCustomVoiceButton;

  /// No description provided for @pricingVoiceSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Speak Now'**
  String get pricingVoiceSheetTitle;

  /// No description provided for @pricingVoiceSheetExample.
  ///
  /// In en, this message translates to:
  /// **'Ex: “Set price to 880 rupees”'**
  String get pricingVoiceSheetExample;

  /// No description provided for @pricingVoiceApplyButton.
  ///
  /// In en, this message translates to:
  /// **'Apply Custom Price ({price})'**
  String pricingVoiceApplyButton(String price);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
