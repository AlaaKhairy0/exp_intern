import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomImage extends StatelessWidget {
  final String assetImg;
  final double? height;
  final double? width;
  final Color? color;

  const CustomImage(
      {Key? key, required this.assetImg, this.height, this.width, this.color})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return assetImg.contains('.svg')
        ? SvgPicture.asset(
            assetImg,
            height: height,
            width: width,
            fit: BoxFit.contain,
            color: color,
          )
        : Image.asset(
            assetImg,
            height: height,
            fit: BoxFit.contain,
            color: color,
          );
  }
}
