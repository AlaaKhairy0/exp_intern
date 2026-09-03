import 'package:exp_intern_app/features/payment/domain/repo/payment_repo.dart';
import 'package:exp_intern_app/features/payment/presentation/cubit/payment_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hyperpay/flutter_hyperpay.dart';
import 'package:injectable/injectable.dart';

import '../../../../core/in_app_payment/in_app_payment_const.dart';
import '../../../../core/utility/request_status_enum.dart';

@injectable
class PaymentCubit extends Cubit<PaymentState> {
  final PaymentRepo _repo;
  final FlutterHyperpay flutterHyperpay;

  PaymentCubit(this._repo)
      : flutterHyperpay = FlutterHyperpay(
    lang: InAppPaymentSetting.getLang(),
    shopperResultUrl: InAppPaymentSetting.ShopperResultUrl,
    channeleName: InAppPaymentSetting.channel,
    paymentMode: PaymentMode.TEST,
  ),
        super(const PaymentState());

  Future<void> getShopperResult({required String id, required int type}) async {
    emit(state.copyWith(shopperResultStatus: RequestStatus.loading));

    final shopperResult = await _repo.getShopperResult(id: id, type: type);

    if (shopperResult != null) {
      emit(
        state.copyWith(
          shopperResultStatus: RequestStatus.success,
          shopperResult: shopperResult,
        ),
      );
    } else {
      emit(
        state.copyWith(
          shopperResultStatus: RequestStatus.error,
          errorMessage: 'فشل في جلب بيانات الدفع',
        ),
      );
    }
  }

  Future<void> getCheckOutId({
    required String id,
    required int type,
    required String cardBrand,
    String? customerIp,
    String? paymentSignature,
  }) async {
    emit(state.copyWith(checkOutIdStatus: RequestStatus.loading));

    final checkoutId = await _repo.getCheckOutId(
      id: id,
      type: type,
      cardBrand: cardBrand,
      customerIp: customerIp,
      paymentSignature: paymentSignature,
    );

    if (checkoutId != null && checkoutId.isNotEmpty) {
      emit(
        state.copyWith(
          checkOutIdStatus: RequestStatus.success,
          checkOutId: checkoutId,
        ),
      );
    } else {
      emit(
        state.copyWith(
          checkOutIdStatus: RequestStatus.error,
          errorMessage: 'فشل في جلب Checkout ID',
        ),
      );
    }
  }
}