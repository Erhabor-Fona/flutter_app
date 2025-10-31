import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../helper/constant/colors_resource.dart';

class CustomSvgIcon extends StatelessWidget {
  final String icon;
  final Function()? onTap;
  final double? height;
  final double? width;
  final BoxFit fit;
  final Color? color;

  const CustomSvgIcon(
    this.icon, {
    super.key,
    this.onTap,
    this.height,
    this.width,
    this.fit = BoxFit.contain,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SvgPicture.asset(
        icon,
        height: height,
        width: width,
        fit: fit,
        colorFilter: color != null
            ? ColorFilter.mode(
                color ?? ColorsResource.bluePrimaryColor,
                BlendMode.srcIn,
              )
            : null,
      ),
    );
  }
}
