/// API Endpoints for microservices architecture
abstract class ApiEndpoints {
  static const String baseUrl = 'https://api.shilpkar.gov.in/v1';

  // // Voice Engine (Bhashini + Whisper Large v3)
  // static const String voiceASR = '$baseUrl/voice/asr';
  // static const String voiceTTS = '$baseUrl/voice/tts';
  // static const String voiceTranslate = '$baseUrl/voice/translate';

  // // AI Image Studio (BiRefNet + IC-Light + Imagen 3)
  // static const String removeBackground = '$baseUrl/studio/remove-bg';
  // static const String generateLifestyle = '$baseUrl/studio/lifestyle';
  // static const String upscaleImage = '$baseUrl/studio/upscale';

  // // NLP Auto-Cataloger (Llama 4 Maverick 17B)
  // static const String generateCatalog = '$baseUrl/cataloger/generate';

  // // Dynamic Pricing Engine (XGBoost + Prophet + ONDC Scraping)
  // static const String calculatePricing = '$baseUrl/pricing/calculate';
  // static const String marketDemandTrends = '$baseUrl/pricing/trends';

  // // Publisher Service (ONDC / GeM / Amazon SP-API / Flipkart)
  // static const String publishONDC = '$baseUrl/publisher/ondc';
  // static const String publishGeM = '$baseUrl/publisher/gem';
  // static const String publishAmazon = '$baseUrl/publisher/amazon';

  // // Buyer Matching (Qdrant Vector DB)
  // static const String buyerMatch = '$baseUrl/buyers/match';
  // static const String buyerHeatmap = '$baseUrl/buyers/heatmap';
}
