import 'package:community_alarm/base/utils/app_assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppSvgImage extends StatelessWidget {
  final String? imageUrl;
  final double? width;
  final double? height;
  final Color? color;
  final BoxFit? fit;
  const AppSvgImage({
    super.key,
    this.imageUrl,
    this.width,
    this.height,
    this.color,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      colorFilter:
          color != null ? ColorFilter.mode(color!, BlendMode.srcIn) : null,
      imageUrl ?? AppAssets.thupraiLogo,
      width: width,
      height: height,
      fit: fit ?? BoxFit.fill,
    );
  }
}