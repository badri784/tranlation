/// A generic result type for operations that can either succeed or fail.
///
/// Uses a sealed class to force exhaustive handling of success and
/// failure cases at every call site.
library;

import 'package:translations/core/errors/failures.dart';

/// Sealed result type: either [Success] or [Error].
sealed class Result<T> {
  const Result();
}

/// Successful operation carrying a [data] payload.
final class Success<T> extends Result<T> {
  final T data;
  const Success(this.data);
}

/// Failed operation carrying a [Failure] describing what went wrong.
final class Error<T> extends Result<T> {
  final Failure failure;
  const Error(this.failure);
}
