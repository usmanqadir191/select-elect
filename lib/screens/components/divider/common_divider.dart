import 'package:flutter/material.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CommonDivider extends StatelessWidget {
  const CommonDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return const Divider(
      color: AppColors.generalTertiary,
      height: 0,
      thickness: 1,
    );
  }
}
