import '../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../dynamic_steps/model/steps.dart';
import '../../data/models/saved_address_post.dart';
import '../../data/models/saved_addresses_response_model.dart';

abstract class AddressesRepo {
  Future<SavedAddressesResponseModel?> getSavedAddresses({
    String? serviceId,
  });

  Future<List<Item>?> getCities({String? serviceId});

  Future<List<Item>?> getDistricts({
    String? cityId,
    String? serviceId,
  });

  Future<List<Item>?> getHouseTypes();

  Future<List<Item>?> getHousingFloors();

  Future<bool?> checkCityAvailability({
    String? cityId,
    String? serviceType,
    String? hourlyServiceId,
  });

  Future<bool?> checkDistrictAvailability({
    String? districtId,
    String? serviceId,
  });

  Future<String?> getPolygonPath({String? districtId});

  Future<ActionStep?> addNewAddress({required SaveAddressPost newAddress});
}