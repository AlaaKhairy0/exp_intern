import 'package:injectable/injectable.dart';

import '../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../dynamic_steps/model/steps.dart';
import '../../data/data_source/addresses_data_source.dart';
import '../../data/models/saved_address_post.dart';
import '../../data/models/saved_addresses_response_model.dart';
import '../../domain/repo/addresses_repo.dart';

@LazySingleton(as: AddressesRepo)
class AddressesRepoImpl implements AddressesRepo {
  final AddressesDataSource _addressesDataSource;

  AddressesRepoImpl(this._addressesDataSource);

  @override
  Future<SavedAddressesResponseModel?> getSavedAddresses({
    String? serviceId,
  }) async {
    return await _addressesDataSource.getSavedAddresses(serviceId: serviceId);
  }

  @override
  Future<List<Item>?> getCities({String? serviceId}) async {
    return await _addressesDataSource.getCities(serviceId: serviceId);
  }

  @override
  Future<List<Item>?> getDistricts({String? cityId, String? serviceId}) async {
    return await _addressesDataSource.getDistricts(
      cityId: cityId,
      serviceId: serviceId,
    );
  }

  @override
  Future<List<Item>?> getHouseTypes() async {
    return await _addressesDataSource.getHouseTypes();
  }

  @override
  Future<List<Item>?> getHousingFloors() async {
    return await _addressesDataSource.getHousingFloors();
  }

  @override
  Future<bool?> checkCityAvailability({
    String? cityId,
    String? serviceType,
    String? hourlyServiceId,
  }) async {
    return await _addressesDataSource.checkCityAvailability(
      cityId: cityId,
      serviceType: serviceType,
      hourlyServiceId: hourlyServiceId,
    );
  }

  @override
  Future<bool?> checkDistrictAvailability({
    String? districtId,
    String? serviceId,
  }) async {
    return await _addressesDataSource.checkDistrictAvailability(
      districtId: districtId,
      serviceId: serviceId,
    );
  }

  @override
  Future<String?> getPolygonPath({String? districtId}) async {
    return await _addressesDataSource.getPolygonPath(districtId: districtId);
  }

  @override
  Future<ActionStep?> addNewAddress({
    required SaveAddressPost newAddress,
  }) async {
    return await _addressesDataSource.addNewAddress(newAddress: newAddress);
  }
}
