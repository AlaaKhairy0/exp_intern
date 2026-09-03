import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/core/routes/routes.dart';
import 'package:exp_intern_app/core/utility/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart' hide ContextExtensionss;
import '../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../core/utility/all_app_words.dart';
import '../../../../../core/utility/enums.dart';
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
                    AppHomeWords.ourServices.tr,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  context.verticalSpace(4),
                  Text(
                    AppHomeWords.servicesSubtitle.tr,
                    style: context.textTheme.labelMedium?.copyWith(
                      color: AppColors.kGreyColor,
                    ),
                  ),
                  context.verticalSpace(16),

                  ServiceCard(
                    title: AppHomeWords.hourlyService.tr,
                    description: AppHomeWords.hourlyServiceDesc.tr,
                    onTap: () {
                      goToScreen(
                        screenNames: ScreenNames.servicesForService,
                        arguments: ServiceType.hourlyServiceType,
                      );
                    },
                  ),
                  ServiceCard(
                    title: AppHomeWords.residentService.tr,
                    description: AppHomeWords.residentService.tr,
                    onTap: () {
                      final cubit = context.read<DynamicStepCubit>();

                      cubit.serviceType = ServiceType.individualServiceType;

                      cubit.getFirstStep(
                        serviceType: ServiceType.individualServiceType,
                      );
                    },
                  ),
                  context.verticalSpace(32),

                  Center(
                    child: Column(
                      children: [
                        Text(
                          AppHomeWords.happyToConnect.tr,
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
        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }
}
