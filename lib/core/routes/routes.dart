import 'package:exp_intern_app/features/services/hours_service/presentation/screens/fixed_package_second_step/fixed_package_second_screen.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/nationalities/nationalities_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';

import '../../features/address/data/models/saved_address_post.dart';
import '../../features/address/presentation/screens/add_new_address_first_step/add_new_address_first_step_screen.dart';
import '../../features/address/presentation/screens/add_new_address_second_step/add_new_address_second_step_screen.dart';
import '../../features/authentication/presentation/cubit/auth_cubit.dart';
import '../../features/authentication/presentation/screens/forgot_password_screen.dart';
import '../../features/authentication/presentation/screens/login_screen.dart';
import '../../features/authentication/presentation/screens/register_screen.dart';
import '../../features/authentication/presentation/screens/reset_password_screen.dart';
import '../../features/dynamic_steps/data/models/dynamic_step_model.dart';
import '../../features/home/presentation/screens/main_screen.dart';
import '../../features/payment/presentation/cubit/payment_cubit.dart';
import '../../features/payment/presentation/payment_screen.dart';
import '../../features/resource_group/presentation/cubit/resource_group_cubit.dart';
import '../../features/services/hours_service/data/models/dynamic_hourly_reservation_model.dart';
import '../../features/services/hours_service/presentation/cubit/hourly_contract_cubit.dart';
import '../../features/services/hours_service/presentation/screens/contract_success/contract_success_screen.dart';
import '../../features/services/hours_service/presentation/screens/design_your_package_screen.dart';
import '../../features/services/hours_service/presentation/screens/fixed_package_first_step/fixed_package_first_step_screen.dart';
import '../../features/services/hours_service/presentation/screens/fixed_packages/fixed_packages_screen.dart';
import '../../features/services/hours_service/presentation/screens/fixed_packages_screen.dart';
import '../../features/services/hours_service/presentation/screens/hourly_contract_success.dart';
import '../../features/services/hours_service/presentation/screens/hourly_package_promotion_screen.dart';
import '../../features/services/individual_service/data/models/indiv_employee_filtter.dart';
import '../../features/services/individual_service/presentation/screens/contract_details/contarct_details_screen.dart';
import '../../features/services/individual_service/presentation/screens/contract_success/contract_success_screen.dart';
import '../../features/services/individual_service/presentation/screens/contract_template/contract_template_screen.dart';
import '../../features/services/individual_service/presentation/screens/employees/employees_screen.dart';
import '../../features/services/individual_service/presentation/screens/filtered_employees/filtered_employees_screen.dart';
import '../../features/services/individual_service/presentation/screens/indivi_packages/indivi_package_screen.dart';
import '../../features/services/individual_service/presentation/screens/professions/professions_screen.dart';
import '../../features/services/individual_service/presentation/screens/saved_addresses/saved_addresses_screen.dart';
import '../../features/services/presentation/cubit/services_cubit.dart';
import '../../features/services/presentation/screens/services_screen.dart';
import '../di/injection.dart';

part 'app_navigator.dart';

