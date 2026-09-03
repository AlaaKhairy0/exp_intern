import 'package:exp_intern_app/features/services/data/models/service_model.dart';

abstract class ServicesRepo {
  Future<List<ServiceModel>?> getServicesForService({
    required String serviceType,
  });
}