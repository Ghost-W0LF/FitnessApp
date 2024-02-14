class ApiError {
  final String? message;
  final int? code;

  ApiError({this.message, this.code});

  factory ApiError.fromJson(Map<String, dynamic> json) {
    return ApiError(message: json['message'], code: json['code']);
  }
}
