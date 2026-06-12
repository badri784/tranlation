/// Failure types used throughout the application.
///
/// Provides a sealed hierarchy of failure classes so that error handling
/// is exhaustive and type-safe across all layers.
library;

import 'package:equatable/equatable.dart';

/// Base class for all failures in the application.
///
/// Using [Equatable] ensures failures can be compared by value,
/// which is useful for testing and Bloc state comparisons.
sealed class Failure extends Equatable {
  /// Human-readable error message.
  final String message;

  const Failure(this.message);

  @override
  List<Object?> get props => [message];
}

/// Failure originating from an API or server error.
final class ServerFailure extends Failure {
  const ServerFailure([super.message = 'An unexpected server error occurred.']);
}

/// Failure due to missing network connectivity.
final class NetworkFailure extends Failure {
  const NetworkFailure([
    super.message = 'No internet connection. Please check your network.',
  ]);
}

/// Failure caused by invalid user input.
final class InputFailure extends Failure {
  const InputFailure(super.message);
}
