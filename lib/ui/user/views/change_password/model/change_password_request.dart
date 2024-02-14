import 'dart:convert';

ChangePasswordRequest changePasswordRequestFromJson(String str) =>
    ChangePasswordRequest.fromJson(json.decode(str));

String changePasswordRequestToJson(ChangePasswordRequest data) =>
    json.encode(data.toJson());

class ChangePasswordRequest {
  String currentPassword;
  String newPassword;
  String reNewPassword;

  ChangePasswordRequest({
    required this.currentPassword,
    required this.newPassword,
    required this.reNewPassword,
  });

  ChangePasswordRequest copyWith({
    String? currentPassword,
    String? newPassword,
    String? reNewPassword,
  }) =>
      ChangePasswordRequest(
        currentPassword: currentPassword ?? this.currentPassword,
        newPassword: newPassword ?? this.newPassword,
        reNewPassword: reNewPassword ?? this.reNewPassword,
      );

  factory ChangePasswordRequest.fromJson(Map<String, dynamic> json) =>
      ChangePasswordRequest(
        currentPassword: json["current_password"],
        newPassword: json["new_password"],
        reNewPassword: json["re_new_password"],
      );

  Map<String, dynamic> toJson() => {
        "current_password": currentPassword,
        "new_password": newPassword,
        "re_new_password": reNewPassword,
      };
}
