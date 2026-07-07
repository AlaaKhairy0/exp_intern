class BaseResponseModel<T> {
  final int? status;
  final String? message;
  final String? code;
  final String? location;
  final T? data;

  BaseResponseModel({
    this.status,
    this.message,
    this.code,
    this.location,
    this.data,
  });

  factory BaseResponseModel.fromJson(
      Map<String, dynamic> json,
      T Function(dynamic) fromJsonT,
      ) {
    return BaseResponseModel<T>(
      status: json['status'],
      message: json['message'],
      code: json['code'],
      location: json['location'],
      data: json['data'] != null ? fromJsonT(json['data']) : null,
    );
  }
}