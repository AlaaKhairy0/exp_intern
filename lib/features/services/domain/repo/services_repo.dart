import 'package:dartz/dartz.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';
import 'package:exp_intern_app/features/services/data/models/service_model.dart';

abstract class ServicesRepo {
  Future<Either<Failure, List<ServiceModel>>> getServicesForService({
    required int serviceType,
  });
}
