class UserData {
  final UserModel? user;
  final TokenModel? token;

  UserData({this.user, this.token});

  factory UserData.fromJson(Map<String, dynamic> json) {
    return UserData(
      user: json['user'] != null ? UserModel.fromJson(json['user']) : null,
      token: json['token'] != null ? TokenModel.fromJson(json['token']) : null,
    );
  }
}

class UserModel {
  final String? userName;
  final bool? phoneNumberConfirmed;
  final int? accountType;
  final String? crmUserId;
  final String? id;
  final String? email;
  final String? phoneNumber;
  final String? otherMobilePhone;
  final String? image;
  final String? createdBy;
  final String? createdOn;
  final String? modifiedBy;
  final String? modifiedOn;
  final bool? isDeleted;
  final bool? isDeactivated;
  final String? name;
  final String? deletedOn;
  final String? deletedBy;
  final String? ownerId;
  final String? owner;
  final String? securityStamp;

  UserModel({
    this.userName,
    this.phoneNumberConfirmed,
    this.accountType,
    this.crmUserId,
    this.id,
    this.email,
    this.phoneNumber,
    this.otherMobilePhone,
    this.image,
    this.createdBy,
    this.createdOn,
    this.modifiedBy,
    this.modifiedOn,
    this.isDeleted,
    this.isDeactivated,
    this.name,
    this.deletedOn,
    this.deletedBy,
    this.ownerId,
    this.owner,
    this.securityStamp,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userName: json['userName'] as String?,
      phoneNumberConfirmed: json['phoneNumberConfirmed'] as bool?,
      accountType: json['accountType'] as int?,
      crmUserId: json['crmUserId'] as String?,
      id: json['id'] as String?,
      email: json['email'] as String?,
      phoneNumber: json['phoneNumber'] as String?,
      otherMobilePhone: json['otherMobilePhone'] as String?,
      image: json['image'] as String?,
      createdBy: json['createdBy'] as String?,
      createdOn: json['createdOn'] as String?,
      modifiedBy: json['modifiedBy'] as String?,
      modifiedOn: json['modifiedOn'] as String?,
      isDeleted: json['isDeleted'] as bool?,
      isDeactivated: json['isDeactivated'] as bool?,
      name: json['name'] as String?,
      deletedOn: json['deletedOn'] as String?,
      deletedBy: json['deletedBy'] as String?,
      ownerId: json['ownerId'] as String?,
      owner: json['owner'] as String?,
      securityStamp: json['securityStamp'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'phoneNumberConfirmed': phoneNumberConfirmed,
      'accountType': accountType,
      'crmUserId': crmUserId,
      'id': id,
      'email': email,
      'phoneNumber': phoneNumber,
      'otherMobilePhone': otherMobilePhone,
      'image': image,
      'createdBy': createdBy,
      'createdOn': createdOn,
      'modifiedBy': modifiedBy,
      'modifiedOn': modifiedOn,
      'isDeleted': isDeleted,
      'isDeactivated': isDeactivated,
      'name': name,
      'deletedOn': deletedOn,
      'deletedBy': deletedBy,
      'ownerId': ownerId,
      'owner': owner,
      'securityStamp': securityStamp,
    };
  }
}

class TokenModel {
  final String? accessToken;
  final String? tokenType;
  final int? expiresIn;
  final String? roles;

  TokenModel({
    this.accessToken,
    this.tokenType,
    this.expiresIn,
    this.roles,
  });

  factory TokenModel.fromJson(Map<String, dynamic> json) {
    return TokenModel(
      accessToken: json['access_token'] as String?,
      tokenType: json['token_type'] as String?,
      expiresIn: json['expires_in'] as int?,
      roles: json['roles'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'access_token': accessToken,
      'token_type': tokenType,
      'expires_in': expiresIn,
      'roles': roles,
    };
  }
}