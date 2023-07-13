import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_assets.dart';

import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/common_info/common_info_tile.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/education_accordion.dart';
import 'package:select_elect/screens/home_politician_profile/component/expandable_text.dart';
import 'package:select_elect/screens/home_politician_profile/component/experience_accordion.dart';
import 'package:select_elect/screens/home_politician_profile/component/social_media_accordion.dart';
import 'package:select_elect/utils/extra_function.dart';

import 'heading_text_accordion.dart';

class PoliticianDetails extends StatelessWidget {
  const PoliticianDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return ListView(
        children: [
          CommonExpandable(
            onExpand: () {
              homeController.isAboutOpen.value = !homeController.isAboutOpen.value;
              homeController.update();
            },
            heading: AppTexts.about,
            svgImg: homeController.isAboutOpen.isTrue
                ? AppAssets.angleUp
                : AppAssets.angleDown,
            expandData: homeController.isAboutOpen.isTrue
                ? Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                    child: const ExpandableText(
                      max: 0.5,
                      text:
                          "is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president"
                          " from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009 Joseph Robinette Biden Jr. (/ˈbaɪdən/ (listen) BY-dən; born November 20, 1942) is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009.",
                    ))
                : const SizedBox(),
          ),
          CommonExpandable(
            onExpand: () {
              homeController.isInfoOPen.value = !homeController.isInfoOPen.value;
              homeController.update();
            },
            heading: "Official Info",
            svgImg: homeController.isInfoOPen.isTrue
                ? AppAssets.angleUp
                : AppAssets.angleDown,
            expandData: homeController.isInfoOPen.isTrue
                ? Container(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: const Column(
                      children: [
                        CommonInfoTile(svg: AppAssets.globe, data: "www.whitehouse.gov"),
                        CommonDivider(),
                        CommonInfoTile(
                            svg: AppAssets.marker,
                            data:
                                "1600 Pennsylvania Avenue, Northwest, Washington, 20500"),
                        CommonDivider(),
                        CommonInfoTile(
                            svg: AppAssets.envelope,
                            data: "joseph-r-biden@selectnelect.com"),
                        CommonDivider(),
                        CommonInfoTile(svg: AppAssets.phoneSvg, data: "+123456789"),
                      ],
                    ))
                : SizedBox(),
          ),
          CommonExpandable(
            onExpand: () {
              homeController.isPersonalInfoOpen.value =
                  !homeController.isPersonalInfoOpen.value;
              homeController.update();
            },
            heading: "Persona Info",
            svgImg: homeController.isPersonalInfoOpen.isTrue
                ? AppAssets.angleUp
                : AppAssets.angleDown,
            expandData: homeController.isPersonalInfoOpen.isTrue
                ? Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                    ),
                    child: const Column(
                      children: [
                        CommonInfoTile(
                            svg: AppAssets.envelope,
                            data: "joseph-r-biden@selectnelect.com"),
                        CommonDivider(),
                        CommonInfoTile(svg: AppAssets.personSvg, data: "Male"),
                        CommonDivider(),
                        CommonInfoTile(svg: AppAssets.phoneSvg, data: "+123456789"),
                        CommonDivider(),
                        CommonInfoTile(
                            svg: AppAssets.marker,
                            data:
                                "1600 Pennsylvania Avenue, Northwest, Washington, 20500"),
                      ],
                    ))
                : SizedBox(),
          ),
          CommonExpandable(
            onExpand: () {
              homeController.isSocialOpen.value = !homeController.isSocialOpen.value;
              homeController.update();
            },
            heading: "Social Media Accounts",
            svgImg: homeController.isSocialOpen.isTrue
                ? AppAssets.angleUp
                : AppAssets.angleDown,
            expandData: homeController.isSocialOpen.isTrue
                ? Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: const SocialMediaAccordion())
                : SizedBox(),
          ),
          CommonExpandable(
            onExpand: () {
              homeController.isPositionOPen.value = !homeController.isPositionOPen.value;
              homeController.update();
            },
            heading: "Position on Issues",
            svgImg: homeController.isPositionOPen.isTrue
                ? AppAssets.angleUp
                : AppAssets.angleDown,
            expandData: homeController.isPositionOPen.isTrue
                ? ListView.builder(
                    itemCount: accordionHeading.length,
                    shrinkWrap: true,
                    physics: ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: CommonExpandable(
                          isBgRequired: false,
                          onExpand: () {
                            homeController.isSocialOpen.value =
                                homeController.isSocialOpen.value;
                            homeController.update();
                          },
                          heading: accordionHeading[index],
                          svgImg: homeController.isSocialOpen.isTrue
                              ? AppAssets.angleUp
                              : AppAssets.angleDown,
                          expandData: accordionHeading[index] == "Education"
                              ? Container(
                                  margin: EdgeInsets.symmetric(
                                      horizontal: 16.w, vertical: 16.h),
                                  child: const EducationAccordion())
                              : SizedBox(),
                        ),
                      );
                    },
                  )
                : SizedBox(),
          ),
          CommonExpandable(
            onExpand: () {
              homeController.isSocialOpen.value = !homeController.isSocialOpen.value;
              homeController.update();
            },
            heading: "Education",
            svgImg: homeController.isSocialOpen.isTrue
                ? AppAssets.angleUp
                : AppAssets.angleDown,
            expandData: homeController.isSocialOpen.value
                ? Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: const EducationAccordion())
                : SizedBox(),
          ),
          CommonExpandable(
            onExpand: () {
              homeController.isPersonalExOpen.value =
                  !homeController.isPersonalExOpen.value;
              homeController.update();
            },
            heading: "Personal Experience",
            svgImg: homeController.isPersonalExOpen.isTrue
                ? AppAssets.angleUp
                : AppAssets.angleDown,
            expandData: homeController.isPersonalExOpen.isTrue
                ? Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ExperienceAccordion(),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        CommonDivider(),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        ExperienceAccordion(),
                      ],
                    ))
                : SizedBox(),
          ),
          CommonExpandable(
            onExpand: () {
              homeController.isPoliticalExOpen.value =
                  !homeController.isPoliticalExOpen.value;
              homeController.update();
            },
            heading: "Political Experience",
            svgImg: homeController.isPoliticalExOpen.isTrue
                ? AppAssets.angleUp
                : AppAssets.angleDown,
            expandData: homeController.isPoliticalExOpen.isTrue
                ? Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ExperienceAccordion(),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        CommonDivider(),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        ExperienceAccordion(),
                      ],
                    ))
                : SizedBox(),
          ),
          CommonExpandable(
            onExpand: () {
              homeController.isVolunteerOpen.value =
                  !homeController.isVolunteerOpen.value;
              homeController.update();
            },
            heading: "Volunteer Work",
            svgImg: homeController.isVolunteerOpen.isTrue
                ? AppAssets.angleUp
                : AppAssets.angleDown,
            expandData: homeController.isVolunteerOpen.isTrue
                ? Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ExperienceAccordion(),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        CommonDivider(),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        ExperienceAccordion(),
                      ],
                    ))
                : SizedBox(),
          ),
          WidgetSpacer(
            height: 28.h,
          )
        ],
      );
    });
  }
}
