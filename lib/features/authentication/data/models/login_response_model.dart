class UserData {
  final UserModel? user;
  final String? token;

  UserData({this.user, this.token});

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      token: json['token'],
    );
  }
}

class UserModel {
  final String? id;
  final String? crmUserId;

  UserModel({this.id, this.crmUserId});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'],
      crmUserId: json['crmUserId'],
    );
  }
}