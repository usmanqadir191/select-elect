import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/common_info/common_info_tile.dart';
import 'package:select_elect/screens/components/position_badges/elected.dart';
import 'package:select_elect/screens/components/position_badges/running.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/education_accordion.dart';
import 'package:select_elect/screens/home_politician_profile/component/educational_achievement.dart';
import 'package:select_elect/screens/home_politician_profile/component/expandable_text.dart';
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
      return ListView(
        shrinkWrap: true,
        clipBehavior: Clip.none,
        padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.h),
        children: [
          Text(
            AppTexts.about,
            style:
                AppTextStyle.headingH6.copyWith(fontSize: 20.sp, height: 1.6),
          ),
          const ExpandableText(
            max: 0.20,
            text:
                "is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president"
                " from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009 Joseph Robinette Biden Jr. (/ˈbaɪdən/ (listen) BY-dən; born November 20, 1942) is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009.",
          ),
          WidgetSpacer(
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
              const CommonInfoTile(
                  svg: AppAssets.envelope,
                  data: "joseph-r-biden@selectnelect.com"),
              const CommonInfoTile(svg: AppAssets.phoneSvg, data: "+123456789"),
              const CommonInfoTile(
                  svg: AppAssets.marker,
                  data:
                      "1600 Pennsylvania Avenue, Northwest, Washington, 20500"),
              const CommonInfoTile(
                svg: AppAssets.personSvg,
                data: "Male",
                showAngleRight: false,
              ),
              const CommonInfoTile(
                  svg: AppAssets.globe, data: "www.whitehouse.gov"),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: const SocialMediaAccordion(),
              )
            ],
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppTexts.positionOnIssues,
                style: AppTextStyle.headingH6
                    .copyWith(fontSize: 20.sp, height: 1.6),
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
                        homeController.isSocialOpen.value =
                            homeController.isSocialOpen.value;
                        homeController.update();
                      },
                      padding:
                          EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
                      heading: accordionHeading[index],
                      svgImg: homeController.isSocialOpen.isTrue
                          ? AppAssets.angleDown
                          : AppAssets.angleUp,
                      expandData: accordionHeading[index] == "Education"
                          ? Container(
                              margin: EdgeInsets.only(bottom: 16.h),
                              child: const EducationAccordion())
                          : const SizedBox(
                              height: 0,
                            ),
                      showBorder:
                          index == accordionHeading.length - 1 ? false : true,
                    );
                  },
                ),
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppTexts.politicalExperience,
                  style: AppTextStyle.headingH6
                      .copyWith(fontSize: 20.sp, height: 1.6),
                ),
                WidgetSpacer(
                  height: 4.h,
                ),
                ListView.builder(
                  itemCount: 2,
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return PoliticalExperienceAccordion(
                      badge: index % 2 == 0
                          ? const PositionRunningBadge()
                          : const PositionElectedBadge(),
                    );
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  AppTexts.professionalExperience,
                  style: AppTextStyle.headingH6
                      .copyWith(fontSize: 20.sp, height: 1.6),
                ),
                WidgetSpacer(
                  height: 4.h,
                ),
                ListView.builder(
                  itemCount: 2,
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return const ProfessionalExperienceAccordion();
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.volunteerWork,
                  style: AppTextStyle.headingH6
                      .copyWith(fontSize: 20.sp, height: 1.6),
                ),
                WidgetSpacer(
                  height: 4.h,
                ),
                ListView.builder(
                  itemCount: 2,
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return const VolunteerExperienceAccordion();
                  },
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(vertical: 12.0.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppTexts.education,
                  style: AppTextStyle.headingH6
                      .copyWith(fontSize: 20.sp, height: 1.6),
                ),
                WidgetSpacer(
                  height: 4.h,
                ),
                ListView.builder(
                  itemCount: 2,
                  shrinkWrap: true,
                  physics: const ClampingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return const EducationAchievement();
                  },
                ),
              ],
            ),
          ),
          WidgetSpacer(
            height: 28.h,
          )
        ],
      );
    });
  }
}
