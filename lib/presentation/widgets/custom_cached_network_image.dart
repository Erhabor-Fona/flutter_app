import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimensions_resource.dart';

class CustomCachedNetworkImage extends StatelessWidget {
  final String url;
  final double? height;
  final double? width;
  final double? radius;
  final BoxFit? fit;

  const CustomCachedNetworkImage({
    super.key,
    required this.url,
    this.height,
    this.width,
    this.radius,
    this.fit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius ?? Dim.D_100),
      ),
      child: CachedNetworkImage(
        width: width ?? Dim.D_80.h,
        height: height ?? Dim.D_80.h,
        imageUrl: url,
        fit: fit ?? BoxFit.cover,
        placeholder: (context, url) => Shimmer.fromColors(
          baseColor: ColorsResource.shimmerBaseColor,
          highlightColor: ColorsResource.shimmerHighlightColor,
          child: Container(
            color: ColorsResource.greyColor,
          ),
        ),
        errorWidget: (context, url, error) => Container(
          color: ColorsResource.shimmerHighlightColor,
          child: const Icon(
            Icons.error,
            color: ColorsResource.errorColor,
          ),
        ),
      ),
    );
  }
}
