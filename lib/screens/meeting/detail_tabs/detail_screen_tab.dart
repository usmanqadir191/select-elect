import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class DetailScreenTab extends StatelessWidget {
  const DetailScreenTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      children: [
        WidgetSpacer(
          height: 16.h,
        ),
        Text(
          "Meeting Title",
          style: AppTextStyle.headingsH5,
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SvgPicture.asset(
                    AppAssets.urlLinkSvg,
                    width: 16.h,
                    height: 16.h,
                  ),
                  WidgetSpacer(
                    width: 16.h,
                  ),
                  Text(
                    "zoom.us",
                    style: AppTextStyle.bodyNormalRegular,
                  ),
                ],
              ),
              SvgPicture.asset(
                AppAssets.arrowForward,
                width: 16.h,
                height: 16.h,
                fit: BoxFit.scaleDown,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            children: [
              SvgPicture.asset(
                AppAssets.clockSvg,
                width: 16.h,
                height: 16.h,
              ),
              WidgetSpacer(
                width: 16.h,
              ),
              Text(
                "23 Oct at 12:00 PM – 1:00 AM",
                style: AppTextStyle.bodyNormalRegular,
              ),
            ],
          ),
        ),
        WidgetSpacer(
          height: 16.h,
        ),
        MainButton(
          title: AppTexts.sendMeetingMinut,
          isActive: true,
          onTap: () {},
        ),
        Container(
          margin: EdgeInsets.symmetric(vertical: 8.h),
          child: MainButtonWithIcon(
            onTap: () {},
            title: AppTexts.editMeeting,
            iconPath: AppAssets.editSvg,
            isOutlined: true,
            isActive: true,
            isBefore: true,
            iconHeight: 15.94.h,
            iconWidth: 15.94.w,
            mainAxisAlignment: MainAxisAlignment.center,
          ),
        ),
        WidgetSpacer(
          height: 12.h,
        ),
        Text(
          AppTexts.hostedBy,
          style: AppTextStyle.bodySmallBold.copyWith(color: AppColors.generalSecondary),
        ),
        Container(
          margin: EdgeInsets.symmetric(vertical: 8.h),
          child: Row(
            children: [
              ClipOval(
                child: CommonCacheNetworkLetter(
                  imgUrl: addBaseUrlToImagePath(""),
                  width: 48.h,
                  height: 48.h,
                  errorImg: splitFullNameToFirstAndLastName("Samra Shafie" ?? ""),
                  isPending: false,
                ),
              ),
              WidgetSpacer(
                width: 16.w,
              ),
              Text(
                "Cory Skinner (you)",
                style: AppTextStyle.bodySmallMedium,
              )
            ],
          ),
        ),
        WidgetSpacer(
          height: 12.h,
        ),
        Text(AppTexts.aboutTheMeeting, style: AppTextStyle.headingsH5),
        WidgetSpacer(
          height: 8.h,
        ),
        GeneralExpandableText(
          max:
              "is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously"
                          .length <
                      150
                  ? 1
                  : 0.260,
          text:
              "is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously " ??
                  "No data found",
          isExpanded: false,
          mainTextStyle: AppTextStyle.bodyNormalRegular,
          onTap: () {
            //homeController.updatePoliticianAboutSeeMore(true);
          },
          lessOnTap: () {
            //homeController.updatePoliticianAboutSeeMore(false);
          },
        ),
        WidgetSpacer(
          height: 12.h,
        ),
        Text(AppTexts.attachments, style: AppTextStyle.headingsH5),
      ],
    );
  }
}
