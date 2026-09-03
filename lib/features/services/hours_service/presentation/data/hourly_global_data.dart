import '../../../../../core/utility/enums.dart';
import '../screens/fixed_package_first_step/fixed_package_first_step_screen.dart';
import '../screens/fixed_package_second_step/fixed_package_second_data.dart';

HourlyGlobalData hourlyGlobalData = HourlyGlobalData();
class HourlyGlobalData{
  CreateFixedFirstStep? createFixedFirstStep ;
  PackageType? packageType ;
  String? serviceId = "";
  bool hourlyOffer = false ;
  FixedPackageSecondData fixedPackageSecondData = FixedPackageSecondData();
}
