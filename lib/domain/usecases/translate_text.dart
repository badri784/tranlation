/// Use case: translate a block of text.
///
/// Encapsulates the single business rule of "translate text" including
/// input validation. This keeps validation logic out of the UI layer
/// and makes it independently testable.
library;

import 'package:translations/core/constants/app_constants.dart';
import 'package:translations/core/errors/failures.dart';
import 'package:translations/core/result/result.dart';
import 'package:translations/domain/entities/translation.dart';
import 'package:translations/domain/repositories/translation_repository.dart';

/// Orchestrates a single translation request with input validation.
class TranslateText {
  final TranslationRepository _repository;

  /// Creates the use case with its required [TranslationRepository].
  const TranslateText(this._repository);

  /// Executes the translation.
  ///
  /// Validates that [text] is non-empty and within [kMaxCharacterLimit]
  /// before delegating to the repository.
  Future<Result<Translation>> call({
    required String text,
    required String sourceLang,
    required String targetLang,
  }) async {
    // ── Input validation ──────────────────────────────────
    final trimmedText = text.trim();

    if (trimmedText.isEmpty) {
      return const Error(InputFailure('Please enter some text to translate.'));
    }

    if (trimmedText.length > kMaxCharacterLimit) {
      return Error(
        InputFailure(
          'Text exceeds the maximum limit of $kMaxCharacterLimit characters.',
        ),
      );
    }

    // ── Delegate to repository ────────────────────────────
    return _repository.translate(
      text: trimmedText,
      sourceLang: sourceLang,
      targetLang: targetLang,
    );
  }
}
