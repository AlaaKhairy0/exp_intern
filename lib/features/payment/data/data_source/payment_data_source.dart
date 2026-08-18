import 'package:injectable/injectable.dart';

import '../../../../../core/base/base_response_model.dart';
import '../../../../../core/network/api_endpoints.dart';
import '../../../../../core/network/dio_client.dart';
import '../../../../../core/network/error/data_source_error_handler.dart';
import '../models/payment_model.dart';

abstract class PaymentDataSource {
  Future<BaseResponseModel<PaymentModel>> getShopperResult({
    required String id,
    required int type,
  });

  Future<BaseResponseModel<String>> getCheckOutId({
    required String id,
    required int type,
    required String cardBrand,
     String? paymentSignature,
     String? customerIp,
  });
}

@LazySingleton(as: PaymentDataSource)
class PaymentDataSourceImpl implements PaymentDataSource {
  final DioClient _dioClient;

  PaymentDataSourceImpl(this._dioClient);

  @override
  Future<BaseResponseModel<PaymentModel>> getShopperResult({
    required String id,
    required int type,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.shopperResult,
        queryParameters: {'id': id, 'type': type},
      );
      return BaseResponseModel<PaymentModel>.fromJson(
        response.data,
        (json) => PaymentModel.fromJson(json),
      );
    });
  }

  @override
  Future<BaseResponseModel<String>> getCheckOutId({
    required String id,
    required int type,
    required String cardBrand,
    String? customerIp,
    String? paymentSignature,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.checkOutId,
        queryParameters: {
          'id': id,
          'type': type,
          'CardBrand': cardBrand,
          'customerIP': customerIp?? '',
          'paymentSignature':paymentSignature?? ''
        },
      );
      return BaseResponseModel<String>.fromJson(
        response.data,
        (json) => json as String,
      );
    });
  }
}
