class LoginRequest {
  String? password;
  String? username;

  LoginRequest({this.password, this.username});

  LoginRequest.fromJson(Map<String, dynamic> json) {
    if (json["password"] is String) {
      password = json["password"];
    }
    if (json["username"] is String) {
      username = json["username"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["password"] = password;
    _data["username"] = username;

    return _data;
  }
}
