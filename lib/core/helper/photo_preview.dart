import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../components/custom_image/custom_image.dart';
import '../components/image/cutom_cache_image_network.dart';
import '../routes/routes.dart';
import '../utility/all_app_words.dart';
import '../utility/app_theme.dart';

class PhotoPreview extends StatelessWidget {
  final String imgUrl;

  const PhotoPreview({
    super.key,
    required this.imgUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(15.sp),
          child: SizedBox(
            width: 1.sw,
            height: .4.sh,
            child: CustomCacheImageNetwork(
              imageUrl: imgUrl,
              boxShape: BoxShape.rectangle,
              defaultImage:  const CustomImage(
                assetImg: AppImage.housekeeping,
              ),
            ),
          ),
        ),
        IconButton(
            onPressed: () {
              goBack();
            },
            icon: Icon(
              Icons.close,
              color: AppColors.secondaryColor,size: 24.sp,
            ))
      ],
    );
  }
}
