import 'package:dartz/dartz.dart';
import 'package:exp_intern_app/core/network/error/failure.dart';
import 'package:exp_intern_app/features/resource_group/data/models/nationalities_model.dart';

abstract class ResourceGroupRepo{
  Future<Either<Failure,List<NationalitiesModel>>> getResourceGroupsByService({
    required String serviceId,
  });
}