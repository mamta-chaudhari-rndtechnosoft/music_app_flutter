class LoginResponseModel {
  final String success;
  final String loginSuccess;
  final String message;
  final String userId;
  final String userName;
  final String email;
  final String phone;
  final String image;
  final String userSessionName;
  final bool isDeviceLimitReached;

  LoginResponseModel({
    required this.success,
    required this.loginSuccess,
    required this.message,
    required this.userId,
    required this.userName,
    required this.email,
    required this.phone,
    required this.image,
    required this.userSessionName,
    required this.isDeviceLimitReached,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    return LoginResponseModel(
      success: json["success"] ?? "0",
      loginSuccess: json["loginSuccess"] ?? "0",
      message: json["msg"] ?? "",
      userId: json["user_id"] ?? "",
      userName: json["user_name"] ?? "",
      email: json["email"] ?? "",
      phone: json["phone"] ?? "",
      image: json["image"] ?? "",
      userSessionName: json["user_session_name"] ?? "",
      isDeviceLimitReached: json["isDeviceLimitReached"] == true,
    );
  }
}
