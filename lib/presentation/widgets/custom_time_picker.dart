import 'package:drivelink/presentation/widgets/text_view_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../helper/constant/colors_resource.dart';
import '../../helper/constant/dimensions_resource.dart';
import '../../helper/constant/images_resource.dart';
import '../../helper/constant/strings_resource.dart';
import '../../helper/theme/theme/text_styles.dart';
import 'custom_button.dart';

class CustomTimePicker extends StatefulWidget {
  final Function(int days, int hours, int minutes) onTimeSelected;
  final Function()? onPress;
  final Function()? onPressBack;

  const CustomTimePicker({
    super.key,
    required this.onTimeSelected,
    required this.onPress,
    required this.onPressBack,
  });

  @override
  _CustomTimePickerState createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  int _selectedDays = 0;
  int _selectedHours = 0;
  int _selectedMinutes = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.only(
            left: Dim.D_60,
            right: Dim.D_60,
            top: Dim.D_20,
          ),
          child: TextViewWidget(
            align: TextAlign.center,
            maxLines: 2,
            text: StringsResource.HOW_EARLY,
            textStyle: textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w700,
              fontSize: Dim.D_18,
              color: ColorsResource.bluePrimaryColor,
            ),
          ),
        ),
        const SizedBox(height: Dim.D_20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextViewWidget(
              text: StringsResource.DAY,
              textStyle: textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: Dim.D_16,
                color: ColorsResource.lighterTextColor,
              ),
            ),
            TextViewWidget(
              text: StringsResource.HOUR,
              textStyle: textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: Dim.D_16,
                color: ColorsResource.lighterTextColor,
              ),
            ),
            TextViewWidget(
              text: StringsResource.MINUTE,
              textStyle: textTheme.labelSmall?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: Dim.D_16,
                color: ColorsResource.lighterTextColor,
              ),
            ),
          ],
        ),
        const Padding(
          padding: EdgeInsets.all(Dim.D_10),
          child: Divider(
            thickness: Dim.D_1,
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildPickerColumn(_selectedDays, 0, 31, (value) {
              setState(() {
                _selectedDays = value;
              });
              widget.onTimeSelected(_selectedDays, _selectedHours, _selectedMinutes);
            }),
            _buildPickerColumn(_selectedHours, 0, 24, (value) {
              setState(() {
                _selectedHours = value;
              });
              widget.onTimeSelected(
                  _selectedDays, _selectedHours, _selectedMinutes);
            }),
            _buildPickerColumn(_selectedMinutes, 0, 60, (value) {
              setState(() {
                _selectedMinutes = value;
              });
              widget.onTimeSelected(
                  _selectedDays, _selectedHours, _selectedMinutes);
            }),
          ],
        ),
        const SizedBox(height: Dim.D_40),
        Padding(
          padding: const EdgeInsets.only(left: Dim.D_20, right: Dim.D_20),
          child: CustomButton(
            loadingColor: ColorsResource.whiteColor,
            title: StringsResource.CONTINUE,
            onTap: widget.onPress!,
          ),
        ),
        const SizedBox(height: Dim.D_10),
        Padding(
          padding: const EdgeInsets.only(left: Dim.D_20, right: Dim.D_20),
          child: CustomButton(
            loadingColor: ColorsResource.whiteColor,
            title: StringsResource.CANCEL,
            onTap: widget.onPressBack!,
            bgColor: ColorsResource.strokeGreyColor,
            borderColor: ColorsResource.transparentColor,
          ),
        ),
      ],
    );
  }

  Widget _buildPickerColumn(int currentValue, int minValue, int maxValue, ValueChanged<int> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: Dim.D_14,
          width: Dim.D_18,
          child: SvgPicture.asset(ImagesResource.ARROW_FORWARDED_ICON),
        ),
        SizedBox(
          width: 20,
          height: 200,
          child: _buildNumberPicker(currentValue, minValue, maxValue, onChanged),
        ),
        SizedBox(
          height: Dim.D_14,
          width: Dim.D_18,
          child: SvgPicture.asset(ImagesResource.DOWN_FORWARDED_ICON),
        ),
      ],
    );
  }

  Widget _buildNumberPicker(int currentValue, int minValue, int maxValue, ValueChanged<int> onChanged) {
    return SizedBox(
      height: 100,
      child: ListWheelScrollView.useDelegate(
        itemExtent: 30,
        diameterRatio: 1.0,
        physics: const FixedExtentScrollPhysics(),
        onSelectedItemChanged: onChanged,
        childDelegate: ListWheelChildBuilderDelegate(
          builder: (context, index) {
            final int value = minValue + index;
            final bool isSelected = value == currentValue;
            return Center(
              child: Text(
                value.toString().padLeft(2, '0'), // Add leading zero
                style: textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w400,
                  fontSize: Dim.D_16,
                  color: isSelected ? Colors.green : ColorsResource.blackColor,
                ),
              ),
            );
          },
          childCount: maxValue - minValue + 1,
        ),
      ),
    );
  }
}
