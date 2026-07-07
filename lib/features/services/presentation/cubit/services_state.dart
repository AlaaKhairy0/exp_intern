import 'package:exp_intern_app/features/services/data/models/service_model.dart';

abstract class ServicesState {}

class ServicesInitial extends ServicesState {}

class ServicesLoading extends ServicesState {}

class ServicesSuccess extends ServicesState {
  List<ServiceModel> data;

  ServicesSuccess(this.data);
}

class ServicesError extends ServicesState {
  String message;

  ServicesError(this.message);
}
