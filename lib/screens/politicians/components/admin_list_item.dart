import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class AdminListItem extends StatelessWidget {
  final String name, imageUrl;
  final String? secondText;
  final TextStyle? textStyle;
  final Function()? onTap, transferOnTap;
  final bool? selectIndex;
  final bool showIcon, showBorder;
  const AdminListItem({
    super.key,
    required this.name,
    this.secondText,
    required this.imageUrl,
    required this.showIcon,
    this.onTap,
    required this.showBorder,
    this.textStyle,
    this.selectIndex,
    this.transferOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: transferOnTap ?? () {},
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: showBorder
            ? EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h)
            : EdgeInsets.zero,
        decoration: BoxDecoration(
            border: Border.all(
                color: showBorder ? AppColors.generalTertiary : Colors.transparent,
                width: 1),
            borderRadius: BorderRadius.circular(8.r)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                ClipOval(
                  child: CustomCachedNetworkImage(
                    imgUrl: imageUrl,
                    height: 40.h,
                    width: 40.h,
                    boxFit: BoxFit.cover,
                    errorImg: AppAssets.userImage,
                  ),
                ),
                WidgetSpacer(
                  width: 16.w,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: textStyle ?? AppTextStyle.bodyNormalBold,
                    ),
                    if (secondText != null)
                      Text(
                        secondText!,
                        style: AppTextStyle.bodySmallRegular
                            .copyWith(color: AppColors.generalSecondary),
                      ),
                  ],
                ),
              ],
            ),
            if (showIcon)
              AppBarActionButton(onTap: onTap ?? () {}, svg: AppAssets.horizontalDots)
            else if (selectIndex == true)
              SvgPicture.asset(AppAssets.checkRadioFilled),
          ],
        ),
      ),
    );
  }
}
