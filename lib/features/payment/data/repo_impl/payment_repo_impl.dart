import 'package:injectable/injectable.dart';

import '../../domain/repo/payment_repo.dart';
import '../data_source/payment_data_source.dart';
import '../models/payment_model.dart';

@LazySingleton(as: PaymentRepo)
class PaymentRepoImpl implements PaymentRepo {
  final PaymentDataSource _paymentDataSource;

  PaymentRepoImpl(this._paymentDataSource);

  @override
  Future<PaymentModel?> getShopperResult({
    required String id,
    required int type,
  }) async {
    return await _paymentDataSource.getShopperResult(
      id: id,
      type: type,
    );
  }

  @override
  Future<String?> getCheckOutId({
    required String id,
    required int type,
    required String cardBrand,
    String? customerIp,
    String? paymentSignature,
  }) async {
    return await _paymentDataSource.getCheckOutId(
      id: id,
      type: type,
      cardBrand: cardBrand,
      customerIp: customerIp,
      paymentSignature: paymentSignature,
    );
  }
}