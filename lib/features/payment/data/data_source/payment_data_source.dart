import 'dart:convert';
import 'package:injectable/injectable.dart';

import '../../../../core/services/app_services.dart';
import '../../../../core/utility/api_endpoints.dart';
import '../models/payment_model.dart';

abstract class PaymentDataSource {
  Future<PaymentModel?> getShopperResult({
    required String id,
    required int type,
  });

  Future<String?> getCheckOutId({
    required String id,
    required int type,
    required String cardBrand,
    String? paymentSignature,
    String? customerIp,
  });
}

@LazySingleton(as: PaymentDataSource)
class PaymentDataSourceImpl implements PaymentDataSource {
  @override
  Future<PaymentModel?> getShopperResult({
    required String id,
    required int type,
  }) async {
    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: '${ApiEndpoints.shopperResult}?id=$id&type=$type',
      body: null,
    );

    return responseData != null
        ? PaymentModel.fromJson(json.decode(responseData))
        : null;
  }

  @override
  Future<String?> getCheckOutId({
    required String id,
    required int type,
    required String cardBrand,
    String? paymentSignature,
    String? customerIp,
  }) async {
    String url = '${ApiEndpoints.checkOutId}?id=$id&type=$type&CardBrand=$cardBrand';
    if (paymentSignature != null) {
      url = '$url&paymentSignature=$paymentSignature';
    }

    final responseData = await AppService.callService(
      actionType: ActionType.get,
      apiName: url,
      body: null,
    );

    return responseData?.replaceAll('"', '');
  }
}