/// App-wide constants for शिल्पkaar (Voice-First Artisan OS)
abstract class AppConstants {
  static const String appName = 'शिल्पkaar';
  static const String appTagline = 'Bolke Becho - Apni Kala ko Digital Banao';

  // UX Rules for Low Digital Literacy (44px+ minimum touch target)
  static const double minTouchTargetSize = 48.0;
  static const double cardBorderRadius = 16.0;
  static const double buttonBorderRadius = 12.0;

  // Supported Vernacular Languages (Bhashini SDK)
  static const List<Map<String, String>> supportedLanguages = [
    {'code': 'hi', 'name': 'हिंदी (Hindi)'},
    {'code': 'bho', 'name': 'भोजपुरी (Bhojpuri)'},
    {'code': 'mr', 'name': 'मराठी (Marathi)'},
    {'code': 'bn', 'name': 'বাংলা (Bengali)'},
    {'code': 'ta', 'name': 'தமிழ் (Tamil)'},
    {'code': 'en', 'name': 'English'},
  ];

  // Craft Categories
  static const List<String> defaultCraftCategories = [
    'Kumhar (Pottery)',
    'Bunkar (Weaving/Textiles)',
    'Chittera (Painting)',
    'Dhatu Kala (Metalcraft)',
    'Kaashth Kala (Woodcraft)',
    'Charm Kala (Leatherwork)',
  ];
}
