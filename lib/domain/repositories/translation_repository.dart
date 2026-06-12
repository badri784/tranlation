/// Abstract contract for the translation repository.
///
/// Defined in the domain layer so it has zero knowledge of how
/// translations are actually fetched (HTTP, local cache, etc.).
/// The data layer provides the concrete implementation.
library;

import 'package:translations/core/result/result.dart';
import 'package:translations/domain/entities/translation.dart';

/// Contract that any translation data source must fulfill.
abstract class TranslationRepository {
  /// Translates [text] from [sourceLang] to [targetLang].
  ///
  /// Returns a [Result] that is either a [Success] with the
  /// [Translation] entity, or an [Error] with a [Failure].
  Future<Result<Translation>> translate({
    required String text,
    required String sourceLang,
    required String targetLang,
  });
}
