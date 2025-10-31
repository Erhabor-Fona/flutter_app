import 'package:flutter/material.dart';

import '../../helper/constant/dimensions_resource.dart';

class CustomProgressIndicatorWidget extends StatelessWidget {
  final Color? color;
  final EdgeInsets margin;
  final double radius;
  const CustomProgressIndicatorWidget({
    Key? key,
    this.color,
    this.margin = const EdgeInsets.only(top: Dim.D_20),
    this.radius = Dim.D_50,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: radius,
      width: radius,
      alignment: Alignment.center,
      margin: margin,
      child: CircularProgressIndicator(
        color: color ?? Theme.of(context).primaryColor,
      ),
    );
  }
}
