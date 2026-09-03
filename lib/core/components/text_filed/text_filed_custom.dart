import 'package:exp_intern_app/core/helper/build_context_extension.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../helper/validation_form.dart';
import '../../utility/app_theme.dart';

// ignore: must_be_immutable
// class CustomTextField extends StatefulWidget {
//   final TextInputType inputType;
//   final String labelText;
//   final String hintText;
//   final double? hintTextSize;
//   final TextFieldValidatorType? textFieldVaidType;
//   final TextEditingController controller;
//   TextEditingController? confirmPasswordController;
//   final String? firstPasswordToConfirm;
//   Widget? icon;
//   Widget? suffixIcon;
//   bool obscureText;
//   int? maxLength;
//   int maxLines;
//   bool isDisable = false;
//   bool addSizedBoxMoreLine;
//   double? iconDataHeight ;
//   EdgeInsetsGeometry? contentPadding ;
//   double? iconDataWidth ;
//   Color? fillColor ;
//   final String? iconData;
//   final Function(String)? onChange ;
//
//
//   CustomTextField(
//       {super.key, required this.controller,
//       required this.inputType,
//       this.obscureText = false,
//       this.confirmPasswordController,
//       required this.labelText,
//       required this.hintText,
//        this.hintTextSize,
//       required this.textFieldVaidType,
//       this.icon,
//       this.addSizedBoxMoreLine = false,
//       this.suffixIcon,
//       this.fillColor,
//       this.maxLength,
//       this.maxLines = 1,
//       this.iconDataHeight,
//       this.iconDataWidth,
//       this.contentPadding,
//       this.isDisable = false,
//       this.firstPasswordToConfirm ,
//       this.iconData,
//       this.onChange,
//
//       });
//
//   @override
//   State<CustomTextField> createState() =>
//       _CustomTextFieldState();
// }
// class _CustomTextFieldState extends State<CustomTextField> {
//   @override
//   Widget build(BuildContext context) {
//     return Theme(
//       data: Theme.of(context).copyWith(
//         hintColor: AppColors.fillColorBorder,
//       ),
//       child: TextFormField(
//
//         autovalidateMode: AutovalidateMode.onUserInteraction,
//         cursorColor: AppColors.mainColor,
//         controller: widget.controller,
//         autofocus: false,
//         maxLength: widget.maxLength,
//         maxLines: widget.maxLines,
//         keyboardType: widget.inputType,
//         obscureText: widget.obscureText,
//         obscuringCharacter: '*',
//         readOnly: widget.isDisable,
//         onChanged: (v){
//           if(widget.onChange != null) {
//             widget.onChange!(v);
//           }
//         },
//         validator: (v) => validation(
//             type: widget.textFieldVaidType!,
//             value: v!,
//             firstPasswordForConfirm: widget.textFieldVaidType ==
//                 TextFieldValidatorType.ConfirmPassword
//                 ? widget.confirmPasswordController!.value.text
//                 : ""),
//         decoration: InputDecoration(
//           errorMaxLines: 5,
//           counter: const Offstage(),
//           prefixIcon: widget.iconData != null
//               ? Padding(
//             padding: EdgeInsets.all(13.sp),
//             child: SvgPicture.asset(
//               widget.iconData!,
//               height: widget.iconDataHeight ?? 10.h,
//               width: widget.iconDataWidth ?? 10.w,
//             ),
//           ) : widget.addSizedBoxMoreLine ? const SizedBox() : null,
//           errorStyle: TextStyle(
//               fontFamily: AppFonts.fontRegular,
//               fontSize: 10.sp,
//               color: AppColors.red),
//           fillColor: widget.isDisable ? AppColors.fillColorBackGround : AppColors.fillColorBackGround,
//           filled: true,
//           contentPadding: widget.contentPadding ?? EdgeInsets.only(left: 10.w, right: 10.w, top: 14.h, bottom: 14.h),
//           alignLabelWithHint: true,
//           suffixIcon: widget.suffixIcon ?? (widget.textFieldVaidType == TextFieldValidatorType.Password ||
//                   widget.textFieldVaidType ==
//                       TextFieldValidatorType.ConfirmPassword
//               ? GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       widget.obscureText = !widget.obscureText;
//                     });
//                   },
//                   child: widget.obscureText ? Icon(Icons.visibility_off,
//                       color: AppColors.black.withOpacity(.5), size: 20.sp) : Icon(Icons.visibility,
//                       color: AppColors.black.withOpacity(.5), size: 20.sp),
//                 )
//               : const SizedBox(
//                   height: 0,
//                   width: 0,
//                 )),
//           hintText: widget.hintText,
//           labelText: widget.labelText,
//           labelStyle: TextStyle(
//             fontSize: 18.sp,
//             color: AppColors.black,
//             fontFamily: AppFonts.fontRegular,
//           ),
//           hintStyle: TextStyle(
//             fontSize: widget.hintTextSize ?? 16.sp,
//             color: AppColors.black.withOpacity(.7),
//             fontFamily: AppFonts.fontRegular,
//           ),
//           floatingLabelBehavior: FloatingLabelBehavior.always,
//
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(16.sp),
//             gapPadding: 10,
//           ),
//           focusedBorder: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(16.sp),
//           ),
//         ),
//         style: TextStyle(
//           fontSize: 16.sp,
//           color: AppColors.black,
//           fontFamily:
//               TextFieldValidatorType.Password  == TextFieldValidatorType.Password ||
//                   TextFieldValidatorType.ConfirmPassword  == TextFieldValidatorType.ConfirmPassword
//               ? AppFonts.fontRegular : AppFonts.fontBold,
//         ),
//       ),
//     );
//   }
// }

