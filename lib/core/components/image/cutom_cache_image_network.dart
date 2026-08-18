import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../generated/assets.dart';
import '../../utility/all_app_words.dart';
import '../custom_image/custom_image.dart';

class CustomCacheImageNetwork extends StatelessWidget {
  final String imageUrl;
  final BoxShape? boxShape;
  final Widget? defaultImage;
  final double? height;
  final double? width;
  final double? placeholderWidth;
  final double? placeholderHeight;

  const CustomCacheImageNetwork(
      {super.key,
      required this.imageUrl,
      this.boxShape,
      this.height,
      this.width,
      this.placeholderWidth,
      this.placeholderHeight,
      this.defaultImage});

  @override
  Widget build(BuildContext context) {
    return Container(
        height: height ?? 50.h,
        width: width ?? 50.w,
        decoration: BoxDecoration(
          shape: boxShape ?? BoxShape.rectangle,
        ),
        child: imageUrl.toLowerCase().contains('.svg')
            ? SvgPicture.network(
                height: height ?? 50.h,
                width: width ?? 50.w,
                imageUrl,
                fit: BoxFit.contain,
                placeholderBuilder: (BuildContext context) => Center(
                  child: defaultImage ??
                      CustomImage(
                        assetImg: Assets.imgSpinningEnayaLogo,
                        height: 40.h,
                        width: 40.w,
                      ),
                ),
              )
            : CachedNetworkImage(
                height: height ?? 50.w,
                width: width ?? 50.w,
                imageUrl: imageUrl,
                imageBuilder: (context, imageProvider) => Container(
                  decoration: BoxDecoration(
                    shape: boxShape ?? BoxShape.rectangle,
                    image: DecorationImage(
                      image: imageProvider,
                      fit: BoxFit.fill,
                    ),
                  ),
                ),
                placeholder: (context, url) => Center(
                    child: defaultImage != null
                        ? defaultImage!
                        : CustomImage(
                            assetImg: Assets.imgSpinningEnayaLogo,
                            height:40.h,
                            width:40.w,
                          )),
                errorWidget: (context, url, error) => defaultImage != null
                    ? defaultImage!
                    : Container(
                        padding: EdgeInsets.all(10.h),
                        child: const CustomImage(
                          assetImg: AppImage.homeLabor,
                        ),
                      ),
              ));
  }
}
