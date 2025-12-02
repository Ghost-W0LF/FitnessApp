import 'package:cached_network_image/cached_network_image.dart';
import 'package:community_alarm/base/utils/app_assets.dart';
import 'package:flutter/material.dart';

class AppImageWidget extends StatelessWidget {
  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit? fit;
  final bool shouldHideShimmer;
  final BlendMode? colorBlendMode;
  final Color? color;
  const AppImageWidget(
      {super.key,
      this.shouldHideShimmer = false,
      required this.imageUrl,
      this.width,
      this.height,
      this.color,
      this.colorBlendMode,
      this.fit = BoxFit.contain});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      errorWidget: (context, url, error) => Image.asset(AppAssets.bookPlaceHolderImage),
      colorBlendMode: colorBlendMode,
      color: color, 
      imageUrl: imageUrl,
      width: width,
      height: height,
      fit: fit,
    );
  }
}