class CustomTextField extends StatefulWidget {
  final String label;
  final String? hint;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final FocusNode? focusNode;
  final TextInputAction? textInputAction;
  final Widget? suffixIcon;
  final bool alwaysFloatLabel;
  final TextStyle? labelStyle;
  final int maxLines;

  const CustomTextField({
    super.key,
    required this.label,
    this.hint,
    this.isPassword = false,
    this.keyboardType = TextInputType.text,
    this.controller,
    this.validator,
    this.focusNode,
    this.textInputAction,
    this.suffixIcon,
    this.alwaysFloatLabel = false,
    this.labelStyle,
    this.maxLines = 1,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: widget.controller,
        maxLines: widget.isPassword ? 1 : widget.maxLines,
        obscureText: widget.isPassword ? _obscureText : false,
        keyboardType: widget.keyboardType,
        focusNode: widget.focusNode,
        textInputAction: widget.textInputAction,
        validator: widget.validator,
        style:  context.textTheme.labelLarge,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: context.textTheme.labelSmall?.copyWith(
              color: AppColors.black
          ),
          floatingLabelBehavior: widget.alwaysFloatLabel
              ? FloatingLabelBehavior.always
              : FloatingLabelBehavior.auto,
          labelText: widget.label,
          labelStyle: widget.labelStyle ?? context.textTheme.labelMedium?.copyWith(
              color: context.colors.tertiary
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide:  BorderSide(color: context.colors.primary),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide:  BorderSide(color: context.colors.primary),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide:  BorderSide(color: AppColors.red, width: 2.0),
          ),
          focusedErrorBorder:OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.0),
            borderSide:  BorderSide(color: AppColors.red, width: 2.0),
          ) ,
          errorStyle: TextStyle(color: AppColors.red),
          suffixIcon: widget.isPassword
              ? IconButton(
            icon: Icon(
              _obscureText ? Icons.visibility_outlined : Icons.visibility_off_outlined,
            ),
            onPressed: () {
              setState(() {
                _obscureText = !_obscureText;
              });
            },
          )
              : widget.suffixIcon,
        ),
      ),
    );
  }
}