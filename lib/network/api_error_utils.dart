import 'package:community_alarm/base/base.dart';

class ApiErrorUtils {
  /// Parse [Exception] to [ApiError]
  /// Note: This method is not complete, you can add more cases as per your need
  /// Do not send null [ApiError] value
  static ApiError getApiError(dynamic error) {
    if (error is ApiError) {
      return error;
    }
    return ApiError(message: error.toString());
  }
}
