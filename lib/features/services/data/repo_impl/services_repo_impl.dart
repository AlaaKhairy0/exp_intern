import 'package:injectable/injectable.dart';

import '../../domain/repo/services_repo.dart';
import '../data_source/services_data_source.dart';
import '../models/service_model.dart';

@LazySingleton(as: ServicesRepo)
class ServicesRepositoryImpl implements ServicesRepo{
  final ServicesDataSource _remoteDataSource;

  ServicesRepositoryImpl(this._remoteDataSource);

  @override
  Future<List<ServiceModel>?> getServicesForService({
    required String serviceType,
  }) async {
    return await _remoteDataSource.getServicesForService(
      serviceType: serviceType,
    );
  }
}