class LoginModel {
  String userName;
  String password;
  bool? rememberMe;
  String? autoFillCode;

  LoginModel({
    required this.userName,
    required this.password,
    this.rememberMe,
    this.autoFillCode,
  });
  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'password': password,
      'rememberMe': rememberMe,
      'autoFillCode': autoFillCode,
    };
  }
}
