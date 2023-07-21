import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class AddDetailPlaceHolder extends StatelessWidget {
  final double? height;
  final double? width;
  final String? iconPath;
  final String? title;
  final bool? isAddMore;
  final Function()? onPressed;

  const AddDetailPlaceHolder(
      {Key? key,
      this.height,
      this.width,
      this.iconPath,
      this.title,
      this.isAddMore = false,
      this.onPressed})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 160.h,
      width: width ?? 358.w,
      child: InkWell(
        onTap: onPressed,
        child: DottedBorder(
            borderType: BorderType.RRect,
            radius: Radius.circular(kBorderRadius8),
            dashPattern: const [14, 10],
            padding: EdgeInsets.all(16.h),
            color: AppColors.generalTertiary,
            child: Center(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(20.h),
                    decoration: const BoxDecoration(
                        shape: BoxShape.circle, color: AppColors.primary100),
                    child: SvgDisplayComponent(
                      iconPath: iconPath ?? AppAssets.add,
                      height: 24.h,
                      width: 24.h,
                      color: AppColors.generalPrimary,
                    ),
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  if (title != null)
                    Text(
                      isAddMore == true ? AppTexts.upload : title!,
                      style: isAddMore == true
                          ? AppTextStyle.captionBold.copyWith(
                              fontSize: 12.sp,
                              color: AppColors.generalSecondary)
                          : AppTextStyle.captionRegular.copyWith(
                              fontSize: 12.sp,
                              color: AppColors.generalSecondary),
                      textAlign: TextAlign.center,
                    )
                ],
              ),
            )),
      ),
    );
  }
}
