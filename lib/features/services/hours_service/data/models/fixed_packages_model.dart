import 'package:exp_intern_app/features/services/hours_service/data/models/selected_package_model.dart';

class FixedPackagesModel {
  final List<SelectedPackageModel> selectedPackages;
  final String? packageProperties;

  FixedPackagesModel({
    required this.selectedPackages,
    this.packageProperties,
  });

  factory FixedPackagesModel.fromJson(Map<String, dynamic> json) {
    return FixedPackagesModel(
      selectedPackages: json['selectedPackages'] != null
          ? List<SelectedPackageModel>.from(
        json['selectedPackages'].map((x) => SelectedPackageModel.fromJson(x)),
      )
          : [],
      packageProperties: json['packageProperties'],
    );
  }
}