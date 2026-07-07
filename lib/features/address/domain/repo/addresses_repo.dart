import 'package:dartz/dartz.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';
import '../../data/models/saved_addresses_response_model.dart';

abstract class AddressesRepo {
  Future<Either<Failure, SavedAddressesResponseModel>> getSavedAddresses({
    String? serviceId,
  });

}
