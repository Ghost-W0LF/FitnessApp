import 'dart:convert';

SignupRequest signupRequestfromJson(String str) =>
    SignupRequest.fromJson(json.decode(str));

String signupRequesttoJson(SignupRequest data) => json.encode(data.toJson());

class SignupRequest {
  String fullName;
  String email;
  String password;

  SignupRequest({
    required this.fullName,
    required this.email,
    required this.password,
  });

  factory SignupRequest.fromJson(Map<String, dynamic> json) => SignupRequest(
        fullName: json["full_name"],
        email: json["email"],
        password: json["password"],
      );

  Map<String, dynamic> toJson() => {
        "full_name": fullName,
        "email": email,
        "password": password,
      };
}
