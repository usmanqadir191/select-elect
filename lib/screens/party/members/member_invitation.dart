import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class MemberInvitationFromNotification extends StatelessWidget {
  const MemberInvitationFromNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            WidgetSpacer(
              height: 16.h,
            ),
            Text(
              AppTexts.youAreInvitedToBecomeAMember,
              style: AppTextStyle.headingH6,
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
              decoration: BoxDecoration(
                  color: AppColors.primary100,
                  borderRadius: BorderRadius.circular(8.r)),
              child: Column(
                children: [
                  ClipOval(
                    child: CommonCacheNetworkLetter(
                      imgUrl: addBaseUrlToImagePath(""),
                      width: 100.h,
                      height: 100.h,
                      errorImg: splitFullNameToFirstAndLastName("New Party"),
                      isPending: false,
                      errorImageSize: 32.sp,
                    ),
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Text(
                    "DEMOCRATS",
                    style: AppTextStyle.captionBold
                        .copyWith(color: AppColors.primary),
                  ),
                  Text(
                    "New Party",
                    style: AppTextStyle.headingsH5,
                  ),
                  Text(
                    "National Level Party",
                    style: AppTextStyle.bodyNormalMedium,
                  ),
                  Text(
                    "Idaho · Ada County",
                    style: AppTextStyle.captionRegular
                        .copyWith(color: AppColors.generalSecondary),
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: MainButton(
                          title: AppTexts.decline,
                          isActive: true,
                          isOutlined: true,
                          textColor: AppColors.generalPrimary,
                          onTap: () {},
                        ),
                      ),
                      WidgetSpacer(
                        width: 8.w,
                      ),
                      Expanded(
                        child: MainButton(
                          title: AppTexts.accept,
                          isActive: true,
                          onTap: () {},
                        ),
                      ),
                    ],
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  MainButton(
                    title: AppTexts.viewParty,
                    isActive: true,
                    color: AppColors.secondary500,
                    onTap: () {},
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
