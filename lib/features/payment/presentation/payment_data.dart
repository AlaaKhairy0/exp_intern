import 'package:exp_intern_app/core/constants/services_types.dart';
import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/cubits/loading_cubit/loading_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_hyperpay/flutter_hyperpay.dart';
import 'package:get/get.dart';

import '../../../core/di/injection.dart';
import '../../../core/payment/in_app_payment_const.dart';
import '../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../data/models/payment_model.dart';
import '../domain/repo/payment_repo.dart';

class PaymentData {
  Loading loading = Loading();
  final PaymentRepo _repo = instance<PaymentRepo>();
  GenericCubit<PaymentModel> shopperResultCubit = GenericCubit();
  GenericCubit<bool> brandSelectionCubit = GenericCubit(data: false);
  int? type;
  String? brandName;

  FlutterHyperpay flutterHyperPay = FlutterHyperpay(
    channeleName: InAppPaymentSetting.channel,
    shopperResultUrl: InAppPaymentSetting.ShopperResultUrl,
    paymentMode: PaymentMode.TEST,
    lang: InAppPaymentSetting.getLang(),
  );

  Future<void> initData(String requestId) async {
    loading.show;
    var serviceType = BlocProvider.of<DynamicStepCubit>(
      Get.context!,
      listen: false,
    ).serviceType;
    if (serviceType == ServicesTypes.individualService.toString()) {
      type = PaymentType.IndividualContractRequest;
    } else if (serviceType == ServicesTypes.hoursService.toString()) {
      type = PaymentType.HourlyContract;
    }
    final result = await _repo.getShopperResult(id: requestId, type: type!);
    result.fold((f) {}, (shopperResult) {
      shopperResultCubit.update(data: shopperResult);
    });
    loading.hide;
  }

  Future<void> getCheckOutId({
    required String requestId,
    required String cardBrand,
  }) async {
    loading.show;
    final result = await _repo.getCheckOutId(
      id: requestId,
      type: type!,
      cardBrand: cardBrand,
    );
    result.fold((f) {}, (checkOutId) async {
      await flutterHyperPay.readyUICards(
        readyUI: ReadyUI(brandName: cardBrand, checkoutid: checkOutId),
      );
    });
    loading.hide;
  }
}