Map<String, WidgetBuilder> appRoutes(BuildContext context) {
  var routes = <String, WidgetBuilder>{
    ScreenNames.register: (context) => const RegisterScreen(),

    ScreenNames.login: (context) => BlocProvider(
      create: (context) => instance<AuthCubit>(),
      child: const LoginScreen(),
    ),

    ScreenNames.forgotPassword: (context) => const ForgotPasswordScreen(),

    ScreenNames.resetPassword: (context) {
      final phoneNumber =
          ModalRoute.of(context)?.settings.arguments as String? ?? '';
      return ResetPasswordScreen(phoneNumber: phoneNumber);
    },

    ScreenNames.main: (context) => const MainLayoutScreen(),

    ScreenNames.servicesForService: (context) {
      final serviceType = ModalRoute.of(context)!.settings.arguments as String;
      return MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => instance<ServicesCubit>()),
        ],
        child: ServicesScreen(serviceType: serviceType),
      );
    },

    ScreenNames.savedAddresses: (context) {
      final args =
          ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ??
          {};
      final serviceId = args['serviceId'] as String?;
      return SavedAddressesScreen2(serviceId: serviceId);
    },

    ScreenNames.fixedPackages: (context) {
      return FixedPackageScreen();
      //   MultiBlocProvider(
      //   providers: [
      //     BlocProvider(create: (context) => instance<ResourceGroupCubit>()),
      //     BlocProvider(create: (context) => instance<HourlyContractCubit>()),
      //   ],
      //   child: FixedPackagesScreen(
      //   ),
      // );
    },

    ScreenNames.designYourPackage: (context) {
      // final args =
      //     ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ??
      //     {};
      // final serviceId = args['serviceId'] as String? ?? '';
      // final stepData = args['stepData'] as DynamicStepModel;

      return CreateFixedFirstStep();
      //   MultiBlocProvider(
      //   providers: [
      //     BlocProvider(create: (context) => instance<ResourceGroupCubit>()),
      //     BlocProvider(create: (context) => instance<HourlyContractCubit>()),
      //   ],
      //   child: DesignYourPackageScreen(
      //     serviceId: serviceId,
      //     currentStepData: stepData,
      //   ),
      // );
    },

    ScreenNames.hourlyPackagePromotion: (context) {
      // final args =
      //     ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>? ??
      //     {};
      // final serviceId = args['serviceId'] as String? ?? '';
      // final stepId = args['stepId'] as String? ?? '';
      // final hourlyCubit = args['cubit'] as HourlyContractCubit;
      // final requestModel =
      //     args['requestModel'] as DynamicHourlyReservationModel;

      return CreateFixedSecondStep();
      //   BlocProvider.value(
      //   value: hourlyCubit,
      //   child: HourlyPackagePromotionScreen(
      //     serviceId: serviceId,
      //     stepId: stepId,
      //     requestModel: requestModel,
      //   ),
      // );
    },

    ScreenNames.hourlyCreatedSuccess: (context) => const HourlyContractSuccessScreen(),

    ScreenNames.profession: (context) => const ProfessionsScreen(),

    ScreenNames.selectNationality: (context) => const NationalitiesScreen(),

    ScreenNames.indiviSelectPackage: (context) =>
        const IndiviSelectPackageScreen(),

    ScreenNames.indiviEmployees: (context) => const IndiviEmployeesScreen(),

    ScreenNames.contractDetails: (context) => const ContractDetailsScreen(),

    ScreenNames.contractTemplate: (context) => const ContractTemplateScreen(),
    ScreenNames.addNewAddressLocation: (context) =>
        const SavedAddressAddStepOneScreen(),
    ScreenNames.addNewAddressMap: (context) {
      final newAddress =
          ModalRoute.of(context)!.settings.arguments as SaveAddressPost;

      return SavedAddressAddStepTwoScreen(newAddress: newAddress);
    },

    ScreenNames.individualCreatedSuccess: (context) =>
        const IndividualContractSuccessScreen(),

    ScreenNames.indiviFilteredEmployees: (context) {
      final filter =
          ModalRoute.of(context)!.settings.arguments as IndivEmployeeFilter;
      return FilteredEmployeesScreen(filter: filter);
    },

    ScreenNames.payment: (context) {
      final requestId = ModalRoute.of(context)!.settings.arguments as String;
      return PaymentScreen(requestId: requestId);
    },
  };

  return routes;
}

class ScreenNames {
  static const String register = '/register';
  static const String login = '/login';
  static const String forgotPassword = '/forgotPassword';
  static const String resetPassword = '/resetPassword';
  static const String main = '/main';
  static const String servicesForService = '/servicesForService';
  static const String savedAddresses = 'SavedAddresses';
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
  static const String addNewAddressLocation = 'AddNewAddressLocation';
  static const String addNewAddressMap = 'AddNewAddressMap';
  static const String selectNationality = 'SelectNationality';
}
