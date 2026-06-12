/// Application entry point and dependency injection setup.
///
/// Creates the full dependency chain:
///   http.Client → RemoteDataSource → Repository → UseCase → App
///
/// This "composition root" pattern keeps all object creation in one
/// place, making it trivial to swap implementations for testing.
library;

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:translations/app.dart';
import 'package:translations/data/datasources/translation_remote_datasource.dart';
import 'package:translations/data/repositories/translation_repository_impl.dart';
import 'package:translations/domain/usecases/translate_text.dart';

void main() {
  // ── Dependency injection (composition root) ─────────
  final httpClient = http.Client();

  final remoteDataSource = TranslationRemoteDataSourceImpl(
    client: httpClient,
  );

  final repository = TranslationRepositoryImpl(
    remoteDataSource: remoteDataSource,
  );

  final translateText = TranslateText(repository);

  // ── Launch ──────────────────────────────────────────
  runApp(TranslationApp(translateText: translateText));
}
