import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../utility/app_setting.dart';
import '../utility/app_theme.dart';

class CustomExpansionTiles extends StatefulWidget {
  final List<AccordionItems> children;
  final Widget? hint;
  final Color? headerColor;
  final Color? bodyColor;
  final Color? dividerColor;
  final Color? iconBackgroundColor;
  final Function? onChange;
 final bool removePadding;
 final bool enableArrowOtherPosition;

  const CustomExpansionTiles({super.key,
    this.hint,
    required this.children,
    this.headerColor,
    this.bodyColor,
    this.dividerColor,
    this.removePadding=false,
    this.enableArrowOtherPosition=false,
    this.iconBackgroundColor,
    this.onChange,
  });

  @override
  State<CustomExpansionTiles> createState() => _CustomExpansionTilesState();
}

class _CustomExpansionTilesState extends State<CustomExpansionTiles> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: widget.children.map((e) {
            return displayExpand(e,widget.removePadding,widget.bodyColor);
          }).toList(),
        ),
        widget.hint!
      ],
    );
  }

  Widget displayExpand(AccordionItems accordionItems,bool removePadding,Color? bodyColor) {
    return Stack(children: [
      GestureDetector(
        onTap: () {
          for (var element in widget.children) {
            if (element == accordionItems) {
              element.state = !element.state;
              if (widget.onChange != null) {
                widget.onChange!(!element.state, element);
              }
            } else {
              element.state = true;
            }
          }
          setState(() {});
        },
        child: Container(
          margin:  EdgeInsets.symmetric(vertical: 8.h),
          padding:  removePadding ? null : EdgeInsets.all(16.sp),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.sp),
            color: bodyColor ?? AppColors.fillColorBackGround,
            border: Border.all(
              color: AppColors.mainColor,
            )
          ),
          child: Column(
            children: [
              Stack(
                children: [
                  accordionItems.accordionHeader,
                  Positioned(
                    top: widget.enableArrowOtherPosition?110.h:40.h,
                    left:  widget.enableArrowOtherPosition?isArabic ? 20.sp : null:isArabic ? 0 : null,
                    right:  widget.enableArrowOtherPosition?isArabic ? null : 20.sp:isArabic ? null : 0,
                    child:  Container(
                      padding:  EdgeInsets.all(2.sp),
                      decoration: const BoxDecoration(
                        color:AppColors.mainColor,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Icon(
                        accordionItems.state?Icons.keyboard_arrow_down:Icons.keyboard_arrow_up,
                          color: AppColors.white,size: 24.sp,
                        ),
                      ),
                    )
                  ),
                ],
              ),
              accordionItems.state
                  ? const SizedBox()
                  :  accordionItems.accordionBody,
            ],
          ),
        ),
      ),
    ]);
  }
}

class AccordionItems {
  final Widget accordionHeader;
  final Widget accordionBody;
  bool state;

  AccordionItems({
    this.state = true,
    required this.accordionHeader,
    required this.accordionBody,
  });
}
