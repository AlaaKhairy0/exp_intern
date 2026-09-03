import 'package:exp_intern_app/features/services/hours_service/presentation/screens/fixed_package_first_step/custom_time_picker/widgets/context_extension.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../core/components/button/button.dart';
import '../../../../../../../../core/utility/app_setting.dart';
import '../../../../../../../../core/utility/app_theme.dart';
import 'date_picker.dart';

// ignore: must_be_immutable
class BottomPicker extends StatefulWidget {
  ///The dateTime picker mode
  ///[CupertinoDatePickerMode.date] or [CupertinoDatePickerMode.dateAndTime] or [CupertinoDatePickerMode.time]
  late CupertinoDatePickerMode datePickerMode;

  BottomPicker.time({
    Key? key,
    this.description = '',
    this.isDismissible = false,
    this.onChange,
    this.onSubmit,
    this.initialDateTime,
    this.minuteInterval = 1,
    this.minDateTime,
    this.maxDateTime,
    this.use24hFormat = false,
    this.height,
    this.dateOrder
  }) : super(key: key) {
    datePickerMode = CupertinoDatePickerMode.time;
    if (initialDateTime == null) {
      final dateTime = DateTime.now();
      initialDateTime = DateTime(
        dateTime.year,
        dateTime.month,
        dateTime.day,
        dateTime.hour,
        0,
      );
    } else {
      initialDateTime = DateTime(
        initialDateTime!.year,
        initialDateTime!.month,
        initialDateTime!.day,
        initialDateTime!.hour,
        initialDateTime!.minute,
      );
    }
  }

  final String description;
  final bool isDismissible;
  late Function(dynamic)? onChange;
  late Function(dynamic)? onSubmit;
  late int selectedItemIndex;
  DateTime? initialDateTime;
  int? minuteInterval;
  DateTime? maxDateTime;
  DateTime? minDateTime;
  late bool use24hFormat;
  late DatePickerDateOrder? dateOrder;
  final double? height;

  void show(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isDismissible: isDismissible,
      enableDrag: true,
      constraints: BoxConstraints(
        maxWidth: context.bottomPickerWidth,
      ),
      backgroundColor: Colors.transparent,
      builder: (context) {
        return BottomSheet(
          backgroundColor: Colors.transparent,
          enableDrag: false,
          onClosing: () {},
          builder: (context) {
            return this;
          },
        );
      },
    );
  }

  @override
  State<BottomPicker> createState() => _BottomPickerState();
}

class _BottomPickerState extends State<BottomPicker> {
  late DateTime selectedDateTime;

  @override
  void initState() {
    super.initState();
      selectedDateTime = widget.initialDateTime ?? DateTime.now();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 20.h , right: 18.w , left: 18.w),
      height: widget.height ?? context.bottomPickerHeight,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(20.sp)
      ),
      child: Padding(
        padding:  EdgeInsets.all(8.0.sp),
        child: Column(
          children: [
            Padding(padding: EdgeInsets.only(left: 10.w, right: 10.w, bottom: 20.h,),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(vertical: 10.h),
                            child: Text(
                              isArabic
                                  ? "من فضلك قم بتحديد الوقت المطلوب لبدا الزيارة"
                                  : "Please specify the desired time to start your visit",
                              style: TextStyle(
                                fontFamily: AppFonts.fontMedium,
                                fontSize:  15.sp,
                                color:  AppColors.mainColor
                            ),
                          ),
                        ),
                        Text(
                          widget.description,
                          style: TextStyle(
                              fontFamily: AppFonts.fontMedium,
                              fontSize:  12.sp,
                              color:  AppColors.black
                          ),
                        ),
                      ],
                    ),
                  ),
                  // const CloseItem(),
                ]
              ),
            ),
            Expanded(
              child: DatePicker(
                  initialDateTime: widget.initialDateTime,
                  minuteInterval: widget.minuteInterval ?? 1,
                  maxDateTime: widget.maxDateTime,
                  minDateTime: widget.minDateTime,
                  mode: widget.datePickerMode,
                  onDateChanged: (DateTime date) {
                    selectedDateTime = date;
                    widget.onChange?.call(date);
                  },
                  use24hFormat: widget.use24hFormat,
                  dateOrder: widget.dateOrder,
                  textStyle: TextStyle(
                      fontFamily: AppFonts.fontMedium,
                      fontSize:  14.sp,
                      color:  AppColors.black
                  ),)
            ),
            Padding(
                padding:  EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h,),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomButton(
                        text: isArabic ? "موافق" : "OK",
                        fontSize: 15.sp,
                        width: 100.w,
                        radius: 12.sp,
                        onPressed: () {
                          widget.onSubmit?.call(selectedDateTime);
                          Navigator.pop(context);
                        },
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

