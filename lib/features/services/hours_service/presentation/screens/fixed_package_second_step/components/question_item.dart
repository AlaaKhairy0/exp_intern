// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get_utils/get_utils.dart';
//
// import '../../../../../../../core/components/Text/custom_text.dart';
// import '../../../../../../../core/components/button/button.dart';
// import '../../../../../../../core/components/radio_option/custom_radio_option.dart';
// import '../../../../../../../core/cubits/generic_cubit/generic_cubit.dart';
// import '../../../../../../../core/utility/all_app_words.dart';
// import '../../../../../../../core/utility/app_theme.dart';
//
//
// class QuestionItem extends StatelessWidget {
//   final GenericCubit<List<CovidQuestionnaire>> questionCubit;
//   final GenericCubit<bool> isUserCompleteQuestionCubit ;
//   final GenericCubit<bool> isisUserSelectValidDataCubit ;
//   final Function onPressed;
//
//   const QuestionItem(
//       {Key? key,
//         required this.questionCubit,
//         required this.onPressed,
//         required this.isisUserSelectValidDataCubit,
//         required this.isUserCompleteQuestionCubit})
//       : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: 1.sw,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.stretch,
//         children: [
//           BlocBuilder<GenericCubit<List<CovidQuestionnaire>>, GenericState<List<CovidQuestionnaire>>>(
//             bloc: questionCubit,
//             builder: (context, state) {
//               return Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 mainAxisAlignment: MainAxisAlignment.start,
//                 children: [
//                   for (int index = 0; index < state.data!.length; index++)
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Wrap(
//                           crossAxisAlignment: WrapCrossAlignment.start,
//                           children: [
//                             CustomText(
//                               text: '${questionCubit.state.data![index].title}',
//                               color: AppColors.black,
//                               fontSize: 14.sp,
//                               fontFamily: AppFonts.fontBold,
//                             )
//                           ],
//                         ),
//                         SingleChildScrollView(
//                           scrollDirection: Axis.horizontal,
//                           child: Row(
//                             children: questionCubit.state.data![index].options!
//                                 .map((e) {
//                               return Row(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   CustomRadioOption<Option?>(
//                                     value: questionCubit.state.data![index].options![questionCubit.state.data![index].options!.indexOf(e)],
//                                     groupValue: questionCubit.state.data![index].answer,
//                                     onChanged: (v) {
//                                       state.data![index].answer = v;
//                                       questionCubit.update(data: state.data!);
//                                     },
//                                     labelWidget: CustomText(
//                                       text: questionCubit.state.data![index].options![questionCubit.state.data![index].options!.indexOf(e)].label!,
//                                       color: AppColors.black,
//                                       fontSize: 14.sp,
//                                       // fontFamily: AppFonts.fontBold,
//                                     ),
//                                   ),
//                                   SizedBox(width: 20.w,),
//                                 ],
//                               );
//                             }).toList(),
//                           ),
//                         ),
//                       ],
//                     ),
//                   SizedBox(height: 10.h,),
//                 ],
//               );
//             },
//           ),
//
//           /// VALIDATION FOR ALL QUESTION MUST BE SELECT
//           BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
//             bloc: isUserCompleteQuestionCubit,
//             builder: (context, state) {
//               return isUserCompleteQuestionCubit.state.data! ? Container() :Center(
//                 child: CustomText(
//                   text: HourlyTR.pleaseselectallquestions.tr,
//                   color: AppColors.red,
//                   fontSize: 12.sp,
//                   fontFamily: AppFonts.fontRegular,
//                 ),
//               );
//             },
//           ),
//           /// VALIDATION FOR ALL QUESTION MUST BE VALID ANSWER
//           BlocBuilder<GenericCubit<bool>, GenericState<bool>>(
//             bloc: isisUserSelectValidDataCubit,
//             builder: (context, state) {
//               return isisUserSelectValidDataCubit.state.data!
//                   ? Container()
//                   : Center(
//                 child: CustomText(
//                   text: HourlyTR.ministryofHealthmessage.tr,
//                   color: AppColors.red,
//                   fontSize: 12.sp,
//                   fontFamily: AppFonts.fontRegular,
//                 ),
//               );
//             },
//           ),
//           /// CHECK FOR BUTTON VALIDATION
//           Container(
//             padding: EdgeInsets.symmetric(vertical: 10.h , horizontal: 30.w),
//             child: CustomButton(
//               text: GlobalWords.ok.tr,
//               fontSize: 16.h,
//               color: AppColors.mainColor,
//               height: 50.h,
//               onPressed: () {
//                 for (CovidQuestionnaire question in questionCubit.state.data!) {
//                   if (question.answer == null) {
//                     isUserCompleteQuestionCubit.update(data: false);
//                     return;
//                   }
//                 }
//                 isUserCompleteQuestionCubit.update(data: true);
//                 questionCubit.update(data: questionCubit.state.data!);
//
//                 for (CovidQuestionnaire question in questionCubit.state.data!) {
//                   if ( question.answer!.valid == false) {
//                     isisUserSelectValidDataCubit.update(data: false);
//                     return;
//                   }
//                 }
//                 onPressed();
//               },
//             ),
//           )
//         ],
//       ),
//     );
//   }
// }
