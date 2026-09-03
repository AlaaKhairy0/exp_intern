import 'package:exp_intern_app/core/cubits/generic_cubit/generic_cubit.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/skills_filter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/components/button/button.dart';
import '../employees_data.dart';

class EmployeeFilterDialogContent extends StatelessWidget {
  final EmployeesData employeesData;
  final VoidCallback onApply;

  const EmployeeFilterDialogContent({
    super.key,
    required this.employeesData,
    required this.onApply,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Center(
          child: Text(
            'بحث متقدم',
            style: context.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
              color: context.colors.onSurface,
            ),
          ),
        ),
        const SizedBox(height: 20),

        BlocBuilder<GenericCubit<MarriedType?>, GenericState<MarriedType?>>(
          bloc: employeesData.getMarriedTypeCubit,
          builder: (context, state) {
            final selected = state.data;
            return _buildFilterRow(
              context,
              title: 'الحالة الاجتماعية',
              children: [
                _buildFilterChip(
                  context,
                  label: 'متزوجة',
                  isSelected: selected == MarriedType.married,
                  onTap: () {
                    employeesData.getMarriedTypeCubit.update(
                      data: selected == MarriedType.married
                          ? null
                          : MarriedType.married,
                    );
                  },
                ),
                _buildFilterChip(
                  context,
                  label: 'غير متزوجة',
                  isSelected: selected == MarriedType.notMarried,
                  onTap: () {
                    employeesData.getMarriedTypeCubit.update(
                      data: selected == MarriedType.notMarried
                          ? null
                          : MarriedType.notMarried,
                    );
                  },
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 16),

        BlocBuilder<
            GenericCubit<ExperienceTypes?>,
            GenericState<ExperienceTypes?>
        >(
          bloc: employeesData.getExperienceTypesCubit,
          builder: (context, state) {
            final selected = state.data;
            return _buildFilterRow(
              context,
              title: 'الخبرات',
              children: [
                _buildFilterChip(
                  context,
                  label: 'خبرة',
                  isSelected: selected == ExperienceTypes.experience,
                  onTap: () {
                    employeesData.getExperienceTypesCubit.update(
                      data: selected == ExperienceTypes.experience
                          ? null
                          : ExperienceTypes.experience,
                    );
                  },
                ),
                _buildFilterChip(
                  context,
                  label: 'بدون خبرة',
                  isSelected: selected == ExperienceTypes.withoutExperience,
                  onTap: () {
                    employeesData.getExperienceTypesCubit.update(
                      data: selected == ExperienceTypes.withoutExperience
                          ? null
                          : ExperienceTypes.withoutExperience,
                    );
                  },
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 16),

        BlocBuilder<GenericCubit<ReligionTypes?>, GenericState<ReligionTypes?>>(
          bloc: employeesData.getReligionTypesCubit,
          builder: (context, state) {
            final selected = state.data;
            return _buildFilterRow(
              context,
              title: 'الديانة',
              children: [
                _buildFilterChip(
                  context,
                  label: 'مسلم',
                  isSelected: selected == ReligionTypes.muslim,
                  onTap: () {
                    employeesData.getReligionTypesCubit.update(
                      data: selected == ReligionTypes.muslim
                          ? null
                          : ReligionTypes.muslim,
                    );
                  },
                ),
                _buildFilterChip(
                  context,
                  label: 'غير مسلم',
                  isSelected: selected == ReligionTypes.notMuslim,
                  onTap: () {
                    employeesData.getReligionTypesCubit.update(
                      data: selected == ReligionTypes.notMuslim
                          ? null
                          : ReligionTypes.notMuslim,
                    );
                  },
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 16),

        BlocBuilder<
            GenericCubit<List<SkillsFilter>?>,
            GenericState<List<SkillsFilter>?>
        >(
          bloc: employeesData.getSkillsEmployeeCubit,
          builder: (context, state) {
            final skills = state.data ?? [];
            if (skills.isEmpty) return const SizedBox.shrink();

            return _buildFilterRow(
              context,
              title: 'المهارات',
              children: skills.map((skill) {
                final skillKey = skill.key ?? '';
                final isSelected = employeesData.skillsId.contains(skillKey);

                return _buildFilterChip(
                  context,
                  label: skill.value ?? '',
                  isSelected: isSelected,
                  onTap: () {
                    if (isSelected) {
                      employeesData.skillsId.remove(skillKey);
                    } else {
                      employeesData.skillsId.add(skillKey);
                    }
                    // تحديث الـ Cubit عشان يسمع في الـ UI فوراً
                    employeesData.getSkillsEmployeeCubit.update(data: skills);
                  },
                );
              }).toList(),
            );
          },
        ),

        const SizedBox(height: 24),

        Row(
          children: [
            Expanded(
              child: CustomButton(
                text: 'مسح الخيارات',
                // isOutlined: true,
                onPressed: () {
                  employeesData.resetItemFilter();
                  // employeesData.getSkillsEmployeeCubit.update(
                  //   data: employeesData.getSkillsEmployeeCubit.state.data,
                  // );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: CustomButton(
                text: 'موافق',
                onPressed: () {
                  employeesData.applyFilter(context);
                  onApply();
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildFilterRow(
      BuildContext context, {
        required String title,
        required List<Widget> children,
      }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 110,
          child: Padding(
            padding: const EdgeInsets.only(top: 6.0),
            child: Text(
              title,
              style: context.textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: context.colors.onSurface,
              ),
            ),
          ),
        ),
        Expanded(
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: children,
          ),
        ),
      ],
    );
  }

  Widget _buildFilterChip(
      BuildContext context, {
        required String label,
        required bool isSelected,
        required VoidCallback onTap,
      }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? context.colors.primary
              : context.colors.onSurface.withOpacity(0.06),
          borderRadius: BorderRadius.circular(10),
          border: isSelected
              ? null
              : Border.all(
            color: context.colors.onSurface.withOpacity(0.05),
          ),
        ),
        child: Text(
          label,
          style: context.textTheme.bodySmall?.copyWith(
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            color: isSelected
                ? context.colors.onPrimary
                : context.colors.onSurface.withOpacity(0.8),
          ),
        ),
      ),
    );
  }
}