import 'package:exp_intern_app/core/cubits/selectitems_cubit/model/items.dart';
import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import '../../../../../../../core/cubits/selectitems_cubit/selectitems_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NationalitiesSection extends StatelessWidget {
  final SelectitemsCubit cubit;
  final Function(Item item)? onSelect;

  const NationalitiesSection({
    super.key,
    required this.cubit,
    this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SelectitemsCubit, SelectitemsState>(
      bloc: cubit,
      builder: (context, state) {
        final items =  state.items ?? [];
        final selectedItem = state.selectedItems;

        if (items.isEmpty) {
          return const SizedBox.shrink();
        }

        return InputDecorator(
          decoration: InputDecoration(
            labelText: 'الجنسية',
            labelStyle: context.textTheme.titleMedium?.copyWith(
              color: context.colors.onSurface,
              fontWeight: FontWeight.bold,
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 20,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: context.colors.onSurface,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8),
              borderSide: BorderSide(
                color: context.colors.onSurface,
              ),
            ),
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            child: Row(
              children: items.map((item) {
                final isSelected = selectedItem?.key == item.key;

                return Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: InkWell(
                    onTap: () {
                      cubit.selectItems(item);
                      onSelect?.call(item);
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? context.colors.onSurface
                            : context.colors.tertiary.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        item.value ?? '',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: isSelected
                              ? context.colors.surface
                              : context.colors.onSurface,
                          fontWeight: isSelected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        );
      },
    );
  }
}