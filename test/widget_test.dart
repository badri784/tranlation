// Basic smoke test for the translation app.
//
// Verifies that the app launches and displays
// the core UI elements without crashing.

import 'package:flutter_test/flutter_test.dart';

import 'package:translations/app.dart';
import 'package:translations/domain/entities/translation.dart';
import 'package:translations/domain/repositories/translation_repository.dart';
import 'package:translations/domain/usecases/translate_text.dart';
import 'package:translations/core/result/result.dart';

/// A fake repository for testing that returns a fixed translation.
class FakeTranslationRepository implements TranslationRepository {
  @override
  Future<Result<Translation>> translate({
    required String text,
    required String sourceLang,
    required String targetLang,
  }) async {
    return const Success(Translation(
      translatedText: 'مرحبا',
      sourceLanguage: 'en',
      targetLanguage: 'ar',
    ));
  }
}

void main() {
  testWidgets('App launches and shows Translator title', (
    WidgetTester tester,
  ) async {
    final useCase = TranslateText(FakeTranslationRepository());

    await tester.pumpWidget(TranslationApp(translateText: useCase));

    expect(find.text('Translator'), findsOneWidget);
    expect(find.text('EN ↔ AR'), findsOneWidget);
  });
}
