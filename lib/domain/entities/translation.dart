/// Translation entity — the core business object.
///
/// This is a pure domain object with no dependency on data-layer
/// details (JSON, API responses, etc.).
library;

import 'package:equatable/equatable.dart';

/// Represents a completed translation result.
class Translation extends Equatable {
  /// The translated text produced by the API.
  final String translatedText;

  /// ISO 639-1 code of the source language (e.g., `en`).
  final String sourceLanguage;

  /// ISO 639-1 code of the target language (e.g., `ar`).
  final String targetLanguage;

  const Translation({
    required this.translatedText,
    required this.sourceLanguage,
    required this.targetLanguage,
  });

  @override
  List<Object?> get props => [
        translatedText,
        sourceLanguage,
        targetLanguage,
      ];
}
