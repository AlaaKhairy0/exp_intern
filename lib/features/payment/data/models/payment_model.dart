class PaymentModel {
  final int? gateway;
  final PaymentCredentials? paymentCredentials;
  final bool? isBankTransferAvailable;
  final List<PaymentMethod> paymentMethods;

  PaymentModel({
    this.gateway,
    this.paymentCredentials,
    this.isBankTransferAvailable,
    this.paymentMethods = const [],
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      gateway: json['gatway'] as int?,
      paymentCredentials: json['paymentCredintials'] != null
          ? PaymentCredentials.fromJson(json['paymentCredintials'])
          : null,
      isBankTransferAvailable: json['isbankTransferAvailable'] as bool?,
      paymentMethods: json['paymentMethods'] != null
          ? List<PaymentMethod>.from(
        json['paymentMethods'].map((x) => PaymentMethod.fromJson(x)),
      )
          : const [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'gatway': gateway,
      'paymentCredintials': paymentCredentials?.toJson(),
      'isbankTransferAvailable': isBankTransferAvailable,
      'paymentMethods': List<dynamic>.from(paymentMethods.map((x) => x.toJson())),
    };
  }
}

class PaymentCredentials {
  final String? contactId;
  final String? contactName;
  final String? sequenceNumber;
  final double? finalPrice;

  PaymentCredentials({
    this.contactId,
    this.contactName,
    this.sequenceNumber,
    this.finalPrice,
  });

  factory PaymentCredentials.fromJson(Map<String, dynamic> json) {
    return PaymentCredentials(
      contactId: json['contactId'] as String?,
      contactName: json['contactName'] as String?,
      sequenceNumber: json['sequenceNumber'] as String?,
      finalPrice: (json['finalPrice'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'contactId': contactId,
      'contactName': contactName,
      'sequenceNumber': sequenceNumber,
      'finalPrice': finalPrice,
    };
  }
}

class PaymentMethod {
  final String? brandName;
  final String? imageUrl;
  final String? imageDark;
  final int? order;

  PaymentMethod({
    this.brandName,
    this.imageUrl,
    this.imageDark,
    this.order,
  });

  factory PaymentMethod.fromJson(Map<String, dynamic> json) {
    return PaymentMethod(
      brandName: json['brandName'] as String?,
      imageUrl: json['imageUrl'] as String?,
      imageDark: json['imageDark'] as String?,
      order: json['order'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'brandName': brandName,
      'imageUrl': imageUrl,
      'imageDark': imageDark,
      'order': order,
    };
  }
}