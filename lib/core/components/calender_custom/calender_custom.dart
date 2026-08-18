// import 'package:flutter_rounded_date_picker/flutter_rounded_date_picker.dart';
// import 'package:enaya/components/alert/custom_alert_message.dart';
// import 'package:enaya/cubits/custom_items_cubits/selectitems_cubit/selectitems_cubit.dart';
// import 'package:enaya/components/custom_alert_select_item.dart';
// import 'package:enaya/cubits/custom_items_cubits/updateitem_cubit/updateitem_cubit.dart';
// import 'package:enaya/helper/calender_date_custom_day/calender_day_custom_day.dart';
// import 'package:enaya/utility/all_app_words.dart';
// import 'package:enaya/utility/app_setting.dart';
// import 'package:enaya/utility/app_theme.dart';
// import 'package:enaya/controller/model/items.dart';
// import 'package:enaya/helper/calender_date_custom_day/model/day_custom.dart';
// import 'package:enaya/helper/lang.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:intl/intl.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
//
// class CalenderManger {
//
//   static customCalender({
//     required List<DayCustom> daysList,
//     SelectitemsCubit? selectItemsCubit,
//     String? helpText,
//     DateTime? firstDate,
//     DateTime? lastDate,}
//   ) {
//     return showRoundedDatePicker(
//
//
//
//         context: Get.context!,
//
//         initialDate:getInitialDate(daysList.first.index, null),
//
//         selectableDayPredicate: (DateTime val) {
//           if (!daysList.any((element) => element.index == val.weekday)) {
//             return false;
//           } else {
//             return true;
//           }
//         },
//
//         firstDate: firstDate,
//         lastDate: lastDate,
//         textPositiveButton: GlobalWords.ok.tr,
//         textNegativeButton: GlobalWords.close.tr,
//         locale: Locale( isArabic? "ar" : "en" , ""),
//         barrierDismissible: false,
//         height: 350.h,
//         borderRadius: 20.sp,
//
//         // customWeekDays: [
//         //   isArabic?"الاحد" :"Sunday",
//         //  isArabic? "الاتنين" : "Monday",
//         //  isArabic? "الثلاثاء" : "Tuesday",
//         //  isArabic? "الاربعاء" : "Wednesday" ,
//         //  isArabic? "الخميس" : "Thursday",
//         //  isArabic? "الجمعه" : "Friday",
//         //  isArabic? "السبت": "Saturday"
//         // ],
//
//
//
//         styleDatePicker: MaterialRoundedDatePickerStyle(
//           backgroundHeader: AppColors.mainColor,
//
//           textStyleMonthYearHeader: TextStyle(
//               color: AppColors.black,
//               fontSize: 16.h,
//               fontFamily: AppFonts.fontMedium),
//
//           textStyleDayButton: TextStyle(
//               color: AppColors.white,
//               fontSize: 20.sp,
//               fontFamily: AppFonts.fontMedium),
//           textStyleYearButton: TextStyle(
//               fontSize: 15.h,
//               color: AppColors.white,
//               fontFamily: AppFonts.fontMedium),
//           textStyleDayHeader: TextStyle(
//               fontSize: 12.h,
//               color: AppColors.secondaryColorOne.withOpacity(.5),
//               fontFamily: AppFonts.fontMedium),
//
//           paddingActionBar:
//               EdgeInsets.only(left: 20.w, right: 20.w, bottom: 10.h),
//           paddingMonthHeader: EdgeInsets.all(8.h),
//           // textStyleCurrentDayOnCalendar:
//           // TextStyle( color: Colors.black, fontWeight: FontWeight.bold),
//
//           textStyleDayOnCalendar: TextStyle(
//               color: AppColors.black, fontFamily: AppFonts.fontMedium),
//           textStyleDayOnCalendarSelected: TextStyle(
//               color: AppColors.white,
//               fontWeight: FontWeight.bold,
//               fontFamily: AppFonts.fontMedium),
//           textStyleDayOnCalendarDisabled: TextStyle(
//               color: AppColors.secondaryColorOne.withOpacity(.5),
//               fontFamily: AppFonts.fontMedium),
//
//           // textStyleButtonAction: TextStyle(fontSize: 28, color: Colors.white),
//           textStyleButtonPositive: TextStyle(
//               fontSize: 18.h,
//               color: AppColors.black,
//               fontFamily: AppFonts.fontMedium),
//           textStyleButtonNegative: TextStyle(
//               fontSize: 18.h,
//               color: AppColors.black,
//               fontFamily: AppFonts.fontMedium),
//           decorationDateSelected:
//               BoxDecoration(color: AppColors.mainColor, shape: BoxShape.circle),
//         ),
//         styleYearPicker: MaterialRoundedYearPickerStyle(
//           textStyleYear: TextStyle(color: Colors.black),
//           textStyleYearSelected:
//               TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
//         ),
//         onTapDay: (DateTime dateTime, bool available) {
//           if (!available) {
//             customAlertMessage(
//               txt: "عفوا هذا التاريخ غير متاح",
//               alertType: GlobalWords.sorry.tr,
//             );
//             return available;
//           } else {
//             var formatter = new DateFormat('dd/MM/y');
//             String formatted = formatter.format(dateTime);
//             selectItemsCubit!.selectItems(Item(key: dateTime.toString() , value: formatted));
//             // updateitemCubit
//             //     .updateItem(Item(value: formatted, key: dateTime.toString()));
//             return available;
//           }
//         });
//
//
//
//     // onTapDay: (val , bool ) {
//     //   if(val.isAfter(firstDate) )
//     //     {
//     //       if (!daysList.any((element) => element.index == val.weekday)) {
//     //         return false;
//     //       } else {
//     //         var formatter = new DateFormat('dd/MM/y');
//     //         String formatted = formatter.format(val);
//     //         updateitemCubit
//     //             .updateItem(Item(value: formatted, key: val.toString()));
//     //         return true;
//     //       }
//     //     }else{
//     //     return false;
//     //   }
//     //
//     //
//     // }
//   }
//
//   static calenderWithAvilableDayList(
//     List<String> dayStringList,
//     UpdateitemCubit updateItemCubit,
//     String helpText,
//   ) {
//     return showDatePicker(
//       context: Get.context!,
//       initialDate: DaysManger.getDateFromString(dayStringList[0]),
//       selectableDayPredicate: (DateTime val) {
//         if (!dayStringList.any(
//             (element) => element == DaysManger.getDayFormatedString(val))) {
//           return false;
//         } else {
//           return true;
//         }
//       },
//       firstDate: DaysManger.getDateFromString(dayStringList[0]),
//       lastDate:
//           DaysManger.getDateFromString(dayStringList[dayStringList.length - 1]),
//       helpText: HourlyTR.calenderselectday.tr,
//       confirmText: GlobalWords.ok.tr,
//       cancelText: GlobalWords.close.tr,
//       builder: (BuildContext context, Widget? child) {
//         return Theme(
//           data: ThemeData(
//             colorScheme: ColorScheme.light(
//               primary: AppColors.mainColor,
//               onPrimary: Colors.white,
//               surface: AppColors.mainColor,
//               onSurface: Colors.black,
//             ),
//             fontFamily: AppFonts.fontLight,
//             textTheme: TextTheme(
//               headline4: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
//             ),
//             accentTextTheme: TextTheme(
//               headline4: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
//             ),
//             highlightColor: Colors.grey,
//           ),
//           child: child!,
//         );
//       },
//     ).then(
//       (pickedDate) {
//         if (pickedDate == null) {
//           print('No day Selected ');
//         } else {
//           var formatter = new DateFormat('dd/MM/y');
//           String formatted = formatter.format(pickedDate);
//           updateItemCubit
//               .updateItem(Item(value: formatted, key: pickedDate.toString()));
//           print(formatted);
//         }
//       },
//     );
//   }
// }
//
// DateTime getInitialDate(int? firstWeekDay, DateTime? dateTime) {
//   if (dateTime == null) {
//     dateTime = DateTime.now();
//   }
//   if (dateTime.weekday != firstWeekDay) {
//     return getInitialDate(
//       firstWeekDay,
//       dateTime.add(
//         Duration(days: 1),
//       ),
//     );
//   } else {
//     return dateTime;
//   }
// }
//
