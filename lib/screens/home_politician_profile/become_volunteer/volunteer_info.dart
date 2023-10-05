import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/common_volunteer_info.dart';

class VolunteerInfo extends StatelessWidget {
  const VolunteerInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(title: AppTexts.volunteerInfo, centerTitle: false),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
              width: double.infinity,
              decoration: BoxDecoration(
                  color: AppColors.primary100, borderRadius: BorderRadius.circular(8.r)),
              child: Column(
                children: [
                  ClipOval(
                    child: CommonCacheNetworkLetter(
                      imgUrl:
                          "https://images.unsplash.com/photo-1546069901-ba9599a7e63c?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2960&q=80",
                      width: 100.h,
                      height: 100.h,
                      errorImg: "",
                      isPending: false,
                    ),
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  Text(
                    "Corry SKinner ",
                    style: AppTextStyle.headingsH5,
                    textAlign: TextAlign.center,
                    maxLines: 1,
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
                            titleStyle: AppTextStyle.bodySmallBold
                                .copyWith(color: AppColors.generalPrimary),
                            onTap: () {}),
                      ),
                      WidgetSpacer(
                        width: 8.w,
                      ),
                      Expanded(
                        child: MainButton(
                            title: AppTexts.approve,
                            isActive: true,
                            titleStyle: AppTextStyle.bodySmallBold
                                .copyWith(color: AppColors.background),
                            onTap: () {}),
                      ),
                    ],
                  )
                ],
              ),
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            const CommonVolunteerInfo(
                heading: AppTexts.email,
                value: "coryskinner@gmail.com",
                isShowArrow: true),
            const CommonVolunteerInfo(
                heading: AppTexts.phoneNumber, value: "+123456789", isShowArrow: true),
            const CommonVolunteerInfo(
                heading: AppTexts.volunteerType,
                value: "Governance, Formal & Social Action",
                isShowArrow: false),
            const CommonVolunteerInfo(
                heading: AppTexts.message,
                value:
                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Phasellus rhoncus fringilla elit, ut lobortis mauris luctus eget. Fusce id scelerisque orci, eget fermentum felis.",
                isShowArrow: false),
          ],
        ),
      ),
    );
  }
}
