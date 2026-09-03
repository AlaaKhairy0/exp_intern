import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter/material.dart';

import '../../../../../data/models/alert_class.dart';


class ChooseWorkerItem extends StatelessWidget {
  final AlertClass item;
  final bool isSelectItem;
  final bool showPayment;

  const ChooseWorkerItem({super.key, required this.item, required this.isSelectItem, this.showPayment = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 157,
      height: 110,
      decoration: BoxDecoration(
          color: isSelectItem ? context.colors.primary.withOpacity(.32) : context.colors.tertiary.withOpacity(.4) ,
          borderRadius: BorderRadius.circular(16)),
      padding: EdgeInsets.symmetric(horizontal: 4, vertical: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12),
            child: Text(
             item.displayName!,
              style: context.textTheme.bodyMedium?.copyWith(
                fontSize: 14,
                color: context.colors.onSurface ,
              ),

            ),
          ),
          showPayment
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                     item.displaySecName!,
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 10,
                        color:  context.colors.onSurface ,
                      ),
                    ),
                    Text(
                      " ريال",
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 10,
                        color:  context.colors.onSurface ,
                      ),
                    ),
                  ],
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
