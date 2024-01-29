import 'dart:io';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/common_info/common_info_tile.dart';
import 'package:select_elect/screens/components/divider/common_divider_light_color.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/position_badges/elected.dart';
import 'package:select_elect/screens/components/position_badges/running.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/educational_achievement.dart';
import 'package:select_elect/screens/home_politician_profile/component/political_experience.dart';
import 'package:select_elect/screens/home_politician_profile/component/professional_experience.dart';
import 'package:select_elect/screens/home_politician_profile/component/social_media_accordion.dart';
import 'package:select_elect/screens/home_politician_profile/component/volunteer_experience.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticianDetails extends StatelessWidget {
  const PoliticianDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return GetBuilder<PoliticianController>(builder: (politicianController) {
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
              max: politicianController
                          .politicianDetailList.last.politicianDetailModel.page?.about.length <
                      190
                  ? 1
                  : 0.260,
              text: politicianController
                      .politicianDetailList.last.politicianDetailModel.page?.about ??
                  "No data found",
              isExpanded: politicianController.politicianDetailList.last.isSeeMoreAbout,
              onTap: () {
                homeController.updatePoliticianAboutSeeMore(true);
              },
              lessOnTap: () {
                homeController.updatePoliticianAboutSeeMore(false);
              },
            ),
            CommonDividerLightColor(
              height: 16.h,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.officialInfo,
                  style: AppTextStyle.headingH6.copyWith(height: 1.6),
                ),
                if ((politicianController.politicianDetailList.last.politicianDetailModel.page
                            ?.email?.isNotEmpty ??
                        false) &&
                    politicianController
                        .politicianDetailList.last.politicianDetailModel.page!.email![0].isNotEmpty)
                  CommonInfoTile(
                    svg: AppAssets.envelope,
                    data: politicianController
                        .politicianDetailList.last.politicianDetailModel.page!.email![0],
                    showAngleRight: false,
                  ),
                if (politicianController.politicianDetailList.last.politicianDetailModel.page
                            ?.phoneNumber?.isNotEmpty ==
                        true &&
                    (politicianController.politicianDetailList.last.politicianDetailModel.page
                            ?.phoneNumber?[0].isNotEmpty ??
                        false))
                  CommonInfoTile(
                    svg: AppAssets.phoneSvg,
                    data: politicianController
                        .politicianDetailList.last.politicianDetailModel.page!.phoneNumber![0],
                    showAngleRight: false,
                  ),
                if (politicianController
                        .politicianDetailList.last.politicianDetailModel.page?.address !=
                    null)
                  CommonInfoTile(
                    svg: AppAssets.marker,
                    data: politicianController
                        .politicianDetailList.last.politicianDetailModel.page!.address!,
                    showAngleRight: false,
                  ),
                if (politicianController.politicianDetailList.last.politicianDetailModel.gender !=
                    null)
                  CommonInfoTile(
                    svg: AppAssets.personSvg,
                    data: politicianController
                        .politicianDetailList.last.politicianDetailModel.gender!,
                    showAngleRight: false,
                  ),
                if (politicianController
                        .politicianDetailList.last.politicianDetailModel.page?.websiteLink !=
                    null)
                  CommonInfoTile(
                    svg: AppAssets.globe,
                    data: politicianController
                        .politicianDetailList.last.politicianDetailModel.page!.websiteLink!,
                    showAngleRight: false,
                  ),
                if (politicianController
                        .politicianDetailList.last.politicianDetailModel.dob?.isNotEmpty ??
                    false)
                  CommonInfoTile(
                    svg: AppAssets.cakeSvg,
                    data: functionToFormatTheDate(
                        politicianController.politicianDetailList.last.politicianDetailModel.dob!,
                        [M, " ", dd, ", ", yyyy]),
                    showAngleRight: false,
                  ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: SocialMediaAccordion(
                    facebookLink: politicianController
                        .politicianDetailList.last.politicianDetailModel.page?.facebookLink,
                    linkedInLink: politicianController
                        .politicianDetailList.last.politicianDetailModel.page?.linkedInLink,
                    twitterLink: politicianController
                        .politicianDetailList.last.politicianDetailModel.page?.twitterLink,
                    youtubeLink: politicianController
                        .politicianDetailList.last.politicianDetailModel.page?.youtubeLink,
                  ),
                )
              ],
            ),
            if (politicianController
                    .politicianDetailList.last.politicianDetailModel.page?.issues?.isNotEmpty ??
                false)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WidgetSpacer(
                    height: 6.h,
                  ),
                  CommonDividerLightColor(
                    height: 16.h,
                  ),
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
                      itemCount: politicianController.politicianDetailList.last
                              .politicianDetailModel.page?.issues?.length ??
                          0,
                      shrinkWrap: true,
                      physics: const ClampingScrollPhysics(),
                      padding: Platform.isIOS ? EdgeInsets.symmetric(vertical: 0.h) : null,
                      itemBuilder: (context, index) {
                        return CommonExpandable(
                          isBgRequired: false,
                          onExpand: () {
                            politicianController.politicianDetailList.last.politicianDetailModel
                                    .page?.issues![index].isOpened =
                                !(politicianController.politicianDetailList.last
                                    .politicianDetailModel.page!.issues![index].isOpened!);
                            homeController.update();
                          },
                          padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
                          heading: politicianController.politicianDetailList.last
                                  .politicianDetailModel.page?.issues?[index].title ??
                              "",
                          svgImg: politicianController.politicianDetailList.last
                                      .politicianDetailModel.page?.issues![index].isOpened ==
                                  true
                              ? AppAssets.angleUp
                              : AppAssets.angleDown,
                          expandData: politicianController.politicianDetailList.last
                                      .politicianDetailModel.page?.issues![index].isOpened ==
                                  true
                              ? Container(
                                  margin: EdgeInsets.only(bottom: 16.h),
                                  child: GeneralExpandableText(
                                    max: politicianController
                                                .politicianDetailList
                                                .last
                                                .politicianDetailModel
                                                .page!
                                                .issues![index]
                                                .description!
                                                .description!
                                                .length <
                                            190
                                        ? 1
                                        : 0.260,
                                    text: politicianController
                                            .politicianDetailList
                                            .last
                                            .politicianDetailModel
                                            .page
                                            ?.issues![index]
                                            .description
                                            ?.description ??
                                        "No data found",
                                    isExpanded: politicianController
                                        .politicianDetailList
                                        .last
                                        .politicianDetailModel
                                        .page
                                        ?.issues![index]
                                        .description
                                        ?.readMore,
                                    onTap: () {
                                      homeController.updatePositionOnIssueSeeMoreLess(true, index);
                                    },
                                    lessOnTap: () {
                                      homeController.updatePositionOnIssueSeeMoreLess(false, index);
                                    },
                                  ),
                                )
                              : const SizedBox(),
                          showBorder: index ==
                                  politicianController.politicianDetailList.last
                                          .politicianDetailModel.page!.issues!.length -
                                      1
                              ? false
                              : true,
                        );
                      },
                    ),
                  )
                ],
              ),
            if (politicianController.politicianDetailList.last.politicianDetailModel
                    .politicalExperiences?.isNotEmpty ??
                false)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  WidgetSpacer(
                    height: 6.h,
                  ),
                  CommonDividerLightColor(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.politicalExperience,
                    style: AppTextStyle.headingH6.copyWith(height: 1.6),
                  ),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  ListView.builder(
                    itemCount: politicianController.politicianDetailList.last.politicianDetailModel
                            .politicalExperiences?.length ??
                        0,
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    padding: Platform.isIOS ? EdgeInsets.symmetric(vertical: 0.h) : null,
                    itemBuilder: (context, index) {
                      return PoliticalExperienceAccordion(
                        politicalExperienceModel: politicianController.politicianDetailList.last
                            .politicianDetailModel.politicalExperiences?[index],
                        badge: (int.parse(politicianController
                                        .politicianDetailList
                                        .last
                                        .politicianDetailModel
                                        .politicalExperiences![index]
                                        .endYear!) >=
                                    DateTime.now().year &&
                                (politicianController
                                        .politicianDetailList
                                        .last
                                        .politicianDetailModel
                                        .politicalExperiences![index]
                                        .wasElected ==
                                    true))
                            ? const PositionRunningBadge()
                            : politicianController.politicianDetailList.last.politicianDetailModel
                                        .politicalExperiences![index].wasElected ==
                                    true
                                ? const PositionElectedBadge()
                                : null,
                      );
                    },
                  ),
                ],
              ),
            if (politicianController.politicianDetailList.last.politicianDetailModel
                    .professionalExperiences?.isNotEmpty ??
                false)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  WidgetSpacer(
                    height: 6.h,
                  ),
                  CommonDividerLightColor(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.professionalExperience,
                    style: AppTextStyle.headingH6.copyWith(height: 1.6),
                  ),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  ListView.builder(
                    itemCount: politicianController.politicianDetailList.last.politicianDetailModel
                            .professionalExperiences?.length ??
                        0,
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    padding: Platform.isIOS ? EdgeInsets.symmetric(vertical: 0.h) : null,
                    itemBuilder: (context, index) {
                      return ProfessionalExperienceAccordion(
                        professionalExperience: politicianController.politicianDetailList.last
                            .politicianDetailModel.professionalExperiences![index],
                      );
                    },
                  ),
                ],
              ),
            if (politicianController
                    .politicianDetailList.last.politicianDetailModel.volunteerWorks?.isNotEmpty ??
                false)
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WidgetSpacer(
                    height: 6.h,
                  ),
                  CommonDividerLightColor(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.volunteerWork,
                    style: AppTextStyle.headingH6.copyWith(height: 1.6),
                  ),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  ListView.builder(
                    itemCount: politicianController.politicianDetailList.last.politicianDetailModel
                            .volunteerWorks?.length ??
                        0,
                    shrinkWrap: true,
                    padding: Platform.isIOS ? EdgeInsets.symmetric(vertical: 0.h) : null,
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return VolunteerExperienceAccordion(
                        volunteerWorkExpModel: politicianController
                            .politicianDetailList.last.politicianDetailModel.volunteerWorks?[index],
                      );
                    },
                  ),
                ],
              ),
            if (politicianController
                    .politicianDetailList.last.politicianDetailModel.educations?.isNotEmpty ??
                false)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  WidgetSpacer(
                    height: 6.h,
                  ),
                  CommonDividerLightColor(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.education,
                    style: AppTextStyle.headingH6.copyWith(height: 1.6),
                  ),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  ListView.builder(
                    itemCount: politicianController
                            .politicianDetailList.last.politicianDetailModel.educations?.length ??
                        0,
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    padding: Platform.isIOS ? EdgeInsets.symmetric(vertical: 0.h) : null,
                    itemBuilder: (context, index) {
                      return EducationAchievement(
                        educationModel: politicianController
                            .politicianDetailList.last.politicianDetailModel.educations![index],
                      );
                    },
                  ),
                ],
              ),
            WidgetSpacer(
              height: 28.h,
            )
          ],
        );
      });
    });
  }
}
