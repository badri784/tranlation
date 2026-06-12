/// Application root widget.
///
/// Configures [MaterialApp] with the dark glassmorphism theme and
/// provides the [TranslationCubit] to the widget tree via [BlocProvider].
library;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:translations/core/theme/app_theme.dart';
import 'package:translations/presentation/cubit/translation_cubit.dart';
import 'package:translations/presentation/pages/translation_page.dart';
import 'package:translations/domain/usecases/translate_text.dart';

/// Root widget that bootstraps the app with theming and DI.
class TranslationApp extends StatelessWidget {
  /// The [TranslateText] use case injected from [main].
  final TranslateText translateText;

  const TranslationApp({super.key, required this.translateText});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Translator — EN ↔ AR',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: BlocProvider(
        create: (_) => TranslationCubit(translateText: translateText),
        child: const TranslationPage(),
      ),
    );
  }
}
