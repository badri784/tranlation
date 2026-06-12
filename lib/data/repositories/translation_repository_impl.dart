/// Concrete implementation of [TranslationRepository].
///
/// Bridges the domain layer's abstract contract with the data layer's
/// remote data source. Catches exceptions and wraps them in typed
/// [Failure] objects so the domain/presentation layers never deal
/// with raw exceptions.
library;

import 'dart:io';

import 'package:translations/core/errors/failures.dart';
import 'package:translations/core/result/result.dart';
import 'package:translations/data/datasources/translation_remote_datasource.dart';
import 'package:translations/domain/entities/translation.dart';
import 'package:translations/domain/repositories/translation_repository.dart';

/// Repository that fetches translations from a remote API.
class TranslationRepositoryImpl implements TranslationRepository {
  final TranslationRemoteDataSource _remoteDataSource;

  const TranslationRepositoryImpl({
    required TranslationRemoteDataSource remoteDataSource,
  }) : _remoteDataSource = remoteDataSource;

  @override
  Future<Result<Translation>> translate({
    required String text,
    required String sourceLang,
    required String targetLang,
  }) async {
    try {
      final result = await _remoteDataSource.translate(
        text: text,
        sourceLang: sourceLang,
        targetLang: targetLang,
      );
      return Success(result);
    } on SocketException {
      return const Error(NetworkFailure());
    } on FormatException catch (e) {
      return Error(ServerFailure('Invalid API response: ${e.message}'));
    } catch (e) {
      return Error(ServerFailure(e.toString()));
    }
  }
}
