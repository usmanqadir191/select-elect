import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';

class CustomAppBar extends StatelessWidget {
  final String? leadingIconPath;
  final bool? showLeading;
  final String? title;
  final Widget? trailing;
  final Function()? leadingOnTap;
  final Function()? trailingOnTap;
  final double? height;

  const CustomAppBar(
      {Key? key,
      this.leadingIconPath,
      this.showLeading,
      this.title,
      this.trailing,
      this.leadingOnTap,
      this.trailingOnTap,
      this.height})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 3.sp, vertical: 8.sp),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (showLeading == true)
                IconButton(
                  icon: SvgDisplayComponent(
                    iconPath: leadingIconPath ?? AssetNames.backArrow,
                    height: 16.sp,
                    width: 22.sp,
                    color: AppColors.generalPrimary,
                  ),
                  onPressed: leadingOnTap ??
                      () {
                        Get.offNamed(Get.previousRoute);
                      },
                ),
              if (title != null)
                Text(
                  title!,
                  style: AppTextStyle.headingsH6.copyWith(fontSize: 17.sp),
                )
            ],
          ),
          if (trailing != null)
            InkWell(
              onTap: trailingOnTap,
              child: trailing,
            )
          else
            const SizedBox(),
        ],
      ),
    );
  }
}
