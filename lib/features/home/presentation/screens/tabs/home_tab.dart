import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/constants/services_types.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/utils/routes_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/widgets/loader_custom.dart';
import '../../../../../generated/locale_keys.g.dart';
import '../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../../widgets/custom_slider.dart';
import '../../widgets/service_card.dart';
import '../../widgets/social_media_row.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();
    return Stack(
      children: [
        Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CustomSlider(),
                  context.verticalSpace(16),

                  Text(
                    LocaleKeys.home_ourServices.tr(),
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  context.verticalSpace(4),
                  Text(
                    LocaleKeys.home_servicesSubtitle.tr(),
                    style: context.textTheme.labelMedium?.copyWith(
                      color: context.colors.tertiary,
                    ),
                  ),
                  context.verticalSpace(16),

                  ServiceCard(
                    title: LocaleKeys.home_hourlyService.tr(),
                    description: LocaleKeys.home_hourlyServiceDesc.tr(),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        RoutesManager.servicesForService,
                        arguments: ServicesTypes.hoursService,
                      );
                    },
                  ),
                  ServiceCard(
                    title: LocaleKeys.home_residentService.tr(),
                    description: LocaleKeys.home_residentServiceDesc.tr(),
                    onTap: () {
                      final cubit = context.read<DynamicStepCubit>();

                      cubit.serviceType = ServicesTypes.individualService.toString();

                      cubit.getFirstStep(
                        serviceType: ServicesTypes.individualService.toString(),
                      );
                    },
                  ),
                  context.verticalSpace(32),

                  Center(
                    child: Column(
                      children: [
                        Text(
                          LocaleKeys.home_happyToConnect.tr(),
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colors.onSurface.withOpacity(.5),
                          ),
                        ),
                        context.verticalSpace(16),
                        const SocialMediaRow(),
                      ],
                    ),
                  ),
                  context.verticalSpace(16),
                ],
              ),
            ),
          ),
        ),
        Loader(
          loading: dynamicStepCubit.loading,
        ),
      ],
    );
  }
}
