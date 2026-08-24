import 'package:exp_intern_app/features/address/data/models/saved_address_post.dart';
import 'package:exp_intern_app/features/address/presentation/cubit/address_cubit.dart';
import 'package:exp_intern_app/features/authentication/presentation/screens/forgot_password_screen.dart';
import 'package:exp_intern_app/features/authentication/presentation/screens/login_screen.dart';
import 'package:exp_intern_app/features/authentication/presentation/screens/register_screen.dart';
import 'package:exp_intern_app/features/authentication/presentation/screens/reset_password_screen.dart';
import 'package:exp_intern_app/features/home/presentation/screens/main_screen.dart';
import 'package:exp_intern_app/features/payment/presentation/cubit/payment_cubit.dart';
import 'package:exp_intern_app/features/resource_group/presentation/cubit/resource_group_cubit.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/cubit/hourly_contract_cubit.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/screens/hourly_contract_success.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/screens/hourly_package_promotion_screen.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/screens/design_your_package_screen.dart';
import 'package:exp_intern_app/features/services/hours_service/presentation/screens/fixed_packages_screen.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/contract_details/contarct_details_screen.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/employees/employees_screen.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/professions/professions_screen.dart';
import 'package:exp_intern_app/features/services/presentation/cubit/services_cubit.dart';
import 'package:exp_intern_app/features/services/presentation/screens/services_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/address/presentation/screens/add_new_address_first_step/add_new_address_first_step_screen.dart';
import '../../features/address/presentation/screens/add_new_address_second_step/add_new_address_second_step_screen.dart';
import '../../features/address/presentation/screens/saved_addresses_screen.dart';
import '../../features/authentication/presentation/cubit/auth_cubit.dart';
import '../../features/dynamic_steps/data/models/dynamic_step_model.dart';
import '../../features/payment/presentation/payment_screen.dart';
import '../../features/services/hours_service/data/models/dynamic_hourly_reservation_model.dart';
import '../../features/services/individual_service/data/models/indiv_employee_filtter.dart';
import '../../features/services/individual_service/presentation/screens/contract_success/contract_success_screen.dart';
import '../../features/services/individual_service/presentation/screens/contract_template/contract_template_screen.dart';
import '../../features/services/individual_service/presentation/screens/filtered_employees/filtered_employees_screen.dart';
import '../../features/services/individual_service/presentation/screens/indivi_packages/indivi_package_screen.dart';
import '../../features/services/individual_service/presentation/screens/saved_addresses/saved_addresses_screen.dart';
import '../di/injection.dart';

class RoutesManager {
  static const String register = '/register';
  static const String login = '/login';
  static const String forgotPassword = '/forgotPassword';
  static const String resetPassword = '/resetPassword';
  static const String main = '/main';
  static const String servicesForService = '/servicesForService';
  static const String savedAddresses = 'SavedAddresses';
  static const String addNewAddressLocation = 'AddNewAddressLocation';
  static const String addNewAddressMap = 'AddNewAddressMap';
  static const String fixedPackages = 'FixedPackage';
  static const String designYourPackage = 'HourlySelectPackage';
  static const String hourlyPackagePromotion = 'HourlyPackagePromotion';
  static const String hourlyCreatedSuccess = 'HourlyCreatedSuccess';
  static const String profession = 'SelectProfession';
  static const String indiviSelectPackage = 'IndividualSelectPackage';
  static const String indiviEmployees = 'SelectEmployee';
  static const String contractDetails = 'ContractDetails';
  static const String contractTemplate = 'ContractTemplate';
  static const String individualCreatedSuccess = 'IndividualCreatedSuccess';
  static const String indiviFilteredEmployees = 'indiviFilteredEmployees';
  static const String payment = 'payment';

