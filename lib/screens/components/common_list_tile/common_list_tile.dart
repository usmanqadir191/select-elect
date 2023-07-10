import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';

class CommonListTile extends StatelessWidget {
  final String icon, title;
  const CommonListTile({super.key, required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {},
      dense: true,
      leading: SvgDisplayComponent(
        iconPath: icon,
        height: 24.h,
        width: 24.w,
        color: AppColors.generalPrimary,
      ),
      title: Text(
        title,
        style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
      ),
    );
  }
}
