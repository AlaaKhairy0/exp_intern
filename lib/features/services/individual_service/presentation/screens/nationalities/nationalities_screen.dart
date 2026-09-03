import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../../core/cubits/selectitems_cubit/model/items.dart';
import '../../../../../../core/cubits/selectitems_cubit/selectitems_cubit.dart';
import '../../../../../../core/utility/app_theme.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../data/indiv_global_data.dart';
import 'components/nationality_card.dart';
import 'nationalities_data.dart';

class NationalitiesScreen extends StatefulWidget {
  const NationalitiesScreen({super.key});

  @override
  State<NationalitiesScreen> createState() => _NationalitiesScreenState();
}

class _NationalitiesScreenState extends State<NationalitiesScreen> {
  final NationalitiesData nationalitiesData = NationalitiesData();
  int selectedIndex = -1;

  @override
  void initState() {
    super.initState();
    nationalitiesData.initData();
  }

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text('اختيار الجنسية', style: context.textTheme.titleLarge),
          ),
          body: SafeArea(
            child:
                BlocBuilder<GenericCubit<List<Item>>, GenericState<List<Item>>>(
                  bloc: nationalitiesData.resourceGroupCubit,
                  builder: (context, state) {
                    if (state is GenericUpdate) {
                      final nationalitiesList = state.data;

                      if (nationalitiesList!.isEmpty) {
                        return const Center(
                          child: Text('لا توجد جنسيات متاحة حالياً'),
                        );
                      }

                      return SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            Text(
                              "اختر الجنسية المطلوبة",
                              style: context.textTheme.titleMedium,
                            ),
                            context.verticalSpace(12),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 24,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.kGrey2Color,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: nationalitiesList.length,
                                itemBuilder: (context, index) {
                                  final nationalityItem =
                                      nationalitiesList[index];

                                  return NationalityCard(
                                    nationality: nationalityItem,
                                    isSelected: selectedIndex == index,
                                    onTap: () {
                                      setState(() {
                                        selectedIndex = index;
                                      });
                                      indivGlobalData.nationalityId =
                                          nationalityItem.key;
                                      dynamicStepCubit.selectNationality(
                                        resourceGroupId:
                                            nationalityItem.key ?? '',
                                      );
                                    },
                                  );
                                },
                              ),
                            ),
                            context.verticalSpace(40),
                          ],
                        ),
                      );
                    } else {
                      return const SizedBox.shrink();
                    }
                  },
                ),
          ),
        ),
        Loader(loading: nationalitiesData.loading),
        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }
}
