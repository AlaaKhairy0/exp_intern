import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../config/app_config.dart';
import '../cubits/selectitems_cubit/selectitems_cubit.dart';
import '../theme/app_colors.dart';

class SelectItemList extends StatelessWidget {
  final String name;
  final SelectitemsCubit selectItemsCubitTemp;
  final Function onTap;
  final bool? enable;

  const SelectItemList({
    super.key,
    required this.name,
    required this.onTap,
    required this.selectItemsCubitTemp,
    this.enable = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool isArabic = AppConfig.langCode == 'ar';

    return GestureDetector(
      onTap: () {
        onTap(name);
      },
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 6,
                  ),
                  decoration: BoxDecoration(
                    color: enable!
                        ? context.colors.surface
                        : context.colors.onSurface.withOpacity(.2),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      width: 1,
                      color: context.colors.onSurface,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsetsDirectional.only(
                            top: 10,
                            bottom: 10,
                            start: 6,
                            end: 10,
                          ),
                          child:
                          BlocBuilder<SelectitemsCubit, SelectitemsState>(
                            bloc: selectItemsCubitTemp,
                            builder: (context, state) {
                              if (state is SelectItemsSearch ||
                                  state is SelectItemsLoad ||
                                  state is SelectItemsInitError) {
                                return Text(
                                  state.selectedItems != null &&
                                      state.selectedItems!.value != null
                                      ? state.selectedItems!.value!
                                      : name.toString(),
                                  style: TextStyle(
                                    color: context.colors.onSurface
                                        .withOpacity(.7),
                                    fontSize: 16,
                                  ),
                                  textAlign: isArabic
                                      ? TextAlign.right
                                      : TextAlign.left,
                                );
                              } else {
                                return Text(
                                  name.toString(),
                                  style: TextStyle(
                                    color: context.colors.onSurface
                                        .withOpacity(.7),
                                    fontSize: 16,
                                  ),
                                  textAlign: isArabic
                                      ? TextAlign.right
                                      : TextAlign.left,
                                );
                              }
                            },
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 0,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(
                            Icons.keyboard_arrow_down,
                            color: context.colors.onSurface.withOpacity(.7),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          BlocBuilder<SelectitemsCubit, SelectitemsState>(
            bloc: selectItemsCubitTemp,
            buildWhen: (previous, current) {
              if ((previous is SelectItemsError &&
                  current is SelectItemsLoad) ||
                  current is SelectItemsSearch) {
                return true;
              } else if (current is SelectItemsError) {
                return true;
              } else {
                return false;
              }
            },
            builder: (context, state) {
              if (state is SelectItemsError || state is SelectItemsLoad) {
                return Align(
                  alignment: isArabic ? Alignment.center : Alignment.center,
                  child: Padding(
                    padding: const EdgeInsetsDirectional.only(top: 8),
                    child: Text(
                      state.errorText.toString(),
                      style: context.textTheme.bodyMedium?.copyWith(
                        fontSize: 12,
                        color: AppColors.error,
                      ),
                    ),
                  ),
                );
              } else {
                return const SizedBox();
              }
            },
          ),
        ],
      ),
    );
  }
}