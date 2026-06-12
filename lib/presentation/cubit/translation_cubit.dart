/// Cubit that manages translation business logic and state.
///
/// Sits between the presentation widgets and the domain use case.
/// All user actions (translate, swap, clear) flow through here.
library;

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:translations/core/result/result.dart';
import 'package:translations/domain/usecases/translate_text.dart';
import 'package:translations/presentation/cubit/translation_state.dart';

/// Manages translation state and delegates work to [TranslateText].
class TranslationCubit extends Cubit<TranslationState> {
  final TranslateText _translateText;

  TranslationCubit({required TranslateText translateText})
      : _translateText = translateText,
        super(const TranslationState());

  /// Updates the input text in state (called on every keystroke).
  void updateInput(String text) {
    emit(state.copyWith(
      inputText: text,
      errorMessage: () => null,
    ));
  }

  /// Swaps source and target languages.
  ///
  /// If there is already translated text, it becomes the new input
  /// and the old input becomes the translated text — giving an
  /// instant "reverse" experience.
  void swapLanguages() {
    emit(state.copyWith(
      sourceLanguage: state.targetLanguage,
      targetLanguage: state.sourceLanguage,
      inputText: state.translatedText.isNotEmpty
          ? state.translatedText
          : state.inputText,
      translatedText: state.translatedText.isNotEmpty
          ? state.inputText
          : state.translatedText,
      errorMessage: () => null,
    ));
  }

  /// Clears all input and output text.
  void clearAll() {
    emit(state.copyWith(
      inputText: '',
      translatedText: '',
      errorMessage: () => null,
    ));
  }

  /// Triggers a translation of the current input text.
  Future<void> translate() async {
    if (state.inputText.trim().isEmpty) return;

    emit(state.copyWith(
      isLoading: true,
      errorMessage: () => null,
    ));

    final result = await _translateText(
      text: state.inputText,
      sourceLang: state.sourceLanguage,
      targetLang: state.targetLanguage,
    );

    switch (result) {
      case Success(:final data):
        emit(state.copyWith(
          translatedText: data.translatedText,
          isLoading: false,
        ));
      case Error(:final failure):
        emit(state.copyWith(
          isLoading: false,
          errorMessage: () => failure.message,
        ));
    }
  }
}