  static Route? router(RouteSettings settings) {
    switch (settings.name) {
      case register:
        return MaterialPageRoute(builder: (context) => const RegisterScreen());
      case login:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => instance<AuthCubit>(),
            child: const LoginScreen(),
          ),
        );
      case forgotPassword:
        return MaterialPageRoute(
          builder: (context) => const ForgotPasswordScreen(),
        );
      case resetPassword:
        final phoneNumber = settings.arguments as String? ?? '';
        return MaterialPageRoute(
          builder: (context) => ResetPasswordScreen(phoneNumber: phoneNumber),
        );
      case main:
        return MaterialPageRoute(
          builder: (context) => const MainLayoutScreen(),
        );
      case servicesForService:
        final serviceType = settings.arguments as int;
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => instance<ServicesCubit>()),
            ],
            child: ServicesScreen(serviceType: serviceType),
          ),
        );
      case savedAddresses:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        final serviceId = args['serviceId'] as String?;

        return MaterialPageRoute(
          builder: (context) => SavedAddressesScreen2(serviceId: serviceId),
        );
      // final args = settings.arguments as Map<String, dynamic>? ?? {};
      // final serviceId = args['serviceId'] as String?;
      // final stepData = args['stepData'] as DynamicStepModel;
      //
      // return MaterialPageRoute(
      //   builder: (context) =>
      //       BlocProvider(
      //         create: (context) => instance<AddressCubit>(),
      //         child: SavedAddressesScreen(
      //           serviceId: serviceId,
      //           currentStepData: stepData,
      //         ),
      //       ),
      // );
      case fixedPackages:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        final serviceId = args['serviceId'] as String;
        final stepData = args['stepData'] as DynamicStepModel;

        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => instance<ResourceGroupCubit>()),
              BlocProvider(
                create: (context) => instance<HourlyContractCubit>(),
              ),
            ],
            child: FixedPackagesScreen(
              serviceId: serviceId,
              currentStepData: stepData,
            ),
          ),
        );
      case designYourPackage:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        final serviceId = args['serviceId'] as String? ?? '';
        final stepData = args['stepData'] as DynamicStepModel;
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => instance<ResourceGroupCubit>()),
              BlocProvider(
                create: (context) => instance<HourlyContractCubit>(),
              ),
            ],
            child: DesignYourPackageScreen(
              serviceId: serviceId,
              currentStepData: stepData,
            ),
          ),
        );
      case hourlyPackagePromotion:
        final args = settings.arguments as Map<String, dynamic>? ?? {};
        final serviceId = args['serviceId'] as String? ?? '';
        final stepId = args['stepId'] as String? ?? '';
        final hourlyCubit = args['cubit'] as HourlyContractCubit;
        final requestModel =
            args['requestModel'] as DynamicHourlyReservationModel;
        return MaterialPageRoute(
          builder: (context) => BlocProvider.value(
            value: hourlyCubit,
            child: HourlyPackagePromotionScreen(
              serviceId: serviceId,
              stepId: stepId,
              requestModel: requestModel,
            ),
          ),
        );
      case hourlyCreatedSuccess:
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => instance<ResourceGroupCubit>()),
              BlocProvider(
                create: (context) => instance<HourlyContractCubit>(),
              ),
              BlocProvider(create: (context) => instance<PaymentCubit>()),
            ],
            child: HourlyContractSuccessScreen(),
          ),
        );
      case profession:
        return MaterialPageRoute(builder: (context) => ProfessionsScreen());
      case indiviSelectPackage:
        return MaterialPageRoute(
          builder: (context) => IndiviSelectPackageScreen(),
        );
      case indiviEmployees:
        return MaterialPageRoute(builder: (context) => IndiviEmployeesScreen());
      case contractDetails:
        return MaterialPageRoute(builder: (context) => ContractDetailsScreen());
      case contractTemplate:
        return MaterialPageRoute(
          builder: (context) => ContractTemplateScreen(),
        );
      case individualCreatedSuccess:
        return MaterialPageRoute(
          builder: (context) => IndividualContractSuccessScreen(),
        );
      case addNewAddressLocation:
        return MaterialPageRoute(
          builder: (context) => SavedAddressAddStepOneScreen(),
        );
      case indiviFilteredEmployees:
        final filter = settings.arguments as IndivEmployeeFilter;
        return MaterialPageRoute(
          builder: (context) => FilteredEmployeesScreen(filter: filter),
        );
        case addNewAddressMap:
        final newAddress = settings.arguments as SaveAddressPost;
        return MaterialPageRoute(
          builder: (context) => SavedAddressAddStepTwoScreen(newAddress: newAddress),
        );
      case payment:
        final requestId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (context) => PaymentScreen(requestId: requestId),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => const Scaffold(
            body: Center(child: Text('هذه الصفحة غير موجودة!')),
          ),
        );
    }
  }
}
