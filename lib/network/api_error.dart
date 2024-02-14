class ApiError {
  String? message;
  String? errorDescription;

  ApiError({this.errorDescription, this.message});

  ApiError.fromJson(Map<String, dynamic> json) {
    errorDescription = json['ErrorDescription'];
    message = json['Message'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Message'] = message;
    data['ErrorDescription'] = errorDescription;
    return data;
  }
}
