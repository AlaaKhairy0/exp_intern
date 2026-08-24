// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/address/data/data_source/addresses_data_source.dart'
    as _i246;
import '../../features/address/data/repo_impl/addresses_repo_impl.dart'
    as _i1034;
import '../../features/address/domain/repo/addresses_repo.dart' as _i248;
import '../../features/address/presentation/cubit/address_cubit.dart' as _i1056;
import '../../features/authentication/data/data_source/auth_data_source.dart'
    as _i319;
import '../../features/authentication/data/repo_impl/auth_repo_impl.dart'
    as _i967;
import '../../features/authentication/domain/repo/auth_repo.dart' as _i316;
import '../../features/authentication/presentation/cubit/auth_cubit.dart'
    as _i678;
import '../../features/dynamic_steps/cubit/dynamic_step_cubit.dart' as _i398;
import '../../features/dynamic_steps/data/data_source/dynamic_steps_data_source.dart'
    as _i1014;
import '../../features/dynamic_steps/data/repo_impl/dynamic_steps_repo_impl.dart'
    as _i491;
import '../../features/dynamic_steps/domain/repo/dynamic_steps_repo.dart'
    as _i377;
import '../../features/dynamic_steps/presentation/cubit/dynamic_steps_cubit.dart'
    as _i389;
import '../../features/payment/data/data_source/payment_data_source.dart'
    as _i846;
import '../../features/payment/data/repo_impl/payment_repo_impl.dart' as _i221;
import '../../features/payment/domain/repo/payment_repo.dart' as _i50;
import '../../features/payment/presentation/cubit/payment_cubit.dart' as _i513;
import '../../features/resource_group/data/data_sources/resource_group_data_source.dart'
    as _i252;
import '../../features/resource_group/data/repo_impl/resource_group_repo_impl.dart'
    as _i616;
import '../../features/resource_group/domain/repo/resource_group_repo.dart'
    as _i74;
import '../../features/resource_group/presentation/cubit/resource_group_cubit.dart'
    as _i964;
import '../../features/services/data/data_source/services_data_source.dart'
    as _i184;
import '../../features/services/data/repo_impl/services_repo_impl.dart'
    as _i546;
import '../../features/services/domain/repo/services_repo.dart' as _i176;
import '../../features/services/hours_service/data/data_source/hourly_contract_data_source.dart'
    as _i740;
import '../../features/services/hours_service/data/repo_impl/hourly_contract_repo_impl.dart'
    as _i388;
import '../../features/services/hours_service/domain/repo/hourly_contract_repo.dart'
    as _i922;
import '../../features/services/hours_service/presentation/cubit/hourly_contract_cubit.dart'
    as _i497;
import '../../features/services/individual_service/data/data_source/individual_service_data_source.dart'
    as _i227;
import '../../features/services/individual_service/data/repo_impl/individual_contract_repo_impl.dart'
    as _i613;
import '../../features/services/individual_service/domain/repo/individual_contract_repo.dart'
    as _i122;
import '../../features/services/presentation/cubit/services_cubit.dart'
    as _i416;
import '../network/dio_client.dart' as _i667;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i667.DioClient>(() => _i667.DioClient());
    gh.lazySingleton<_i227.IndividualContractDataSource>(
      () => _i227.IndividualContractDataSourceImpl(gh<_i667.DioClient>()),
    );
    gh.lazySingleton<_i740.HourlyContractDataSource>(
      () => _i740.HourlyContractDataSourceImpl(gh<_i667.DioClient>()),
    );
    gh.lazySingleton<_i184.ServicesDataSource>(
      () => _i184.ServicesDataSourceImpl(gh<_i667.DioClient>()),
    );
    gh.lazySingleton<_i1014.DynamicStepsDataSource>(
      () => _i1014.DynamicStepsDataSourceImpl(gh<_i667.DioClient>()),
    );
    gh.lazySingleton<_i319.AuthRemoteDataSource>(
      () => _i319.AuthRemoteDataSourceImpl(gh<_i667.DioClient>()),
    );
    gh.lazySingleton<_i377.DynamicStepsRepository>(
      () =>
          _i491.DynamicStepsRepositoryImpl(gh<_i1014.DynamicStepsDataSource>()),
    );
    gh.factory<_i389.DynamicStepsCubit>(
      () => _i389.DynamicStepsCubit(gh<_i377.DynamicStepsRepository>()),
    );
    gh.lazySingleton<_i846.PaymentDataSource>(
      () => _i846.PaymentDataSourceImpl(gh<_i667.DioClient>()),
    );
    gh.lazySingleton<_i252.ResourceGroupDataSource>(
      () => _i252.ResourceGroupDataSourceImpl(gh<_i667.DioClient>()),
    );
    gh.lazySingleton<_i246.AddressesDataSource>(
      () => _i246.AddressesDataSourceImpl(gh<_i667.DioClient>()),
    );
    gh.lazySingleton<_i316.AuthRepository>(
      () => _i967.AuthRepositoryImpl(gh<_i319.AuthRemoteDataSource>()),
    );
    gh.lazySingleton<_i50.PaymentRepo>(
      () => _i221.PaymentRepoImpl(gh<_i846.PaymentDataSource>()),
    );
    gh.lazySingleton<_i122.IndividualContractRepo>(
      () => _i613.IndividualContractRepoImpl(
        gh<_i227.IndividualContractDataSource>(),
      ),
    );
    gh.lazySingleton<_i248.AddressesRepo>(
      () => _i1034.AddressesRepoImpl(gh<_i246.AddressesDataSource>()),
    );
    gh.factory<_i678.AuthCubit>(
      () => _i678.AuthCubit(gh<_i316.AuthRepository>()),
    );
    gh.lazySingleton<_i922.HourlyContractRepo>(
      () => _i388.HourlyContractRepoImpl(gh<_i740.HourlyContractDataSource>()),
    );
    gh.lazySingleton<_i176.ServicesRepo>(
      () => _i546.ServicesRepoImpl(gh<_i184.ServicesDataSource>()),
    );
    gh.lazySingleton<_i74.ResourceGroupRepo>(
      () => _i616.ResourceGroupRepoImpl(gh<_i252.ResourceGroupDataSource>()),
    );
    gh.factory<_i1056.AddressCubit>(
      () => _i1056.AddressCubit(gh<_i248.AddressesRepo>()),
    );
    gh.factory<_i416.ServicesCubit>(
      () => _i416.ServicesCubit(gh<_i176.ServicesRepo>()),
    );
    gh.factory<_i964.ResourceGroupCubit>(
      () => _i964.ResourceGroupCubit(gh<_i74.ResourceGroupRepo>()),
    );
    gh.factory<_i497.HourlyContractCubit>(
      () => _i497.HourlyContractCubit(gh<_i922.HourlyContractRepo>()),
    );
    gh.factory<_i513.PaymentCubit>(
      () => _i513.PaymentCubit(gh<_i50.PaymentRepo>()),
    );
    gh.factory<_i398.DynamicStepCubit>(
      () => _i398.DynamicStepCubit(
        gh<_i122.IndividualContractRepo>(),
        gh<_i248.AddressesRepo>(),
      ),
    );
    return this;
  }
}
