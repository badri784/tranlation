/// Application-wide constants for the Translation app.
///
/// Centralizes API configuration, validation limits, and supported
/// language definitions to avoid magic strings and numbers.
library;

/// Base URL for the MyMemory Translation API.
const String kApiBaseUrl = 'https://api.mymemory.translated.net/get';

/// Maximum number of characters allowed per translation request.
const int kMaxCharacterLimit = 2000;

/// Supported language codes.
const String kLanguageEnglish = 'en';
const String kLanguageArabic = 'ar';

/// Display names for supported languages.
const Map<String, String> kLanguageNames = {
  kLanguageEnglish: 'English',
  kLanguageArabic: 'العربية',
};

/// Flag emojis for supported languages.
const Map<String, String> kLanguageFlags = {
  kLanguageEnglish: '🇺🇸',
  kLanguageArabic: '🇸🇦',
};
