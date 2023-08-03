import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CustomSwitch extends StatelessWidget {
  final bool value;
  final Function(bool value)? onChanged;

  const CustomSwitch({Key? key, required this.value, required this.onChanged})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CupertinoSwitch(
        // overrides the default green color of the track
        activeColor: AppColors.primary,
        // color of the round icon, which moves from right to left
        thumbColor: value == true ? Colors.white : AppColors.generalTertiary,
        // when the switch is off
        trackColor: AppColors.background,

        // boolean variable value
        value: value,
        // changes the state of the switch
        onChanged: onChanged);
  }
}
