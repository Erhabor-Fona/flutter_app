import 'package:flutter/material.dart';


import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimensions_resource.dart';

class CustomDivider extends StatelessWidget {
  final double thikness;
  final Color color;

  const CustomDivider({
    super.key,
    this.thikness = Dim.D_1,
    this.color = ColorsResource.dividerColor,
  });

  @override
  Widget build(BuildContext context) {
    return Divider(
      thickness: thikness,
      color: color,
      height: Dim.D_0,
    );
  }
}
