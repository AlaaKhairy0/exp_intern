import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../generated/assets.dart';
import '../custom_image/custom_image.dart';

class LocalImageWidget extends StatelessWidget {
  final File file;
  final double? width;
  final double? height;

  const LocalImageWidget({
    super.key,
    required this.file,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    if (!file.existsSync()) {
      return CustomImage(
        assetImg: Assets.imgSpinningEnayaLogo,
           height: height ?? 70.h,
          width: width ?? 70.w,
      );
    }

    // التحقق من امتداد الملف
    String extension = file.path.split('.').last.toLowerCase();

    if (extension == 'svg') {
      return SvgPicture.file(file,
          height: height ?? 70.h,
          width: width ?? 70.w,
          placeholderBuilder: (context) => CustomImage(
                assetImg: Assets.imgSpinningEnayaLogo,
                height: height ?? 70.h,
                width: width ?? 70.w,
              ));
    } else {
      return Image.file(
        file,
        height: height ?? 70.h,
        width: width ?? 70.w,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          return CustomImage(
            assetImg: Assets.imgSpinningEnayaLogo,
            height: height ?? 70.h,
            width: width ?? 70.w,
          );
        },
      );
    }
  }
}
