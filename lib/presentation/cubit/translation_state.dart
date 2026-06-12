/// Immutable states for the translation feature.
///
/// Uses [Equatable] so the Cubit only emits when state actually
/// changes, preventing unnecessary rebuilds.
library;

import 'package:equatable/equatable.dart';
import 'package:translations/core/constants/app_constants.dart';

/// All possible states for the translation screen.
class TranslationState extends Equatable {
  /// The language code being translated FROM.
  final String sourceLanguage;

  /// The language code being translated TO.
  final String targetLanguage;

  /// The user's raw input text.
  final String inputText;

  /// The translated output text (empty until a translation completes).
  final String translatedText;

  /// Whether a translation request is currently in-flight.
  final bool isLoading;

  /// An error message to display, or `null` if no error.
  final String? errorMessage;

  const TranslationState({
    this.sourceLanguage = kLanguageEnglish,
    this.targetLanguage = kLanguageArabic,
    this.inputText = '',
    this.translatedText = '',
    this.isLoading = false,
    this.errorMessage,
  });

  /// Creates a copy of this state with the given fields replaced.
  TranslationState copyWith({
    String? sourceLanguage,
    String? targetLanguage,
    String? inputText,
    String? translatedText,
    bool? isLoading,
    String? Function()? errorMessage,
  }) {
    return TranslationState(
      sourceLanguage: sourceLanguage ?? this.sourceLanguage,
      targetLanguage: targetLanguage ?? this.targetLanguage,
      inputText: inputText ?? this.inputText,
      translatedText: translatedText ?? this.translatedText,
      isLoading: isLoading ?? this.isLoading,
      errorMessage:
          errorMessage != null ? errorMessage() : this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        sourceLanguage,
        targetLanguage,
        inputText,
        translatedText,
        isLoading,
        errorMessage,
      ];
}
