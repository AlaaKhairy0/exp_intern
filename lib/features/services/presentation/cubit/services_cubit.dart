import 'package:exp_intern_app/features/services/domain/repo/services_repo.dart';
import 'package:exp_intern_app/features/services/presentation/cubit/services_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

@injectable
class ServicesCubit extends Cubit<ServicesState> {
  final ServicesRepo _servicesRepo;

  ServicesCubit(this._servicesRepo) : super(ServicesInitial());

  Future<void> getServicesForService({required String serviceType}) async {
    emit(ServicesLoading());

    final services = await _servicesRepo.getServicesForService(
      serviceType: serviceType,
    );

    if (services != null) {
      emit(ServicesSuccess(services));
    } else {
      emit( ServicesError('فشل في جلب الخدمات'));
    }
  }
}