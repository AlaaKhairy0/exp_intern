import 'package:exp_intern_app/core/config/app_config.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import '../cubits/selectitems_cubit/model/items.dart';
import '../cubits/selectitems_cubit/selectitems_cubit.dart';

class CustomAlertSelectItems {
  static customSelectItems({
    required String displayName,
    required SelectitemsCubit selectItemsCubit,
    required Function(Item item) afterSelectItem,
  }) {
    final bool isArabic = AppConfig.langCode == 'ar';
    return showDialog(
      context: Get.context!,
      builder: (context) {
        return BlocConsumer<SelectitemsCubit, SelectitemsState>(
          bloc: selectItemsCubit,
          listener: (context, state) {},
          builder: (context, state) {
            return SimpleDialog(
              insetPadding: const EdgeInsets.all(20),
              contentPadding: const EdgeInsets.all(0),
              clipBehavior: Clip.antiAliasWithSaveLayer,
              shape: const RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(30)),
              ),
              title: Column(
                children: [
                  selectItemsCubit.state.items != null &&
                          selectItemsCubit.state.items!.length > 10
                      ? SizedBox(
                          height: 48,
                          child: Center(
                            child: TextFormField(
                              cursorColor: context.colors.primary,
                              onChanged: (val) {
                                selectItemsCubit.searchInItemsList(val);
                              },
                              textAlign: TextAlign.center,
                              decoration: InputDecoration(
                                hintText: isArabic ? "بحث" : "Search",
                                contentPadding: const EdgeInsets.symmetric(
                                  horizontal: 32,
                                  vertical: 5,
                                ),
                                floatingLabelBehavior:
                                    FloatingLabelBehavior.always,
                                hintStyle: TextStyle(
                                  fontSize: 16,
                                  color: context.colors.primary,
                                  fontWeight: FontWeight.w400,
                                ),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: const BorderSide(),
                                  gapPadding: 10,
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(30),
                                  borderSide: const BorderSide(),
                                ),
                              ),
                              style: TextStyle(
                                fontSize: 16,
                                color: context.colors.onSurface,
                              ),
                            ),
                          ),
                        )
                      : const SizedBox(),
                  SizedBox(
                    height:
                        selectItemsCubit.state.items != null &&
                            selectItemsCubit.state.items!.length > 10
                        ? 16
                        : 0,
                  ),
                  Text(
                    displayName,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: context.colors.secondary,
                      fontSize: 18,
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
              children: [
                selectItemsCubit.state.items != null &&
                        selectItemsCubit.state.items!.isNotEmpty
                    ? Stack(
                        alignment: AlignmentDirectional.bottomCenter,
                        children: [
                          SizedBox(
                            width: MediaQuery.of(context).size.width,
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(3, 10, 3, 30),
                              child: SingleChildScrollView(
                                physics: const BouncingScrollPhysics(),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    for (
                                      int i = 0;
                                      i <
                                          selectItemsCubit
                                              .state
                                              .searchItemsList!
                                              .length;
                                      i++
                                    )
                                      GestureDetector(
                                        onTap: () {
                                          selectItemsCubit.selectItems(
                                            selectItemsCubit
                                                .state
                                                .searchItemsList![i],
                                          );
                                          afterSelectItem(
                                            selectItemsCubit
                                                .state
                                                .searchItemsList![i],
                                          );
                                          Navigator.of(context).pop();
                                        },
                                        child: Container(
                                          color: context.colors.surface,
                                          width: MediaQuery.of(
                                            context,
                                          ).size.width,
                                          child: Center(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Text(
                                                  selectItemsCubit
                                                      .state
                                                      .searchItemsList![i]
                                                      .value
                                                      .toString(),
                                                  textAlign: TextAlign.center,
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w400,
                                                    color: context
                                                        .colors
                                                        .onSurface,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 30,
                                                        vertical: 10,
                                                      ),
                                                  child:
                                                      i ==
                                                          selectItemsCubit
                                                                  .state
                                                                  .searchItemsList!
                                                                  .length -
                                                              1
                                                      ? const SizedBox()
                                                      : const Divider(
                                                          thickness: 0.5,
                                                          height: 0.5,
                                                        ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    selectItemsCubit.state.items!.isEmpty &&
                                            selectItemsCubit.state.searchWord ==
                                                null
                                        ? Padding(
                                            padding: const EdgeInsets.all(16),
                                            child: Text(
                                              isArabic
                                                  ? "لا تتوفر بيانات فى $displayName "
                                                  : "Not Found Data In $displayName",
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700,
                                                color: context.colors.primary,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          )
                                        : const SizedBox(),
                                    selectItemsCubit
                                                .state
                                                .searchItemsList!
                                                .isEmpty &&
                                            selectItemsCubit.state.searchWord !=
                                                null
                                        ? Padding(
                                            padding:
                                                const EdgeInsets.all(16) +
                                                const EdgeInsets.only(
                                                  bottom: 16,
                                                ),
                                            child: Text(
                                              isArabic
                                                  ? ' لا يحتوى على  " ${selectItemsCubit.state.searchWord} "'
                                                  : 'No data contain  " ${selectItemsCubit.state.searchWord} "',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w700,
                                                color: context.colors.primary,
                                              ),
                                              textAlign: TextAlign.center,
                                            ),
                                          )
                                        : const SizedBox(),
                                    const SizedBox(height: 40),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      )
                    : Container(
                        width: MediaQuery.of(context).size.width,
                        padding: const EdgeInsets.only(bottom: 50),
                        child: Center(child: const Text('No Data Found')),
                      ),
              ],
            );
          },
        );
      },
    );
  }
}
