import 'package:flutter/material.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:exp_intern_app/features/services/individual_service/data/models/profession_model.dart';

class ProfessionCard extends StatelessWidget {
  final ProfessionModel profession;
  final bool isSelected;
  final VoidCallback onTap;

  const ProfessionCard({
    super.key,
    required this.profession,
    this.isSelected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = context.colors.surface;
    final Color borderColor = isSelected
        ? context.colors.onSurface
        : context.colors.tertiary.withOpacity(0.5);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: borderColor, width: isSelected ? 1.5 : 1),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [


              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profession.value ?? '',
                      textAlign: TextAlign.right,
                      style: context.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: context.colors.onBackground,
                      ),
                    ),
                    if (profession.description != null &&
                        profession.description!.isNotEmpty) ...[
                      context.verticalSpace(4),
                      Text(
                        profession.description!,
                        textAlign: TextAlign.right,
                        style: context.textTheme.bodySmall?.copyWith(
                          color: context.colors.onSurface.withOpacity(0.6),
                          height: 1.3,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              context.horizontalSpace(12),

              Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? context.colors.onSurface
                        : context.colors.tertiary,
                    width: 1.5,
                  ),
                ),
                child: isSelected
                    ? Center(
                  child: Icon(
                    Icons.check_rounded,
                    size: 16,
                    color: context.colors.onSurface,
                  ),
                )
                    : null,
              ),

            ],
          ),
        ),
      ),
    );
  }
}
