import 'package:dartz/dartz.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';
import 'package:exp_intern_app/features/payment/data/data_source/payment_data_source.dart';
import 'package:exp_intern_app/features/payment/data/models/payment_model.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/network/error/exception.dart';
import '../../../../../core/network/error/repo_error_handler.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../domain/repo/payment_repo.dart';

@LazySingleton(as: PaymentRepo)
class PaymentRepoImpl implements PaymentRepo {
  final PaymentDataSource _dataSource;

  PaymentRepoImpl(this._dataSource);

  @override
  Future<Either<Failure, PaymentModel>> getShopperResult({
    required String id,
    required int type,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getShopperResult(id: id, type: type);

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }

  @override
  Future<Either<Failure, String>> getCheckOutId({
    required String id,
    required int type,
    required String cardBrand,
    String? customerIp,
    String? paymentSignature,
  }) {
    return repositoryHandler(() async {
      final response = await _dataSource.getCheckOutId(
        id: id,
        type: type,
        cardBrand: cardBrand,
        customerIp: customerIp,
        paymentSignature: paymentSignature
      );

      if (response.status == 200 && response.data != null) {
        return response.data!;
      } else {
        throw ServerException(
          response.message ?? LocaleKeys.auth_serverError.tr(),
        );
      }
    });
  }
}
