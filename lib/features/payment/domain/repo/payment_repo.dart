import '../../data/models/payment_model.dart';

abstract class PaymentRepo {
  Future<PaymentModel?> getShopperResult({
    required String id,
    required int type,
  });

  Future<String?> getCheckOutId({
    required String id,
    required int type,
    required String cardBrand,
    String? customerIp,
    String? paymentSignature,
  });
}
