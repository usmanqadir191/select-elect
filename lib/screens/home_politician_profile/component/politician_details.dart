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
import 'package:select_elect/screens/home_politician_profile/component/education_accordion.dart';
import 'package:select_elect/screens/home_politician_profile/component/educational_achievement.dart';
import 'package:select_elect/screens/home_politician_profile/component/political_experience.dart';
import 'package:select_elect/screens/home_politician_profile/component/professional_experience.dart';
import 'package:select_elect/screens/home_politician_profile/component/social_media_accordion.dart';
import 'package:select_elect/screens/home_politician_profile/component/volunteer_experience.dart';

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
              style:
                  AppTextStyle.headingH6.copyWith(fontSize: 20.w, height: 1.6),
            ),
            GeneralExpandableText(
              max: politicianController.politicianDetail?.page?.about.length <
                      190
                  ? 1
                  : 0.260,
              text: politicianController.politicianDetail?.page?.about ??
                  "No data found",
              isExpanded: homeController.isSeeMore.value,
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
                  style: AppTextStyle.headingH6
                      .copyWith(fontSize: 20.sp, height: 1.6),
                ),
                if ((politicianController
                            .politicianDetail?.page?.email?.isNotEmpty ??
                        false) &&
                    politicianController
                        .politicianDetail!.page!.email![0].isNotEmpty)
                  CommonInfoTile(
                    svg: AppAssets.envelope,
                    data:
                        politicianController.politicianDetail!.page!.email![0],
                    showAngleRight: false,
                  ),
                if (politicianController
                            .politicianDetail?.page?.phoneNumber?.isNotEmpty ==
                        true &&
                    (politicianController.politicianDetail?.page
                            ?.phoneNumber?[0].isNotEmpty ??
                        false))
                  CommonInfoTile(
                    svg: AppAssets.phoneSvg,
                    data: politicianController
                        .politicianDetail!.page!.phoneNumber![0],
                    showAngleRight: false,
                  ),
                if (politicianController.politicianDetail?.page?.address !=
                    null)
                  CommonInfoTile(
                    svg: AppAssets.marker,
                    data: politicianController.politicianDetail!.page!.address!,
                    showAngleRight: false,
                  ),
                if (politicianController.politicianDetail?.gender != null)
                  CommonInfoTile(
                    svg: AppAssets.personSvg,
                    data: politicianController.politicianDetail!.gender!,
                    showAngleRight: false,
                  ),
                if (politicianController.politicianDetail?.page?.websiteLink !=
                    null)
                  CommonInfoTile(
                    svg: AppAssets.globe,
                    data: politicianController
                        .politicianDetail!.page!.websiteLink!,
                    showAngleRight: false,
                  ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: SocialMediaAccordion(
                    facebookLink: politicianController
                        .politicianDetail?.page?.facebookLink,
                    linkedInLink: politicianController
                        .politicianDetail?.page?.linkedInLink,
                    twitterLink: politicianController
                        .politicianDetail?.page?.twitterLink,
                    youtubeLink: politicianController
                        .politicianDetail?.page?.youtubeLink,
                  ),
                )
              ],
            ),
            if (politicianController
                    .politicianDetail?.page?.positionOnIssues?.isNotEmpty ??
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
                    style: AppTextStyle.headingH6
                        .copyWith(fontSize: 20.sp, height: 1.6),
                  ),
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 12.h),
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColors.generalTertiary)),
                    child: ListView.builder(
                      itemCount: politicianController.politicianDetail?.page
                              ?.positionOnIssues?.length ??
                          0,
                      shrinkWrap: true,
                      physics: const ClampingScrollPhysics(),
                      itemBuilder: (context, index) {
                        return CommonExpandable(
                          isBgRequired: false,
                          onExpand: () {
                            politicianController.politicianDetail?.page
                                    ?.positionOnIssues![index].isOpened =
                                !(politicianController.politicianDetail!.page!
                                    .positionOnIssues![index].isOpened!);
                            homeController.update();
                          },
                          padding: EdgeInsets.symmetric(
                              horizontal: 0.w, vertical: 12.h),
                          heading: politicianController.politicianDetail?.page
                                  ?.positionOnIssues?[index].title ??
                              "",
                          svgImg: politicianController.politicianDetail?.page
                                      ?.positionOnIssues![index].isOpened ==
                                  true
                              ? AppAssets.angleUp
                              : AppAssets.angleDown,
                          expandData: politicianController
                                      .politicianDetail
                                      ?.page
                                      ?.positionOnIssues![index]
                                      .isOpened ==
                                  true
                              ? Container(
                                  margin: EdgeInsets.only(bottom: 16.h),
                                  child: EducationAccordion(
                                    text: politicianController
                                            .politicianDetail
                                            ?.page
                                            ?.positionOnIssues![index]
                                            .description
                                            ?.description ??
                                        AppTexts.noInformationAvailable,
                                  ))
                              : const SizedBox(),
                          showBorder: index ==
                                  politicianController.politicianDetail!.page!
                                          .positionOnIssues!.length -
                                      1
                              ? false
                              : true,
                        );
                      },
                    ),
                  )
                ],
              ),
            if (politicianController
                    .politicianDetail?.politicalExperiences?.isNotEmpty ??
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
                    style: AppTextStyle.headingH6
                        .copyWith(fontSize: 20.sp, height: 1.6),
                  ),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  ListView.builder(
                    itemCount: politicianController
                            .politicianDetail?.politicalExperiences?.length ??
                        0,
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return PoliticalExperienceAccordion(
                        politicalExperienceModel: politicianController
                            .politicianDetail?.politicalExperiences?[index],
                        badge: (int.parse(politicianController
                                        .politicianDetail!
                                        .politicalExperiences![index]
                                        .endYear!) >
                                    DateTime.now().year &&
                                (politicianController
                                        .politicianDetail!
                                        .politicalExperiences![index]
                                        .wasElected ==
                                    true))
                            ? const PositionRunningBadge()
                            : politicianController
                                        .politicianDetail!
                                        .politicalExperiences![index]
                                        .wasElected ==
                                    true
                                ? const PositionElectedBadge()
                                : null,
                      );
                    },
                  ),
                ],
              ),
            if (politicianController
                    .politicianDetail?.professionalExperiences?.isNotEmpty ??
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
                    style: AppTextStyle.headingH6
                        .copyWith(fontSize: 20.sp, height: 1.6),
                  ),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  ListView.builder(
                    itemCount: politicianController.politicianDetail
                            ?.professionalExperiences?.length ??
                        0,
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return ProfessionalExperienceAccordion(
                        professionalExperience: politicianController
                            .politicianDetail!.professionalExperiences![index],
                      );
                    },
                  ),
                ],
              ),
            if (politicianController
                    .politicianDetail?.volunteerWorks?.isNotEmpty ??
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
                    style: AppTextStyle.headingH6
                        .copyWith(fontSize: 20.sp, height: 1.6),
                  ),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  ListView.builder(
                    itemCount: politicianController
                            .politicianDetail?.volunteerWorks?.length ??
                        0,
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return VolunteerExperienceAccordion(
                        volunteerWorkExpModel: politicianController
                            .politicianDetail?.volunteerWorks?[index],
                      );
                    },
                  ),
                ],
              ),
            if (politicianController.politicianDetail?.educations?.isNotEmpty ??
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
                    style: AppTextStyle.headingH6
                        .copyWith(fontSize: 20.sp, height: 1.6),
                  ),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  ListView.builder(
                    itemCount: politicianController
                            .politicianDetail?.educations?.length ??
                        0,
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return EducationAchievement(
                        educationModel: politicianController
                            .politicianDetail!.educations![index],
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
