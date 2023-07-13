import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';

class UsersListItemWidget extends StatelessWidget {
  final String? imagePath;
  final String? title;
  final String? subTitle;
  final bool? isFollowed;
  final Function()? onPressed;
  final Function()? onFollowTap;

  const UsersListItemWidget(
      {Key? key,
      this.imagePath,
      this.title,
      this.subTitle,
      this.isFollowed,
      this.onPressed,
      this.onFollowTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            UserAvatar(
              radius: 25.r,
            ),
            WidgetSpacer(
              width: 16.w,
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Cory Skinner",
                  style: AppTextStyle.bodySmallRegular.copyWith(fontSize: 14.sp),
                ),
                if (subTitle != null)
                  Padding(
                    padding: EdgeInsets.only(top: 5.h),
                    child: Text(
                      "Speaker",
                      style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 12.sp),
                    ),
                  ),
              ],
            )
          ],
        ),
        if (isFollowed != true)
          MainButton(
            onTap: onFollowTap,
            title: AppTexts.follow,
            padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
            textColor: AppColors.white,
            titleStyle: AppTextStyle.bodySmallBold
                .copyWith(color: AppColors.white, fontSize: 14.sp),
            isActive: true,
          )
      ],
    );
  }
}
