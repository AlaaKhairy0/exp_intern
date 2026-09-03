import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/profession_model.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/professions/professions_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/components/loader_custom/loader_custom.dart';
import '../../../../../../core/utility/app_theme.dart';
import '../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';
import '../data/indiv_global_data.dart';
import 'components/profession_card.dart';

class ProfessionsScreen extends StatefulWidget {
  const ProfessionsScreen({super.key});

  @override
  State<ProfessionsScreen> createState() => _ProfessionsScreenState();
}

class _ProfessionsScreenState extends State<ProfessionsScreen> {
  final ProfessionsData professionsData = ProfessionsData();
  int selectedIndex = -1;

  @override
  void initState() {
    super.initState();
    professionsData.initData();
  }

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();

    return Stack(
      children: [
        Scaffold(
          appBar: AppBar(
            title: Text('اختيار المهنة', style: context.textTheme.titleLarge),
          ),
          body: SafeArea(
            child:
                BlocBuilder<
                  GenericCubit<List<ProfessionModel>>,
                  GenericState<List<ProfessionModel>>
                >(
                  bloc: professionsData.professionsCubit,
                  builder: (context, state) {
                    if (state is GenericUpdate) {
                      final professionsList = state.data;

                      if (professionsList == null || professionsList.isEmpty) {
                        return const Center(
                          child: Text('لا توجد مهن متاحة حالياً'),
                        );
                      }

                      return SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Column(
                          children: [
                            Text(
                              "اختر الخدمة المطلوبة",
                              style: context.textTheme.titleMedium,
                            ),
                            context.verticalSpace(12),
                            Container(
                              padding: EdgeInsets.symmetric(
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
                                itemCount: professionsList.length,
                                itemBuilder: (context, index) {
                                  final professionItem = professionsList[index];

                                  return ProfessionCard(
                                    profession: professionItem,
                                    isSelected: selectedIndex == index,
                                    onTap: () {
                                      setState(() {
                                        selectedIndex = index;
                                      });
                                      indivGlobalData.professionId = professionItem.key;
                                      dynamicStepCubit.selectProfession(
                                        professionGroupId:
                                            professionItem.key ?? '',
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
                    }

                    return const SizedBox.shrink();
                  },
                ),
          ),
        ),

        Loader(loading: professionsData.loading),
        Loader(loading: dynamicStepCubit.loading),
      ],
    );
  }
}
