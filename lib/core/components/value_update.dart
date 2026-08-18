// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:enaya/components/text/custom_text.dart';
// import 'package:enaya/cubits/custom_items_cubits/loading_cubit/loading_cubit.dart';
// import 'package:enaya/cubits/custom_items_cubits/updateitem_cubit/updateitem_cubit.dart';
// import 'package:enaya/utility/app_theme.dart';
//
// class UpdatedWidget extends StatefulWidget {
//   final Widget? defaultValue;
//   final UpdateItemCubit? updateItemCubit;
//   const UpdatedWidget({super.key, this.updateItemCubit, this.defaultValue});
//   @override
//   State<UpdatedWidget> createState() => _UpdatedWidgetState();
// }
//
// class _UpdatedWidgetState extends State<UpdatedWidget> {
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<UpdateItemCubit, UpdateItemState>(
//       bloc: widget.updateItemCubit,
//       builder: (context, state) {
//         return CustomText(
//           fontSize: 14.sp,
//           fontFamily: AppFonts.fontRegular,
//           color: AppColors.secondaryColor,
//           maxLines: 1,
//           fontWeight:  FontWeight.normal,
//           textAlign:  TextAlign.start,
//           text:  ' ${state.item!.value} ',
//         );
//       },
//       listener: (context, state) {},
//     );
//   }
// }
//
// class UpdatedItems extends StatefulWidget {
//   final Widget show;
//   final Widget hide;
//   final Loading loadingCubit;
//   const UpdatedItems({super.key, required this.loadingCubit,required this.show,required this.hide});
//   @override
//   State<UpdatedItems> createState() => _UpdatedItemsState();
// }
//
// class _UpdatedItemsState extends State<UpdatedItems> {
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<Loading, LoadingState>(
//       bloc: widget.loadingCubit,
//       builder: (context, state) {
//         if (state is LoadingChange) {
//           if (state.loading == true) {
//             return widget.show;
//           } else {
//             return widget.hide;
//           }
//         } else {
//           return const SizedBox();
//         }
//       },
//       listener: (context, state) {},
//     );
//   }
// }
