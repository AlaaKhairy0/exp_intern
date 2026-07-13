import 'package:dartz/dartz.dart';

import '../../../../core/network/error/failure.dart';
import '../../data/models/dynamic_step_model.dart';

abstract class DynamicStepsRepository {
  Future<Either<Failure, DynamicStepModel>> getFirstStep({
    required int serviceType,
    required String serviceId,
  });

  Future<Either<Failure, DynamicStepModel>> executeStepAction({
    required String controller,
    required String action,
    required String httpMethod,
    Map<String, dynamic>? queryParameters,
    dynamic body,
  });

  Future<Either<Failure, DynamicStepModel>> getStepDetailsByActionName({
    required int serviceType,
    required String stepId,
    required String actionName,
  });
}
