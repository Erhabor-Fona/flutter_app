import 'package:drivelink/presentation/widgets/text_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';


import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimensions_resource.dart';
import '../../helper/constant/images_resource.dart';

class AppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarWidget({
    Key? key,
    String? title,
    this.onTap,
    this.hideLeading = false,
    List<Widget>? actions,
    this.bgColor,
    this.boxShadow,
    this.imageWidget,
    this.isShowDivider = false,
  })  : _title = title ?? "",
        _actions = actions,
        super(key: key);

  final String _title;
  final List<Widget>? _actions;
  final Widget? imageWidget;
  final Color? bgColor;
  final bool hideLeading;
  final BoxShadow? boxShadow;
  final Function()? onTap;
  final bool isShowDivider;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        boxShadow: boxShadow != null ? [boxShadow!] : null,
        border: isShowDivider
            ? const Border(
                bottom: BorderSide(
                  color: ColorsResource.borderColor,
                ),
              )
            : null,
      ),
      child: AppBar(
        backgroundColor: bgColor ?? ColorsResource.whiteColor,
        elevation: 0,
        title: imageWidget ??
            TextViewWidget(
              text: _title,
              textStyle: Theme.of(context)
                  .textTheme
                  .titleSmall
                  ?.copyWith(fontWeight: FontWeight.w600),
            ),
        centerTitle: true,
        leading: hideLeading
            ? null
            : IconButton(
                icon: SvgPicture.asset(ImagesResource.BACK_ICON),
                onPressed: onTap ??
                    () {
                      FocusManager.instance.primaryFocus?.unfocus();
                      Navigator.of(context).pop();
                    },
              ),
        actions: _actions,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(Dim.D_60);
}
