import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import '../../../../../../../core/components/Text/custom_text.dart';
import '../../../../../../../core/utility/all_app_words.dart';
import '../../../../../../../core/utility/app_theme.dart';
import '../../../../data/models/contract_visits.dart';

class VisitItem extends StatelessWidget {
  final Datum visitItem ;
  final Function(String , String?) onPressed ;

  const VisitItem({Key? key, required this.visitItem, required this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GestureDetector(
          onTap: (){
            if( (visitItem.visitType != null && visitItem.visitType == 3) || visitItem.isVisitPostponed){
              onPressed(visitItem.id! , visitItem.newDateSelectPostponed);
            }
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 6.h),
            decoration: BoxDecoration(
              // boxShadow: [
              //   // BoxShadow(
              //   //   color: AppColors.black.withOpacity(0.01),
              //   //   spreadRadius: 1,
              //   //   blurRadius: 5,
              //   //   offset: const Offset(0, 0), // changes position of shadow
              //   // ),
              // ],
              color: visitItem.isVisitPostponed ? AppColors.mainColor
                  : visitItem.visitType == 3 ? AppColors.type3 : AppColors.fillColorBackGround,
              // border: visitItem.isVisitPostponed ? null : Border.all(color: AppColors.mainColor.withOpacity(.2) , width: 1 ),
              borderRadius: BorderRadius.all(Radius.circular(16.sp)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 14.w ),
                  margin: EdgeInsets.only(top: 10.h),
                  child: Row(
                    children: [
                      SvgPicture.asset(AppImage.bag,color: visitItem.isVisitPostponed ? AppColors.white
                          : visitItem.visitType == 3 ? AppColors.red : AppColors.mainColor,),
                      SizedBox(width: 10.w,),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                (visitItem.visitType == 3 || visitItem.isVisitPostponed) ?
                                Expanded(
                                  child: Row(
                                    children: [
                                      CustomText(
                                        text: visitItem.dateStr.toString(),
                                        color: visitItem.isVisitPostponed ? AppColors.white
                                            : visitItem.visitType == 3 ? AppColors.red : AppColors.mainColor,
                                        fontFamily: AppFonts.fontRegular,
                                        fontSize: 16.sp,
                                      ),
                                      SizedBox(width: 8.w,),
                                      CustomText(
                                        text: visitItem.date.toString(),
                                        color: visitItem.isVisitPostponed ? AppColors.white
                                            : visitItem.visitType == 3 ? AppColors.red : AppColors.black,
                                        fontFamily: AppFonts.fontRegular,
                                        fontSize: 16.sp,
                                        height: 1.6,
                                      ),
                                    ],
                                  ),
                                ) : Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(height: 4.h,),
                                      CustomText(
                                        text: visitItem.dateStr.toString(),
                                        color: visitItem.isVisitPostponed ? AppColors.white
                                            : visitItem.visitType == 3 ? AppColors.red : AppColors.mainColor,
                                        fontFamily: AppFonts.fontRegular,
                                        fontSize: 16.sp,
                                      ),
                                      SizedBox(height: 4.h,),
                                      CustomText(
                                        text: visitItem.date.toString(),
                                        color: visitItem.isVisitPostponed ? AppColors.white
                                            : visitItem.visitType == 3 ? AppColors.red : AppColors.black,
                                        fontFamily: AppFonts.fontRegular,
                                        fontSize: 16.sp,
                                        height: 1.6,
                                      ),
                                    ],
                                  ),
                                ),
                                (visitItem.visitType != null && visitItem.visitType == 2) ? Row(
                                children: [
                                    SvgPicture.asset(AppImage.gift,
                                    width: 30.w,
                                    ),
                                    SizedBox(width: 4.w,),
                                    CustomText(
                                      textAlign: TextAlign.center,
                                      text: AppWords.freeVisit.tr,
                                      color: AppColors.black,
                                      maxLines: 2,
                                      fontFamily: AppFonts.fontMedium,
                                      fontSize: 10.sp,
                                    ),
                                ],
                                ) : Container()
                              ],
                            ),

                            (visitItem.postPondReasone != null &&
                                visitItem.postPondReasone.toString().isNotEmpty)
                                ? SizedBox(height: 6.h,) : Container(),

                            (visitItem.postPondReasone != null &&
                                visitItem.postPondReasone.toString().isNotEmpty)
                                ? CustomText(
                                    text: visitItem.postPondReasone.toString(),
                                    color: visitItem.isVisitPostponed
                                         ? AppColors.white
                                         : AppColors.red,
                                    height: 1.2,
                                    fontFamily: AppFonts.fontRegular,
                                    fontSize: 12.sp,
                            ) : Container(),

                            SizedBox(height: 6.h,),
                          ],
                        ),
                      ),
                      (visitItem.visitType != null && visitItem.visitType == 3) || visitItem.isVisitPostponed
                          ? SvgPicture.asset(visitItem.isVisitPostponed ? AppImage.switchWhiteIcon
                          : AppImage.switchIcon,)
                          : Container(),
                    ],
                  ),
                ),
                visitItem.isVisitPostponed
                    ? Divider(thickness: 1, color: AppColors.white,)
                    : Container(),
                visitItem.isVisitPostponed ? Container(
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  margin: EdgeInsets.only(top: 2.h , bottom: 4.h),
                  child: Row(
                    children: [
                      Container(
                          padding: EdgeInsets.only(top: 4.h),
                          child: SvgPicture.asset(AppImage.item , height: 15.h,color: AppColors.secondaryColor,)),
                      SizedBox(
                        width: 6.w,
                      ),
                      CustomText(
                        text: HourlyTR.anotherDay.tr,
                        color: AppColors.white,
                        fontFamily: AppFonts.fontRegular,
                        fontSize: 12.sp,
                      ),
                      SizedBox(
                        width: 4.w,
                      ),
                      Expanded(
                        child: CustomText(
                          text: visitItem.newDateSelectPostponed.toString(),
                          color: AppColors.white,
                          fontFamily: AppFonts.fontRegular,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ) : Container(),

                visitItem.isVisitPostponed ? Container() : SizedBox(height: 8.h,),

              ],
            ),
          ),
        ),
      ],
    );

  }
}
