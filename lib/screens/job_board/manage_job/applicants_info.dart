import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/job_components/applicant_data.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/common_volunteer_info.dart';
import 'package:select_elect/utils/extra_function.dart';

class ApplicantInfo extends StatelessWidget {
  const ApplicantInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(title: AppTexts.applicantInfo),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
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
                      imgUrl: "",
                      width: 100.h,
                      height: 100.h,
                      errorImg: splitFullNameToFirstAndLastName("Cory Skinner"),
                      errorImageSize: 25.sp,
                      isPending: false,
                    ),
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  Text(
                    "Cory Skinner",
                    style: AppTextStyle.headingsH5,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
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
                      Expanded(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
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
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            const CommonVolunteerInfo(
                heading: AppTexts.email,
                value: "coryskinner@gmail.com",
                isShowArrow: true),
            const CommonVolunteerInfo(
                heading: AppTexts.phoneNumber, value: "+123456789", isShowArrow: true),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppTexts.state,
                        style: AppTextStyle.bodySmallRegular
                            .copyWith(color: AppColors.generalSecondary),
                      ),
                      Text(
                        "Lawrence",
                        style: AppTextStyle.bodySmallRegular
                            .copyWith(color: AppColors.generalPrimary, fontSize: 16.sp),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppTexts.city,
                        style: AppTextStyle.bodySmallRegular
                            .copyWith(color: AppColors.generalSecondary),
                      ),
                      Text(
                        "Kansas",
                        style: AppTextStyle.bodySmallRegular
                            .copyWith(color: AppColors.generalPrimary, fontSize: 16.sp),
                      ),
                    ],
                  ),
                )
              ],
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            const CommonVolunteerInfo(
                heading: AppTexts.dateApplied,
                value: "23 Aug, 2023 · 11:08 PM",
                isShowArrow: false),
            WidgetSpacer(
              height: 24.h,
            ),
            Text(
              AppTexts.education,
              style: AppTextStyle.bodySmallRegular
                  .copyWith(color: AppColors.generalSecondary),
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            const ApplicantsData(
                heading: "Lawyer – New York University", value: "2.4 GPA · 2018 – 2020"),
            WidgetSpacer(
              height: 24.h,
            ),
            Text(
              AppTexts.experience,
              style: AppTextStyle.bodySmallRegular
                  .copyWith(color: AppColors.generalSecondary),
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            const ApplicantsData(
                heading: "Lawyer – New York University", value: "2.4 GPA · 2018 – 2020"),
            WidgetSpacer(
              height: 8.h,
            ),
            const ApplicantsData(
                heading: "Lawyer – New York University", value: "2.4 GPA · 2018 – 2020"),
            WidgetSpacer(
              height: 24.h,
            ),
            Text(
              AppTexts.cvResume,
              style: AppTextStyle.bodySmallRegular
                  .copyWith(color: AppColors.generalSecondary),
            ),
            WidgetSpacer(
              height: 48.h,
            ),
          ],
        ),
      ),
    );
  }
}
