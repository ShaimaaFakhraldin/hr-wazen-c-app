import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:hr_wazen/config/config.dart';
import 'package:hr_wazen/core/core.dart';
import 'package:hr_wazen/gen/assets.gen.dart';
import 'package:skeletonizer/skeletonizer.dart';

class CachedImage extends StatelessWidget {
  const CachedImage({
    required this.imageUrl,
    this.placeholder,
    this.radius = 8,
    this.height,
    this.width,
    this.fit = BoxFit.fill,
    super.key,
  });

  final String imageUrl;
  final double radius;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Widget? placeholder;

  @override
  Widget build(BuildContext context) {
    return Skeleton.replace(
      replacement: Container(
        height: height,
        width: width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppDimens.x5s),
          color: context.shimmerColor,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: fit,
          placeholder: (context, url) =>
              placeholder ?? const Center(child: SizedBox()),
          height: height,
          width: width,
          memCacheHeight: height != null ? height?.round() : 600,
          memCacheWidth: width != null ? width?.round() : 600,
          errorWidget: (context, url, error) {
            return placeholder ??
                Assets.svg.icArFlag.svg(fit: fit, height: height, width: width);
          },
        ),
      ),
    );
  }
}
