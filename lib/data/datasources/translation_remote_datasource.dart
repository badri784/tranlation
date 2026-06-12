/// Remote data source for the MyMemory Translation API.
///
/// Handles raw HTTP communication. Any networking concerns (headers,
/// URL encoding, status-code checks) are isolated here so the
/// repository and domain layers stay clean.
library;

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:translations/core/constants/app_constants.dart';
import 'package:translations/data/models/translation_model.dart';

// ─────────────────────────────────────────────────────
//  Abstract interface
// ─────────────────────────────────────────────────────

/// Contract for fetching translations from a remote server.
abstract class TranslationRemoteDataSource {
  /// Fetches a translation for [text] from [sourceLang] to [targetLang].
  ///
  /// Throws an [Exception] on network or parsing failures.
  Future<TranslationModel> translate({
    required String text,
    required String sourceLang,
    required String targetLang,
  });
}

// ─────────────────────────────────────────────────────
//  Implementation
// ─────────────────────────────────────────────────────

/// Concrete implementation using the MyMemory REST API.
class TranslationRemoteDataSourceImpl implements TranslationRemoteDataSource {
  final http.Client _client;

  /// Accepts an [http.Client] so it can be easily mocked in tests.
  TranslationRemoteDataSourceImpl({required http.Client client})
      : _client = client;

  @override
  Future<TranslationModel> translate({
    required String text,
    required String sourceLang,
    required String targetLang,
  }) async {
    final uri = Uri.parse(kApiBaseUrl).replace(
      queryParameters: {
        'q': text,
        'langpair': '$sourceLang|$targetLang',
      },
    );

    final response = await _client.get(uri);

    if (response.statusCode != 200) {
      throw Exception(
        'Translation API returned status ${response.statusCode}',
      );
    }

    final jsonBody = json.decode(response.body) as Map<String, dynamic>;

    // MyMemory returns responseStatus inside the JSON body as well.
    final apiStatus = jsonBody['responseStatus'] as int?;
    if (apiStatus != null && apiStatus != 200) {
      throw Exception(
        'Translation API error: ${jsonBody['responseDetails'] ?? 'Unknown'}',
      );
    }

    return TranslationModel.fromJson(
      jsonBody,
      sourceLanguage: sourceLang,
      targetLanguage: targetLang,
    );
  }
}
