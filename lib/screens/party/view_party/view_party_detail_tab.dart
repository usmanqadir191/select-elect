import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/common_info/common_info_tile.dart';
import 'package:select_elect/screens/components/common_user_Card/common_user_card.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/education_accordion.dart';
import 'package:select_elect/screens/home_politician_profile/component/social_media_accordion.dart';
import 'package:select_elect/utils/extra_function.dart';

class ViewPartyDetailTab extends StatelessWidget {
  const ViewPartyDetailTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return ListView(
        shrinkWrap: true,
        clipBehavior: Clip.none,
        //  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        children: [
          WidgetSpacer(
            height: 16.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: ListView.builder(
              itemCount: partyController.isParty.isTrue
                  ? partyDetailList.length
                  : organizationList.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemBuilder: (context, index) {
                return Container(
                  margin: EdgeInsets.only(bottom: 16.h),
                  // color: Colors.yellow,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        partyController.isParty.isTrue
                            ? partyDetailList[index]
                            : organizationList[index],
                        style:
                            AppTextStyle.headingH6.copyWith(fontSize: 20.w, height: 1.6),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 12.h, bottom: 6.h),
                        child: GeneralExpandableText(
                          max: 0.22,
                          mainTextStyle: AppTextStyle.bodyNormalRegular,
                          seeTextStyle: AppTextStyle.bodyNormalBold
                              .copyWith(color: AppColors.statesError500),
                          isExpanded:
                              partyController.selectIndex.value == index ? true : false,
                          onTap: () {
                            partyController.updateSelectedIndexOnPartyView(index);
                          },
                          lessOnTap: () {
                            partyController.updateSelectedIndexOnPartyView(null);
                          },
                          text:
                              "is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president"
                              " from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009 Joseph Robinette Biden Jr. (/ˈbaɪdən/ (listen) BY-dən; born November 20, 1942) is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009.",
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.contactInfo,
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp, height: 1.6),
                ),
                const CommonInfoTile(svg: AppAssets.envelope, data: "abc@gmail.com"),
                const CommonInfoTile(svg: AppAssets.envelope, data: "abc@gmail.com"),
                const CommonInfoTile(svg: AppAssets.phoneSvg, data: "+123456789"),
                const CommonInfoTile(svg: AppAssets.globe, data: "www.newparty.com"),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: const SocialMediaAccordion(),
                )
              ],
            ),
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          if (partyController.isParty.isTrue)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Text(
                AppTexts.manifesto,
                style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp, height: 1.6),
              ),
            ),
          if (partyController.isParty.isTrue)
            Container(
                margin: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                decoration: BoxDecoration(
                    border: Border.all(
                      color: AppColors.generalTertiary,
                    ),
                    borderRadius: BorderRadius.circular(8.r)),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
                      child: Image.asset(
                        "assets/images/pdf.png",
                        height: 160.h,
                      ),
                    ),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      width: double.infinity,
                      height: 164.h,
                    ),
                    CommonIconButton(
                      svg: AppAssets.download,
                      onTap: () {},
                      boxShape: BoxShape.circle,
                      fillColor: AppColors.primary100,
                      iconSize: 28.h,
                      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
                    ),
                  ],
                )),
          if (partyController.isParty.isTrue)
            WidgetSpacer(
              height: 16.h,
            ),
          if (partyController.isParty.isTrue)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppTexts.associatedPolitician,
                    style: AppTextStyle.headingH6,
                  ),
                  Material(
                    color: Colors.white,
                    child: InkWell(
                      onTap: () {
                        // Get.toNamed(routeDiscoverMore,
                        //     arguments: {"see": "organization"});
                      },
                      child: Text(
                        AppTexts.seeAll,
                        style: AppTextStyle.bodySmallBold
                            .copyWith(color: AppColors.secondary500),
                      ),
                    ),
                  )
                ],
              ),
            ),
          if (partyController.isParty.isTrue)
            WidgetSpacer(
              height: 12.h,
            ),
          if (partyController.isParty.isTrue)
            SizedBox(
              height: 347.h,
              width: double.infinity,
              child: ListView.builder(
                itemCount: 6,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(right: 16.w),
                itemBuilder: (context, index) {
                  return const CommonUserCard(
                    isPolitician: true,
                    partyName: "DEMOCRATS",
                    name: 'Michael Bennet',
                    followers: '1.2k',
                    imageUrl: '',
                  );
                },
              ),
            ),
          WidgetSpacer(
            height: 16.h,
          ),
          if (partyController.isParty.isTrue)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.positionOnIssues,
                    style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp, height: 1.6),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 12.h),
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.generalTertiary)),
                    child: ListView.builder(
                      itemCount: accordionHeading.length,
                      shrinkWrap: true,
                      physics: const ClampingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return CommonExpandable(
                          isBgRequired: false,
                          onExpand: () {
                            // homeController.isSocialOpen.value =
                            //     homeController.isSocialOpen.value;
                            // homeController.update();
                          },
                          padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
                          heading: accordionHeading[index],
                          svgImg: AppAssets.angleUp,
                          expandData: accordionHeading[index] == "Education"
                              ? Container(
                                  margin: EdgeInsets.only(bottom: 16.h),
                                  child: const EducationAccordion())
                              : const SizedBox(
                                  height: 0,
                                ),
                          showBorder: index == accordionHeading.length - 1 ? false : true,
                        );
                      },
                    ),
                  )
                ],
              ),
            ),
        ],
      );
    });
  }
}
