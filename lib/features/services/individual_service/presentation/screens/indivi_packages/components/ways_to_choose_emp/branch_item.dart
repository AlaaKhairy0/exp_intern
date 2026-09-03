import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';
import '../../../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
import '../../../../../data/models/ways_to_choose_emp.dart';
import '../../../data/indiv_global_data.dart';

class BranchItem extends StatelessWidget {
  final HousingBuilding? housingBuilding;
  final GenericCubit<DeliveryEmployee?> genericCubitDeliveryEmployee;

  const BranchItem({super.key, this.housingBuilding , required this.genericCubitDeliveryEmployee});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        indivGlobalData.houseBuildingId = housingBuilding!.housingBuildingId;

        for (int i = 0; i < genericCubitDeliveryEmployee.state.data!.housingBuilding!.length; i++) {
          if (genericCubitDeliveryEmployee.state.data!.housingBuilding![i].housingBuildingId !=
              housingBuilding!.housingBuildingId) {
            genericCubitDeliveryEmployee.state.data!.housingBuilding![i].state = false;
          } else {
            genericCubitDeliveryEmployee.state.data!.selectBranch = true;
            genericCubitDeliveryEmployee.state.data!.housingBuilding![i].state = true;
          }
        }

       genericCubitDeliveryEmployee.update(data: genericCubitDeliveryEmployee.state.data! );
      },
      child:  Container(
        margin: EdgeInsets.all(6),
        padding: const EdgeInsets.symmetric(horizontal: 24,vertical: 10),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: housingBuilding!.state ? context.colors.primary.withOpacity(.32) : context.colors.tertiary.withOpacity(.4)),
        child: Text(
           housingBuilding!.branchName.toString(),
          style: context.textTheme.bodyMedium?.copyWith(
            fontSize: 14,
            color: context.colors.onSurface,
          ),

        ),
      ),
    );
  }
}
