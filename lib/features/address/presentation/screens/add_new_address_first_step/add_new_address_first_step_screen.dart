import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/features/dynamic_steps/cubit/dynamic_step_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/components/button/button.dart';
import '../../../../../core/components/custom_select_item_list.dart';
import '../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../core/components/text_filed/text_filed_custom.dart';
import 'add_new_address_first_step_data.dart';

class SavedAddressAddStepOneScreen extends StatefulWidget {
  const SavedAddressAddStepOneScreen({super.key});

  @override
  State<SavedAddressAddStepOneScreen> createState() =>
      _SavedAddressAddStepOneScreenState();
}

class _SavedAddressAddStepOneScreenState
    extends State<SavedAddressAddStepOneScreen> {
  final SavedAddressAddStepOneData _data = SavedAddressAddStepOneData();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _data.initData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text(
              'اضافة عنوان جديد',
              style: context.textTheme.titleLarge,
            ),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
              child: Form(
                key: _data.formKey,
                child: Column(
                  children: [
                    SelectItemList(
                      name: 'مدينة الاقامة',
                      onTap: _data.cityDialog,
                      selectItemsCubitTemp: _data.cityCubit,
                    ),
                    context.verticalSpace(16),
                    SelectItemList(
                      name: 'اسم الحي',
                      onTap: _data.districtDialog,
                      selectItemsCubitTemp: _data.districtCubit,
                    ),
                    context.verticalSpace(16),
                    SelectItemList(
                      name: 'نوع المنزل',
                      onTap: _data.houseTypeDialog,
                      selectItemsCubitTemp: _data.houseTypeCubit,
                    ),
                    ValueListenableBuilder<bool>(
                      valueListenable: _data.isVilaSelected,
                      builder: (context, isVila, child) {
                        if (isVila) return const SizedBox.shrink();
                        return Column(
                          children: [
                            context.verticalSpace(16),
                            SelectItemList(
                              name: 'رقم الطابق',
                              onTap: _data.floorNumberDialog,
                              selectItemsCubitTemp: _data.floorNumberCubit,
                            ),
                            context.verticalSpace(16),
                            CustomTextField(
                              controller: _data.apartmentNumber,
                              keyboardType: TextInputType.number,
                              label: 'رقم الشقة',
                              labelStyle: TextStyle(
                                color: context.colors.onSurface.withOpacity(.7),
                                fontSize: 16,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    context.verticalSpace(16),
                    CustomTextField(
                      controller: _data.houseNumber,
                      keyboardType: TextInputType.text,
                      label: 'رقم المنزل',
                      labelStyle: TextStyle(
                        color: context.colors.onSurface.withOpacity(.7),
                        fontSize: 16,
                      ),
                    ),
                    context.verticalSpace(16),
                    CustomTextField(
                      controller: _data.houseNotes,
                      maxLines: 4,
                      keyboardType: TextInputType.multiline,
                      label: 'معلم او مكان قريب من عنوانك',
                      labelStyle: TextStyle(
                        color: context.colors.onSurface.withOpacity(.7),
                        fontSize: 16,
                      ),
                    ),
                    context.verticalSpace(24),
                    Align(
                      alignment: AlignmentDirectional.centerEnd,
                      child: CustomButton(
                        width: 140,
                        onPressed: () => _data.nextScreen(),
                        text: 'التالي',
                      ),
                    ),
                    context.verticalSpace(40),
                  ],
                ),
              ),
            ),
          ),
        ),
        Loader(loading: _data.loading),
        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }
}
