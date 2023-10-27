import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/common_info/common_info_tile.dart';
import 'package:select_elect/screens/components/divider/common_divider_light_color.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/social_media_accordion.dart';

class VendorViewDetailTab extends StatelessWidget {
  const VendorViewDetailTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WidgetSpacer(
              height: 16.h,
            ),
            if (vendorController.vendorOrBusinessDetail?.page?.about == null &&
                vendorController.contactInfoHeadingVisibility(
                        vendorController.vendorOrBusinessDetail!) ==
                    false)
              Expanded(
                child: Center(
                  child: Text(
                    "There's nothing here",
                    style: AppTextStyle.headingH6,
                  ),
                ),
              ),
            if (vendorController.vendorOrBusinessDetail?.page?.about != null)
              Container(
                margin: EdgeInsets.only(bottom: 8.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppTexts.about,
                      style: AppTextStyle.headingH6
                          .copyWith(fontSize: 20.w, height: 1.6),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: 12.h),
                      child: GeneralExpandableText(
                          max: vendorController
                                      .vendorOrBusinessDetail!.page!.about
                                      .toString()
                                      .length >
                                  250
                              ? 0.24
                              : 1,
                          mainTextStyle: AppTextStyle.bodyNormalRegular,
                          seeTextStyle: AppTextStyle.bodyNormalBold
                              .copyWith(color: AppColors.statesError500),
                          isExpanded: vendorController.isAboutShowMore.value,
                          onTap: () {
                            vendorController.updateIsAboutShowMore(true);
                          },
                          lessOnTap: () {
                            vendorController.updateIsAboutShowMore(false);
                          },
                          text: vendorController
                                  .vendorOrBusinessDetail?.page?.about ??
                              ""),
                    ),
                  ],
                ),
              ),
            if (vendorController.contactInfoHeadingVisibility(
                vendorController.vendorOrBusinessDetail!))
              const CommonDividerLightColor(),
            if (vendorController.contactInfoHeadingVisibility(
                vendorController.vendorOrBusinessDetail!))
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.contactInfo,
                    style: AppTextStyle.headingH6
                        .copyWith(fontSize: 20.sp, height: 1.6),
                  ),
                  if (vendorController
                          .vendorOrBusinessDetail?.page?.email?.isNotEmpty ??
                      false)
                    if (vendorController.vendorOrBusinessDetail?.page?.email?[0]
                            .isNotEmpty ??
                        false)
                      CommonInfoTile(
                        svg: AppAssets.envelope,
                        data: vendorController
                            .vendorOrBusinessDetail!.page!.email![0],
                        showAngleRight: false,
                      ),
                  if (vendorController.vendorOrBusinessDetail?.page?.phoneNumber
                          ?.isNotEmpty ??
                      false)
                    if (vendorController.vendorOrBusinessDetail?.page
                            ?.phoneNumber?[0].isNotEmpty ??
                        false)
                      CommonInfoTile(
                        svg: AppAssets.phoneSvg,
                        data: vendorController
                            .vendorOrBusinessDetail!.page!.phoneNumber![0],
                        showAngleRight: false,
                      ),
                  if (vendorController
                          .vendorOrBusinessDetail?.page?.websiteLink !=
                      null)
                    CommonInfoTile(
                      svg: AppAssets.globe,
                      data: vendorController
                          .vendorOrBusinessDetail!.page!.websiteLink!,
                      showAngleRight: false,
                    ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                    child: SocialMediaAccordion(
                      facebookLink: vendorController
                          .vendorOrBusinessDetail?.page?.facebookLink,
                      twitterLink: vendorController
                          .vendorOrBusinessDetail?.page?.twitterLink,
                      linkedInLink: vendorController
                          .vendorOrBusinessDetail?.page?.linkedInLink,
                      youtubeLink: vendorController
                          .vendorOrBusinessDetail?.page?.youtubeLink,
                    ),
                  )
                ],
              ),
            WidgetSpacer(
              height: 16.h,
            ),
            WidgetSpacer(
              height: 16.h,
            ),
          ],
        ),
      );
    });
  }
}
