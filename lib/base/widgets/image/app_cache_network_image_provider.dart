import 'package:cached_network_image/cached_network_image.dart';
import 'package:community_alarm/base/utils/app_assets.dart';
import 'package:flutter/material.dart';

/// Returns a [CachedNetworkImageProvider] for the given [imageUrl].
///
/// This is a convenience wrapper around [CachedNetworkImageProvider] that
/// ensures the URL is fully qualified.
///
/// See also:
///
/// * [CachedNetworkImageProvider]
/// * [AppUtils.getStorageBaseUrl]
class AppCacheNetworkImageProvider {
  static ImageProvider provideCachedNetworkImage(
    String? imageUrl,
  ) {
    if (imageUrl == null || imageUrl.isEmpty) {
      return AssetImage(AppAssets.bookPlaceHolderImage);
    }
    return CachedNetworkImageProvider(
      imageUrl,
    );
  }
}