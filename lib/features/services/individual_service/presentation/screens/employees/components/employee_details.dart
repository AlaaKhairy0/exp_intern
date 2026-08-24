import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/core/widgets/custom_button.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Indiv_employee_item.dart';
import 'package:exp_intern_app/features/services/individual_service/presentation/screens/data/indiv_global_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../dynamic_steps/cubit/dynamic_step_cubit.dart';

class EmployeeDetailsDialogContent extends StatelessWidget {
  final EmployeeInfo employee;
  final VoidCallback? onSelect;

  const EmployeeDetailsDialogContent({
    super.key,
    required this.employee,
    this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final dynamicStepCubit = context.read<DynamicStepCubit>();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'تفاصيل عاملة',
            style: context.textTheme.titleLarge?.copyWith(
              color: context.colors.onSurface,
            ),
          ),
          context.verticalSpace(24),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: SizedBox(
                  width: 56,
                  height: 56,
                  child: employee.image != null && employee.image!.isNotEmpty
                      ? Image.network(
                          employee.image!,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Icon(
                              Icons.person,
                              size: 32,
                              color: context.colors.onSurface.withOpacity(0.6),
                            );
                          },
                        )
                      : Icon(
                          Icons.person,
                          size: 32,
                          color: context.colors.onSurface.withOpacity(0.6),
                        ),
                ),
              ),

              context.horizontalSpace(8),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      employee.name ?? '',
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: context.colors.onSurface,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (employee.religionName != null) ...[
                          Text(
                            '${employee.religionName}',
                            style: context.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: context.colors.onSurface.withOpacity(0.8),
                            ),
                          ),
                          context.horizontalSpace(8),
                        ],
                        if (employee.age != null)
                          Text(
                            '${employee.age} سنة',
                            style: context.textTheme.bodySmall?.copyWith(
                              fontWeight: FontWeight.w600,
                              color: context.colors.onSurface.withOpacity(0.8),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    if (employee.empExperience != null)
                      Text(
                        '${employee.empExperience} سنوات خبرة',
                        style: context.textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: context.colors.onSurface.withOpacity(0.8),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          if (employee.skills != null && employee.skills!.isNotEmpty)
            Align(
              alignment: Alignment.centerRight,
              child: Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.start,
                children: employee.skills!
                    .map(
                      (skill) => Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: context.colors.surface,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: context.colors.primary.withOpacity(0.2),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          skill.name ?? '',
                          style: context.textTheme.labelMedium?.copyWith(
                            color: context.colors.secondary,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
            ),
          context.verticalSpace(28),

          CustomButton(
            text: 'اختيار العاملة والتالي',
            onPressed:
                onSelect ??
                () {
              Navigator.pop(context);
                  indivGlobalData.employeeInfo = employee;
                  dynamicStepCubit.selectEmployee(
                    employeeId: employee.employeeId ?? '',
                  );
                },
            isOutlined: true,
            width: context.widthPct(.6),
          ),
        ],
      ),
    );
  }
}
