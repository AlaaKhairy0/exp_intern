import 'package:exp_intern_app/features/payment/domain/repo/payment_repo.dart';
import 'package:exp_intern_app/features/payment/presentation/cubit/payment_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hyperpay/flutter_hyperpay.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/base/request_status_enum.dart';
import '../../../../core/payment/in_app_payment_const.dart';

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
    final result = await _repo.getShopperResult(id: id, type: type);
    result.fold(
      (failure) => emit(
        state.copyWith(
          shopperResultStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (shopperResult) => emit(
        state.copyWith(
          shopperResultStatus: RequestStatus.success,
          shopperResult: shopperResult,
        ),
      ),
    );
  }

  Future<void> getCheckOutId({
    required String id,
    required int type,
    required String cardBrand,
    String? customerIp,
    String? paymentSignature,
  }) async {
    emit(state.copyWith(checkOutIdStatus: RequestStatus.loading));
    final result = await _repo.getCheckOutId(
      id: id,
      type: type,
      cardBrand: cardBrand,
      customerIp: customerIp,
      paymentSignature: paymentSignature,
    );
    result.fold(
      (failure) => emit(
        state.copyWith(
          checkOutIdStatus: RequestStatus.error,
          errorMessage: failure.message,
        ),
      ),
      (checkoutId) => emit(
        state.copyWith(
          checkOutIdStatus: RequestStatus.success,
          checkOutId: checkoutId,
        ),
      ),
    );
  }
}
