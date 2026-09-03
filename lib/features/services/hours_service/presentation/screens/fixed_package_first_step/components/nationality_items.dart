// import 'package:flutter/material.dart';
// import 'package:enaya/components/text/custom_text.dart';
// import 'package:enaya/controller/model/items.dart';
// import 'package:enaya/cubits/hourly/fixed_package_first_step_cubit/fixed_package_first_step_cubit.dart';
// import 'package:enaya/models/hourly/resource_group.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:enaya/utility/all_app_words.dart';
// import 'package:enaya/utility/app_theme.dart';
// class NationalityItems extends StatelessWidget {
//   final  ResourceGroup? resourceGroup ;
//   final FixedPackageFirstStepCubit? fixedPackageFirstStepCubit ;
//   const NationalityItems({Key? key , this.resourceGroup , this.fixedPackageFirstStepCubit}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return GestureDetector(
//       onTap: () {
//
//         if(fixedPackageFirstStepCubit!.resourceGroupName['edit'])
//           {
//             fixedPackageFirstStepCubit!.state.resourceGroup!.forEach((item) {
//               if (item.key == resourceGroup!.key) {
//                 item.state = true;
//               } else {
//                 item.state = false;
//               }
//             });
//
//
//             fixedPackageFirstStepCubit!.  resourceGroupItemsCubit.selectItems(
//                 Item(key: resourceGroup!.key,
//                     value: resourceGroup!.value));
//             fixedPackageFirstStepCubit!.nationalitySelected = true ;
//             fixedPackageFirstStepCubit!.updatedNationality();
//           }
//
//       },
//       child: Stack(
//         alignment: AlignmentDirectional.center,
//         children: [
//           Padding(
//             padding: EdgeInsets.all(8.0.h),
//             child: Container(
//               decoration: BoxDecoration(
//                   boxShadow: [
//                     BoxShadow(
//                       color: AppColors.secondaryColorOne.withOpacity(0.1) ,
//                       spreadRadius: 1,
//                       blurRadius: 5,
//                       offset: Offset(0, 3), // changes position of shadow
//                     ),
//                   ],
//                   color:
//                   resourceGroup!.state
//                       ? AppColors.green
//                       : AppColors.white,
//                   borderRadius: BorderRadius.circular(6.sp)),
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.all(10.h),
//                     child: Container(
//                       width: 110.w,
//                       height: 60.h,
//                       child: resourceGroup!.image != ""
//                           ? FadeInImage.assetNetwork(
//                         imageErrorBuilder: (BuildContext context,
//                             Object exception, StackTrace? stackTrace) {
//                           return Container(
//                             child: Container(
//                                 child: Image.asset(AppImage.noFlag)),
//                           );
//                         },
//                         placeholder: Assets.imgSpinningEnayaLogo,
//                         image: resourceGroup!.image!,
//                       )
//                           : Image.asset(AppImage.noFlag),
//                       decoration: BoxDecoration(
//                         shape: BoxShape.rectangle,
//                       ),
//                     ),
//                   ),
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       CustomTextAutoSize(
//                         text: resourceGroup!.value!,
//                         fontSize: 18.sp,
//                         fontFamily: AppFonts.fontMedium,
//                         color: resourceGroup!.state
//                             ? AppColors.white
//                             : AppColors.black,
//                       ),
//
//                       SizedBox(
//                         height: 10.h,
//                       )
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           resourceGroup!.state
//               ? Positioned(
//             top: 40.h,
//             child: Container(
//               decoration: BoxDecoration(
//                   shape: BoxShape.circle, color: AppColors.mainColor),
//               height: 22.h,
//               width: 22.w,
//               child: Padding(
//                 padding: EdgeInsets.all(0.0),
//                 child: Icon(
//                   Icons.check,
//                   color: AppColors.white,
//                   size: 18.sp,
//                 ),
//               ),
//             ),
//           )
//               : const SizedBox(),
//         ],
//       ),
//     );
//   }
// }
