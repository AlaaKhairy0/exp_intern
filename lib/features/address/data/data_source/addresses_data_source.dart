import 'package:exp_intern_app/core/base/base_response_model.dart';
import 'package:exp_intern_app/core/local_storage/local_storage.dart';
import 'package:exp_intern_app/core/network/api_endpoints.dart';
import 'package:exp_intern_app/core/network/dio_client.dart';
import 'package:exp_intern_app/core/network/error/data_source_error_handler.dart';
import 'package:exp_intern_app/features/address/data/models/saved_addresses_response_model.dart';
import 'package:injectable/injectable.dart';

abstract class AddressesDataSource {
  Future<BaseResponseModel<SavedAddressesResponseModel>> getSavedAddresses({
    String? serviceId,
  });

}

@LazySingleton(as: AddressesDataSource)
class AddressesDataSourceImpl implements AddressesDataSource {
  final DioClient _dioClient;

  AddressesDataSourceImpl(this._dioClient);

  @override
  Future<BaseResponseModel<SavedAddressesResponseModel>> getSavedAddresses({
    String? serviceId,
  }) {
    return remoteDataSourceHandler(() async {
      final response = await _dioClient.get(
        ApiEndpoints.savedAddresses,
        queryParameters: {
          'contactId': LocalStorage.getCrmUserId(),
          'serviceId': serviceId,
        },
      );
      return BaseResponseModel<SavedAddressesResponseModel>.fromJson(
        response.data,
        (json) => SavedAddressesResponseModel.fromJson(json),
      );
    });
  }
}
