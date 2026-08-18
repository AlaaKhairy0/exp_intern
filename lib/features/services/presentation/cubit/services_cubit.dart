import 'package:exp_intern_app/features/services/data/models/service_model.dart';
import 'package:exp_intern_app/features/services/domain/repo/services_repo.dart';
import 'package:exp_intern_app/features/services/presentation/cubit/services_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ServicesCubit extends Cubit<ServicesState> {
  final ServicesRepo _servicesRepo;

  ServicesCubit(this._servicesRepo) : super(ServicesInitial());

  Future<void> getServicesForService({required int serviceType}) async {
    emit(ServicesLoading());
    final result = await _servicesRepo.getServicesForService(
      serviceType: serviceType,
    );
    result.fold(
      (failure) => emit(ServicesError(failure.message)),
      (List<ServiceModel> services) => emit(ServicesSuccess(services)),
    );
  }
}
