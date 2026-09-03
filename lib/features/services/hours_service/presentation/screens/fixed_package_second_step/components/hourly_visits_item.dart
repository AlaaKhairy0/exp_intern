import 'package:exp_intern_app/features/services/hours_service/presentation/screens/fixed_package_second_step/components/visit_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../data/models/contract_visits.dart';


class HourlyVisitsItem extends StatelessWidget {
  final List<Datum> visits;
  const HourlyVisitsItem({Key? key,required this.visits}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8.sp),
      width: 1.sw,
      child: ListView.builder(
        physics: const NeverScrollableScrollPhysics(),
        itemCount: visits.length,
        shrinkWrap: true,
        itemBuilder: (BuildContext context, int index) {
          return VisitItem(
            visitItem: visits[index],
            onPressed: (visitId , oldDate){},
          );
        },
      ),
    );
  }
}
