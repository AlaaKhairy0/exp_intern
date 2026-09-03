import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../helper/calender_date_custom_day/model/day_custom.dart';
import '../../utility/app_theme.dart';

class RangePickerCustom extends StatefulWidget {
  final List<DayCustom> day;
  final int? firstVisitExp;
  final Function onDateSelect;
  final DateTime? minDate;
  final List<DateTime>? disableDays;
  final DateTime? maxDate;
  final bool isPostponed;

  const RangePickerCustom(
      {Key? key,
      required this.day,
      this.firstVisitExp,
      this.disableDays,
      required this.onDateSelect,
      this.isPostponed = false,
      this.maxDate,
      this.minDate})
      : super(key: key);

  @override
  State<RangePickerCustom> createState() => _RangePickerCustomState();
}

class _RangePickerCustomState extends State<RangePickerCustom> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.sp),
      clipBehavior: Clip.antiAliasWithSaveLayer,
      decoration: BoxDecoration(
        border: Border.all(
          width: 1,
          color: AppColors.fillColorBorder,
        ),
        color: AppColors.fillColorBackGround,
        borderRadius: BorderRadius.circular(16.sp),
      ),
      child: SfDateRangePicker(
        navigationMode: DateRangePickerNavigationMode.snap,
        headerHeight: 45.h,
        headerStyle: DateRangePickerHeaderStyle(
            textAlign: TextAlign.center,
            // backgroundColor: AppColors.fillColorBackGround,
            textStyle: TextStyle(
              color: AppColors.mainColor,
              fontWeight: AppFonts.w400,
              fontFamily: AppFonts.fontRegular,
            ),
        ),
        monthViewSettings: DateRangePickerMonthViewSettings(
          viewHeaderStyle: DateRangePickerViewHeaderStyle(
            backgroundColor: Colors.transparent,
            textStyle: TextStyle(
                color: AppColors.textBlack,
                // fontSize: 14.sp,
                // fontFamily: AppFonts.fontAHDB,
                inherit: true,
                overflow: TextOverflow.clip),
          ),
        ),
        view: DateRangePickerView.month,
        enablePastDates: false,
        minDate: widget.minDate ?? DateTime.now(),
        maxDate: widget.firstVisitExp != null
            ? DateTime.now().add(Duration(days: widget.firstVisitExp!))
            : widget.maxDate,
        showNavigationArrow: true,
        allowViewNavigation: false,
        enableMultiView: false,
        monthCellStyle: DateRangePickerMonthCellStyle(
            todayTextStyle:TextStyle(
            color: AppColors.textBlack,
            fontSize: 14.sp,
            fontWeight: AppFonts.w400,
            fontFamily: AppFonts.fontRegular,
            inherit: true,
            overflow: TextOverflow.clip),
      ),
        selectionColor: AppColors.cardColor4,
        cellBuilder: (context, cellDetails) {
          return Container(
            margin: EdgeInsets.all(1.sp),
            decoration: BoxDecoration(
              color: widget.day.any((element) {
                return (widget.isPostponed
                        ? element.date == cellDetails.date
                        : element.index == cellDetails.date.weekday &&
                    !widget.disableDays!
                        .contains(cellDetails.date)) &&
                    (widget.minDate != null
                        ? cellDetails.date.isAfter(
                            widget.minDate!.add(const Duration(days: -1)))
                        : cellDetails.date.isAfter(DateTime.now())) &&
                    (cellDetails.date.isBefore(
                      (widget.firstVisitExp != null)
                          ? DateTime.now()
                              .add(Duration(days: (widget.firstVisitExp!)))
                          : widget.maxDate!.add(const Duration(days: 1)),
                    ));
              })
                  ? AppColors.mainColor
                  : Colors.transparent,
              // borderRadius: BorderRadius.circular(5.sp),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: CircleAvatar(
                backgroundColor: DateFormat('dd/MM/y').format(DateTime.now()) ==
                        DateFormat('dd/MM/y').format(cellDetails.date)
                    ? AppColors.mainColor
                    : Colors.transparent,
                child: Padding(
                  padding: DateFormat('dd/MM/y').format(DateTime.now()) ==
                          DateFormat('dd/MM/y').format(cellDetails.date)
                      ?  EdgeInsets.all(8.sp)
                      : const EdgeInsets.all(0),
                  child: Center(
                    child: Text(
                      cellDetails.date.day.toString(),
                      style: TextStyle(
                        fontSize: 14.sp,
                        // fontFamily: AppFonts.fontMedium,
                        color: widget.day.any((element) {
                          return (widget.isPostponed
                                  ? element.date == cellDetails.date
                                  : element.index == cellDetails.date.weekday &&
                              !widget.disableDays!
                                  .contains(cellDetails.date)) &&
                              (widget.minDate != null
                                  ? cellDetails.date.isAfter(widget.minDate!
                                      .add(const Duration(days: -1)))
                                  : cellDetails.date.isAfter(DateTime.now())) &&
                              (cellDetails.date.isBefore(
                                (widget.firstVisitExp != null)
                                    ? DateTime.now().add(
                                        Duration(days: (widget.firstVisitExp!)))
                                    : widget.maxDate!
                                        .add(const Duration(days: 1)),
                              ));
                        })
                            ? AppColors.white
                            : AppColors.textBlack,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
        controller: DateRangePickerController(),
        selectionShape: DateRangePickerSelectionShape.rectangle,
        onSelectionChanged: (DateRangePickerSelectionChangedArgs
            dateRangePickerSelectionChangedArgs) {
          widget.onDateSelect(dateRangePickerSelectionChangedArgs);
        },
        selectableDayPredicate: (date) {
          try {
            if (widget.isPostponed
                ? (!widget.day.any((element) => element.date == date))
                : (!widget.day
                    .any((element) => element.index == date.weekday &&
                !widget.disableDays!
                    .contains(date)))) {
              return false;
            } else {
              return true;
            }
          } catch (ex) {
            return false;
          }
        },
      ),
    );
  }
}
