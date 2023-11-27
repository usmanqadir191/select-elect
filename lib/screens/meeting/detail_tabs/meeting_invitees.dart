import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/common_radio_buttonn.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class MeetingDetailInvitees extends StatelessWidget {
  const MeetingDetailInvitees({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      shrinkWrap: true,
      children: [
        WidgetSpacer(
          height: 16.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppTexts.members,
                style: AppTextStyle.headingH6,
              ),
              ListView.builder(
                itemCount: 3,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: Row(
                      children: [
                        ClipOval(
                          child: CommonCacheNetworkLetter(
                            imgUrl: addBaseUrlToImagePath(""),
                            width: 40.h,
                            height: 40.h,
                            errorImg:
                                splitFullNameToFirstAndLastName("Samra Shafie" ?? ""),
                            isPending: false,
                          ),
                        ),
                        WidgetSpacer(
                          width: 16.w,
                        ),
                        Column(
                          children: [
                            Text(
                              "Cory Skinner",
                              style: AppTextStyle.bodySmallRegular,
                            ),
                            Text(
                              "Designation",
                              style: AppTextStyle.bodySmallRegular
                                  .copyWith(color: AppColors.generalSecondary),
                            ),
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Text(
                AppTexts.volunteers,
                style: AppTextStyle.headingH6,
              ),
              ListView.builder(
                itemCount: 2,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) {
                  return Container(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: Row(
                      children: [
                        ClipOval(
                          child: CommonCacheNetworkLetter(
                            imgUrl: addBaseUrlToImagePath(""),
                            width: 40.h,
                            height: 40.h,
                            errorImg:
                                splitFullNameToFirstAndLastName("Samra Shafie" ?? ""),
                            isPending: false,
                          ),
                        ),
                        WidgetSpacer(
                          width: 16.w,
                        ),
                        Column(
                          children: [
                            Text(
                              "Cory Skinner",
                              style: AppTextStyle.bodySmallRegular,
                            ),
                            Text(
                              "Designation",
                              style: AppTextStyle.bodySmallRegular
                                  .copyWith(color: AppColors.generalSecondary),
                            ),
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
