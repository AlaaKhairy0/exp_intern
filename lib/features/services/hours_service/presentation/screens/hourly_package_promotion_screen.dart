import 'package:easy_localization/easy_localization.dart';
import 'package:exp_intern_app/core/base/request_status_enum.dart';
import 'package:exp_intern_app/features/services/hours_service/data/models/dynamic_hourly_reservation_model.dart';
import 'package:exp_intern_app/generated/locale_keys.g.dart';
import 'package:flutter/material.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../cubit/hourly_contract_cubit.dart';
import '../cubit/hourly_contract_states.dart';
import '../widgets/coupon_section.dart';
import '../widgets/package_card.dart';
import '../widgets/preferred_days_section.dart';
import 'package:exp_intern_app/core/widgets/custom_button.dart';

class HourlyPackagePromotionScreen extends StatefulWidget {
  final String serviceId;
  final String stepId;
  final DynamicHourlyReservationModel requestModel;

  const HourlyPackagePromotionScreen({
    super.key,
    required this.serviceId,
    required this.stepId,
    required this.requestModel,
  });

  @override
  State<HourlyPackagePromotionScreen> createState() => _HourlyPackagePromotionScreenState();
}

class _HourlyPackagePromotionScreenState extends State<HourlyPackagePromotionScreen> {
  List<String> selectedDates = [];
  final TextEditingController couponController = TextEditingController();
  late DynamicHourlyReservationModel updatedRequestModel;

  @override
  void initState() {
    super.initState();
    updatedRequestModel = widget.requestModel;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final state = context.read<HourlyContractCubit>().state;
      if (state.availableDaysWithDateList.isNotEmpty && selectedDates.isEmpty) {
        _selectFirstDayDefault(state.availableDaysWithDateList.first.date ?? '');
      }
    });
  }

  void _selectFirstDayDefault(String firstDate) {
    if (firstDate.isEmpty) return;

    setState(() {
      selectedDates = [firstDate];
    });

    if ((widget.requestModel.weeklyVisits ?? 1) == 1) {
      _triggerHourlyPricing();
    }
  }

  void _triggerHourlyPricing() {
    updatedRequestModel = updatedRequestModel.copyWith(
      days: selectedDates.join(','),
      promotionCode: couponController.text.trim().isNotEmpty ? couponController.text.trim() : null,
    );

    context.read<HourlyContractCubit>().getHourlyPricing(
      stepId: widget.stepId,
      requestModel: updatedRequestModel,
    );
  }

  @override
  void dispose() {
    couponController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int maxAllowedVisits = widget.requestModel.weeklyVisits ?? 1;

    return Scaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.hourly_service_contractInfoTitle.tr(), style: context.textTheme.titleLarge),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocConsumer<HourlyContractCubit, HourlyContractState>(
        listenWhen: (prev, current) => prev.availableDaysWithDateList.isEmpty && current.availableDaysWithDateList.isNotEmpty,
        listener: (context, state) {
          if (selectedDates.isEmpty) {
            _selectFirstDayDefault(state.availableDaysWithDateList.first.date ?? '');
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              spacing: context.heightPct(.025),
              children: [
                CouponSection(
                  controller: couponController,
                  onApplyCoupon: () {
                    if (selectedDates.length == maxAllowedVisits) {
                      _triggerHourlyPricing();
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('برجاء اختيار الأيام أولاً لتطبيق الكوبون')),
                      );
                    }
                  },
                ),

                PreferredDaysSection(
                  availableDays: state.availableDaysWithDateList,
                  selectedDays: selectedDates,
                  onDaySelected: (clickedDate) {
                    if (clickedDate.isEmpty) return;

                    setState(() {
                      if (selectedDates.contains(clickedDate)) {
                        if (maxAllowedVisits > 1) {
                          selectedDates.remove(clickedDate);
                        }
                      } else {
                        if (selectedDates.length < maxAllowedVisits) {
                          selectedDates.add(clickedDate);
                        }
                      }
                    });

                    if (selectedDates.length == maxAllowedVisits) {
                      _triggerHourlyPricing();
                    } else {
                      context.read<HourlyContractCubit>().clearHourlyPricing();
                    }
                  },
                ),

                _buildPackageCardSection(state),

                _buildFooterSection(state, maxAllowedVisits),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildPackageCardSection(HourlyContractState state) {
    if (selectedDates.length < (widget.requestModel.weeklyVisits ?? 1)) {
      return const Center(child: Text('برجاء تحديد الأيام المطلوبة بالكامل لعرض تفاصيل السعر'));
    }

    switch (state.hourlyPricingStatus) {
      case RequestStatus.loading:
        return const Center(child: Padding(padding: EdgeInsets.all(20.0), child: CircularProgressIndicator.adaptive()));
      case RequestStatus.error:
        return Center(child: Text(state.errorMessage ?? 'حدث خطأ ما', style: const TextStyle(color: Colors.red)));
      case RequestStatus.success:
        final packages = state.hourlyPricing?.hourlyPackages ?? [];
        if (packages.isEmpty) return const Center(child: Text('عفواً، لا توجد باقات متاحة حالياً.'));

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: packages.length,
          itemBuilder: (context, index) {
            final package = packages[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: PackageCard(
                title: package.displayName ?? 'باقة الساعات المتميزة',
                visitPrice: '${package.priceAfterTotalDiscount ?? 0}',
                currentPrice: '${package.finalPrice ?? 0}',
                oldPrice: '${package.packagePrice ?? 0}',
                onAddTap: () {},
              ),
            );
          },
        );
      default:
        return const SizedBox();
    }
  }

  Widget _buildFooterSection(HourlyContractState state, int maxAllowedVisits) {
    final isButtonEnabled = selectedDates.length == maxAllowedVisits && state.hourlyPricingStatus == RequestStatus.success;

    return Column(
      children: [
        Text(LocaleKeys.hourly_service_termsPrefix.tr(), style: context.textTheme.bodyMedium),
        GestureDetector(
          onTap: () {},
          child: Text(
            LocaleKeys.hourly_service_termsLink.tr(),
            style: context.textTheme.labelLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: context.colors.secondary,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
        context.verticalSpace(20),
        Row(
          spacing: 12,
          children: [
            Expanded(
              child: CustomButton(
                text: LocaleKeys.hourly_service_completeContract.tr(),
                onPressed: isButtonEnabled ? () {} : (){},
              ),
            ),
            Expanded(
              child: CustomButton(
                text: LocaleKeys.hourly_service_viewVisits.tr(),
                isOutlined: true,
                textColor: context.colors.onSurface,
                onPressed: () {},
              ),
            ),
          ],
        ),
      ],
    );
  }
}