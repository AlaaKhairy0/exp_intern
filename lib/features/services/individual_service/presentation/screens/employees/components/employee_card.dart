import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/Indiv_employee_item.dart';
import 'package:flutter/material.dart';

class EmployeeCard extends StatelessWidget {
  final EmployeeInfo employee;
  final VoidCallback? onTap;

  const EmployeeCard({super.key, required this.employee, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: context.colors.tertiary.withOpacity(.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: context.colors.primary,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(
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
                ),

                IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  icon: Icon(
                    Icons.arrow_forward,
                    color: context.colors.onSurface,
                    size: 22,
                  ),
                  onPressed: (){},
                ),
              ],
            ),
            const SizedBox(height: 12),

            if (employee.skills != null && employee.skills!.isNotEmpty)
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.start,
                children: employee.skills!
                    .map((skill) => _buildSkillTag(context, skill.name ?? ''))
                    .toList(),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillTag(BuildContext context, String skill) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: context.colors.surface,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: context.colors.primary.withOpacity(0.2),
          width: 1,
        ),
      ),
      child: Text(
        skill,
        style: context.textTheme.labelMedium?.copyWith(
          color: context.colors.secondary,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}