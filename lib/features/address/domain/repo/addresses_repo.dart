import 'package:dartz/dartz.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';
import '../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../dynamic_steps/model/steps.dart';
import '../../data/models/saved_address_post.dart';
import '../../data/models/saved_addresses_response_model.dart';

abstract class AddressesRepo {
  Future<Either<Failure, SavedAddressesResponseModel>> getSavedAddresses({
    String? serviceId,
  });

  Future<Either<Failure, List<Item>>> getCities({String? serviceId});

  Future<Either<Failure, List<Item>>> getDistricts({
    String? cityId,
    String? serviceId,
  });

  Future<Either<Failure, List<Item>>> getHouseTypes();

  Future<Either<Failure, List<Item>>> getHousingFloors();

  Future<Either<Failure, bool>> checkCityAvailability({
    String? cityId,
    String? serviceType,
    String? hourlyServiceId,
  });

  Future<Either<Failure, bool>> checkDistrictAvailability({
    String? districtId,
    String? serviceId,
  });

  Future<Either<Failure, String>> getPolygonPath({String? districtId});
  Future<Either<Failure, ActionStep>> addNewAddress({required SaveAddressPost newAddress});

}
