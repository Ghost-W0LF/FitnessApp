class TempTokenResponse {
  String? token;

  TempTokenResponse({this.token});

  TempTokenResponse.fromJson(Map<String, dynamic> json) {
    token = json["token"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["token"] = token;
    return _data;
  }

  TempTokenResponse copyWith({
    String? token,
  }) =>
      TempTokenResponse(
        token: token ?? this.token,
      );
}
