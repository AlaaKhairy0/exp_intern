import 'package:exp_intern_app/features/services/hours_service/data/models/selected_package_model.dart';

class HourlyPricingModel {
  final List<SelectedPackageModel> hourlyPackages;
  final String? packageProperties;

  HourlyPricingModel({
    required this.hourlyPackages,
    this.packageProperties,
  });

  factory HourlyPricingModel.fromJson(Map<String, dynamic> json) {
    return HourlyPricingModel(
      hourlyPackages: json['hourlyPackages'] != null
          ? List<SelectedPackageModel>.from(
        json['hourlyPackages'].map((x) => SelectedPackageModel(
          selectedHourlyPricingId: x['hourlypricingId'],
          displayName: x['packageDisplayName'],
          serviceId: x['serviceId'],
          resourceGroupId: x['resourceGroupId'],
          resourceGroupName: x['resourceGroupName'],
          employeeNumber: x['empcount'],
          hoursNumber: x['hoursCount'],
          weeklyVisits: x['weeklyvisits'],
          visitShift: x['visitShift'],
          isAvailable: x['isAvailable'],
          packagePrice: x['packagePrice'],
          packageDiscountAmount: x['packageDiscountAmount'],
          packagePriceAfterPackageDiscount: x['packagePriceAfterPackageDiscount'],
          promotionTotalDiscountAmount: x['totalPromotionDiscountAmount'],
          promotionTotalDiscountPercent: x['totalPromotionDiscountPercent'],
          totalDiscountPercent: x['totalDiscountPercent'],
          totalDiscountAmount: x['totalDiscountAmount'],
          priceAfterTotalDiscount: x['packagePriceAfterTotalDiscount'],
          freeVisitsCount: x['promotionFreeVisitsCount'],
          vatRate: x['vatRate'],
          vatAmount: x['vatAmount'],
          finalPrice: x['finalPrice'],
          promotionState: x['promotionState'] != null
              ? PromotionStateModel.fromJson(x['promotionState'])
              : null,
          promotionOfferList: x['promotionOfferList'] != null
              ? List<PromotionOfferModel>.from(
            x['promotionOfferList'].map((o) => PromotionOfferModel.fromJson(o)),
          )
              : null,
        )),
      )
          : [],
      packageProperties: json['packageProperties'],
    );
  }
}