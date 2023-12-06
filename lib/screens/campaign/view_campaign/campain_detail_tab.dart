import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/campaign_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/common_info/common_info_tile.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../components/buttons/icon_button.dart';

class CampaignDetailTab extends StatelessWidget {
  const CampaignDetailTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CampaignController>(builder: (campaignController) {
      return ListView(
        shrinkWrap: true,
        addSemanticIndexes: false,
        clipBehavior: Clip.none,
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        children: [
          Text(
            AppTexts.about,
            style: AppTextStyle.headingH6.copyWith(fontSize: 20.w, height: 1.6),
          ),
          GeneralExpandableText(
            max:
                "We are looking for a creative and enthusiastic marketing specialist to join our team. You will be responsible for planning, executing, and evaluating marketing campaigns across various channels, such as social media, email, web, and print. You will also collaborate with other departments and external partners to ensure brand consistency and customer satisfaction."
                            .length <
                        190
                    ? 1
                    : 0.260,
            text:
                "We are looking for a creative and enthusiastic marketing specialist to join our team. You will be responsible for planning, executing, and evaluating marketing campaigns across various channels, such as social media, email, web, and print. You will also collaborate with other departments and external partners to ensure brand consistency and customer satisfaction.",
            isExpanded: campaignController.isSeeMore.value,
            onTap: () {
              campaignController.updateCampaignAboutSeeMore(true);
            },
            lessOnTap: () {
              campaignController.updateCampaignAboutSeeMore(false);
            },
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppTexts.contactInfo,
                style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp, height: 1.6),
              ),
              // if ((politicianController.politicianDetail?.page?.email?.isNotEmpty ??
              //         false) &&
              //     politicianController.politicianDetail!.page!.email![0].isNotEmpty)
              CommonInfoTile(
                svg: AppAssets.envelope,
                data: "kevincampaign@gmail.com",
                showAngleRight: false,
              ),
              // if (politicianController.politicianDetail?.page?.phoneNumber?.isNotEmpty ==
              //         true &&
              //     (politicianController
              //             .politicianDetail?.page?.phoneNumber?[0].isNotEmpty ??
              //         false))
              CommonInfoTile(
                svg: AppAssets.phoneSvg,
                data: "+123456789",
                showAngleRight: false,
              ),
              // if (politicianController.politicianDetail?.page?.address != null)

              // if (politicianController.politicianDetail?.page?.websiteLink != null)
              CommonInfoTile(
                svg: AppAssets.globe,
                data: "www.kevincampaign.com",
                showAngleRight: false,
              ),
              CommonInfoTile(
                svg: AppAssets.bankSvg,
                data: "021021021021021021021",
                showAngleRight: false,
              ),
              CommonInfoTile(
                svg: AppAssets.marker,
                data: "1600 Pennsylvania Avenue, Northwest, Washington, 20500",
                showAngleRight: false,
              ),
            ],
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Text(
            AppTexts.runBY,
            style: AppTextStyle.headingH6,
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
            decoration: BoxDecoration(
                color: AppColors.primary100, borderRadius: BorderRadius.circular(8.r)),
            child: Column(
              children: [
                ClipOval(
                    child: CommonCacheNetworkLetter(
                  imgUrl: addBaseUrlToImagePath(""),
                  height: 100.h,
                  width: 100.h,
                  errorImg: "AB",
                  errorImageSize: 30.sp,
                  showPadding: false,
                )),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  "DEMOCRATS",
                  style: AppTextStyle.captionBold.copyWith(color: AppColors.primary700),
                ),
                Text(
                  "Name",
                  style: AppTextStyle.headingsH5,
                ),
                Text(
                  "President of the United States",
                  style: AppTextStyle.bodyNormalMedium
                      .copyWith(color: AppColors.generalSecondary),
                ),
                Text(
                  "Alabama · General Elections 2024",
                  style: AppTextStyle.captionRegular.copyWith(
                    color: AppColors.generalSecondary,
                  ),
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: MainButton(
                        title: AppTexts.follow,
                        isActive: true,
                        textColor: AppColors.white,
                        onTap: () async {},
                      ),
                    ),
                    WidgetSpacer(
                      width: 8.h,
                    ),
                    CommonIconButton(
                      svg: AppAssets.linkSvg,
                      onTap: () {},
                      fillColor: AppColors.white,
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      );
    });
  }
}
