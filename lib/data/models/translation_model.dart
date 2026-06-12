/// Data model for API translation responses.
///
/// Extends the domain [Translation] entity and adds JSON
/// deserialization logic specific to the MyMemory API response format.
library;

import 'package:translations/domain/entities/translation.dart';

/// Concrete model that knows how to parse MyMemory API JSON.
///
/// Example API response:
/// ```json
/// {
///   "responseData": {
///     "translatedText": "مرحبا",
///     "match": 1.0
///   },
///   "responseStatus": 200
/// }
/// ```
class TranslationModel extends Translation {
  /// Confidence score from the API (0.0 – 1.0).
  final double match;

  const TranslationModel({
    required super.translatedText,
    required super.sourceLanguage,
    required super.targetLanguage,
    this.match = 0.0,
  });

  /// Creates a [TranslationModel] from the MyMemory API JSON response.
  ///
  /// Throws a [FormatException] if the expected keys are missing.
  factory TranslationModel.fromJson(
    Map<String, dynamic> json, {
    required String sourceLanguage,
    required String targetLanguage,
  }) {
    final responseData = json['responseData'] as Map<String, dynamic>?;

    if (responseData == null) {
      throw FormatException(
        'Missing "responseData" in API response: $json',
      );
    }

    return TranslationModel(
      translatedText: responseData['translatedText'] as String? ?? '',
      match: (responseData['match'] as num?)?.toDouble() ?? 0.0,
      sourceLanguage: sourceLanguage,
      targetLanguage: targetLanguage,
    );
  }
}
