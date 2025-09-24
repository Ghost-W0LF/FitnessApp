import 'package:community_alarm/base/models/api_error.dart';
import 'package:community_alarm/network/api_error_utils.dart';

/// Base Result class
/// [S] represents the type of the success value
/// [E] should be [Exception] or a subclass of it
sealed class Result<S, E extends Exception> {
  const Result();
}

final class Success<S, E extends Exception> extends Result<S, E> {
  const Success(this.value);
  final S value;
}

final class Failure<S, E extends Exception> extends Result<S, E> {
  final E exception;
  final ApiError? apiError; // Assuming ApiError is a class you've defined

  // Normal constructor
  const Failure(this.exception) : apiError = null;

  // Factory constructor
  factory Failure.fromException(E exception) {
    ApiError error = ApiErrorUtils.getApiError(exception);
    // Assuming ApiErrorUtils.getApiError returns an ApiError instance
    return Failure<S, E>._internal(exception, error);
  }

  // Private named constructor used by the factory
  const Failure._internal(this.exception, this.apiError);
}
