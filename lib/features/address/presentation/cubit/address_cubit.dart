import 'package:exp_intern_app/features/address/domain/repo/addresses_repo.dart';
import 'package:exp_intern_app/features/address/presentation/cubit/address_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddressCubit extends Cubit<AddressState> {
  final AddressesRepo _addressesRepo;

  AddressCubit(this._addressesRepo) : super(AddressInitial());

  Future<void> getSavedAddresses({String? serviceId}) async {
    emit(AddressLoading());
    final result = await _addressesRepo.getSavedAddresses(serviceId: serviceId);

    result.fold(
      (failure) => emit(AddressError(failure.message)),

      (savedAddresses) => emit(GetSavedAddressesSuccess(savedAddresses)),
    );
  }

}
