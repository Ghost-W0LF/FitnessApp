class SignupResponse {
  String? fullName;
  String? email;
  int? id;
  String? token;
  bool? isPublisher;
  bool? isAuthor;
  bool? isOrganizer;

  SignupResponse({
    this.fullName,
    this.email,
    this.id,
    this.token,
    this.isPublisher,
    this.isAuthor,
    this.isOrganizer,
  });

  SignupResponse copyWith({
    String? fullName,
    String? email,
    int? id,
    String? token,
    bool? isPublisher,
    bool? isAuthor,
    bool? isOrganizer,
  }) =>
      SignupResponse(
        fullName: fullName ?? this.fullName,
        email: email ?? this.email,
        id: id ?? this.id,
        token: token ?? this.token,
        isPublisher: isPublisher ?? this.isPublisher,
        isAuthor: isAuthor ?? this.isAuthor,
        isOrganizer: isOrganizer ?? this.isOrganizer,
      );

  factory SignupResponse.fromJson(Map<String, dynamic> json) => SignupResponse(
        fullName: json["full_name"],
        email: json["email"],
        id: json["id"],
        token: json["token"],
        isPublisher: json["is_publisher"],
        isAuthor: json["is_author"],
        isOrganizer: json["is_organizer"],
      );

  Map<String, dynamic> toJson() => {
        "full_name": fullName,
        "email": email,
        "id": id,
        "token": token,
        "is_publisher": isPublisher,
        "is_author": isAuthor,
        "is_organizer": isOrganizer,
      };
}
