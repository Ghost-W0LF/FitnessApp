import 'package:dio/dio.dart';

class NetworkInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (err.response != null) {
      switch (err.response?.statusCode) {
        case 400:
          throw BadRequestException(err.requestOptions);
        case 401:
          throw UnauthorizedException(err.requestOptions);
        case 404:
          throw NotFoundException(err.requestOptions);
        case 409:
          throw ConflictException(err.requestOptions);
        case 500:
          throw InternalServerErrorException(err.requestOptions);
      }
    } else {
      switch (err.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw DeadlineExceededException(err.requestOptions);
        case DioExceptionType.cancel:
          break;
        case DioExceptionType.badCertificate:
          throw BadCertificateException(err.requestOptions);
        case DioExceptionType.unknown:
          throw NoInternetConnectionException(err.requestOptions);
        case DioExceptionType.badResponse:
          BadResponseException(err.requestOptions);
        case DioExceptionType.connectionError:
          ConnectionErrorException(err.requestOptions);
      }
    }

    return handler.next(err);
  }
}

class BadRequestException extends DioException {
  BadRequestException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'The credential you\'ve entered is incorrect.';
  }
}

class InternalServerErrorException extends DioException {
  InternalServerErrorException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Unknown error occurred, please try again later.';
  }
}

class ConflictException extends DioException {
  ConflictException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Conflict occurred';
  }
}

class UnauthorizedException extends DioException {
  UnauthorizedException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Access denied';
  }
}

class NotFoundException extends DioException {
  NotFoundException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'The requested information could not be found';
  }
}

class NoInternetConnectionException extends DioException {
  NoInternetConnectionException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'No internet connection detected, please try again.';
  }
}

class DeadlineExceededException extends DioException {
  DeadlineExceededException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'The connection has timed out, please try again.';
  }
}

class BadCertificateException extends DioException {
  BadCertificateException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Bad Certificate.';
  }
}

class BadResponseException extends DioException {
  BadResponseException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Bad Response.';
  }
}

class ConnectionErrorException extends DioException {
  ConnectionErrorException(RequestOptions r) : super(requestOptions: r);

  @override
  String toString() {
    return 'Connection error.';
  }
}
