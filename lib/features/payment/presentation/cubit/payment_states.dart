import 'package:exp_intern_app/features/payment/data/models/payment_model.dart';
import '../../../../core/utility/request_status_enum.dart';

class PaymentState {
  final RequestStatus shopperResultStatus;
  final PaymentModel? shopperResult;
  final RequestStatus checkOutIdStatus;
  final String? checkOutId;

  final String? errorMessage;

  const PaymentState({
    this.shopperResultStatus = RequestStatus.initial,
    this.shopperResult,
    this.checkOutIdStatus = RequestStatus.initial,
    this.checkOutId,

    this.errorMessage,
  });

  PaymentState copyWith({
    RequestStatus? shopperResultStatus,
    PaymentModel? shopperResult,
    RequestStatus? checkOutIdStatus,
    String? checkOutId,
    String? errorMessage,
  }) {
    return PaymentState(
      shopperResultStatus: shopperResultStatus ?? this.shopperResultStatus,
      shopperResult: shopperResult ?? this.shopperResult,
      checkOutIdStatus: checkOutIdStatus ?? this.checkOutIdStatus,
      checkOutId: checkOutId ?? this.checkOutId,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
