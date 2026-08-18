import 'package:exp_intern_app/core/constants/app_assets.dart';
import 'package:exp_intern_app/core/theme/app_colors.dart';
import 'package:exp_intern_app/core/utils/build_context_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SocialMediaRow extends StatelessWidget {
  const SocialMediaRow({super.key});

  @override
  Widget build(BuildContext context) {
    final List socialIcons = [
      Icons.tiktok,
      Icons.facebook_outlined,
      AppAssets.instagramLogo,
      AppAssets.linkedInLogo,
      AppAssets.xLogo,
      AppAssets.whatsAppLogo,
    ];

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: socialIcons.map((icon) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 6),
          width: context.widthPct(.1),
          height: context.widthPct(.1),
          decoration: BoxDecoration(
            color: context.colors.tertiary.withOpacity(.3),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: icon is IconData
                ? Icon(
                    icon,
                    size: context.widthPct(.066),
                    color: context.colors.onSurface.withOpacity(.4),
                  )
                : SvgPicture.asset(
                    icon,
                    width: context.widthPct(.05),
                    height: context.widthPct(.05),
                    fit: BoxFit.scaleDown,
                    color: context.colors.onSurface.withOpacity(.4),
                  ),
          ),
        );
      }).toList(),
    );
  }
}
