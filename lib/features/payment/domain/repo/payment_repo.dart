import 'package:dartz/dartz.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';

import '../../data/models/payment_model.dart';

abstract class PaymentRepo {

  Future<Either<Failure, PaymentModel>> getShopperResult({
    required String id,
    required int type,
  });
  Future<Either<Failure, String>> getCheckOutId({
    required String id,
    required int type,
    required String cardBrand,
    String? customerIp,
    String? paymentSignature,
  });
}
