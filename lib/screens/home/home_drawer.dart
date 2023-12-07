import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/drawer_expandable_data.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return ListView(
        children: [
          if (homeController.isShowDrawerImage.isTrue)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Stack(
                children: [
                  Container(
                      margin: EdgeInsets.only(top: 10.h),
                      child: SvgPicture.asset(AppAssets.homeDrawerSvg)),
                  Positioned(
                      right: 0,
                      child: GestureDetector(
                          onTap: () {
                            homeController.isShowDrawerImage.value = false;
                            homeController.update();
                          },
                          child: SvgPicture.asset(AppAssets.redCrossSvg))),
                ],
              ),
            ),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
            ),
            child: CommonExpandable(
                showBorder: false,
                isBgRequired: false,
                onExpand: () {
                  homeController.isMeetingOpen.toggle();

                  homeController.update();
                },
                padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
                heading: AppTexts.meetings,
                headingStyle: AppTextStyle.bodySmallBold
                    .copyWith(color: AppColors.generalSecondary),
                svgImg: homeController.isMeetingOpen.isTrue
                    ? AppAssets.angleUp
                    : AppAssets.angleDown,
                expandData: homeController.isMeetingOpen.isTrue
                    ? DrawerExpandableData(
                        creationHeading: AppTexts.createMeeting,
                        createOnTap: () {},
                      )
                    : const SizedBox()),
          ),
          Padding(
              padding: EdgeInsets.only(bottom: 12.h, top: 12.h),
              child: const CommonDivider()),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
            ),
            child: CommonExpandable(
                showBorder: false,
                isBgRequired: false,
                onExpand: () {
                  homeController.isPoliticianOpen.toggle();

                  homeController.update();
                },
                padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
                heading: AppTexts.politicians,
                headingStyle: AppTextStyle.bodySmallBold
                    .copyWith(color: AppColors.generalSecondary),
                svgImg: homeController.isPoliticianOpen.isTrue
                    ? AppAssets.angleUp
                    : AppAssets.angleDown,
                expandData: homeController.isPoliticianOpen.isTrue
                    ? DrawerExpandableData(
                        creationHeading: AppTexts.introducePolitician,
                        createOnTap: () {},
                      )
                    : const SizedBox()),
          ),
          Padding(
              padding: EdgeInsets.only(bottom: 12.h, top: 12.h),
              child: const CommonDivider()),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
            ),
            child: CommonExpandable(
                showBorder: false,
                isBgRequired: false,
                onExpand: () {
                  homeController.isPartyOpen.toggle();

                  homeController.update();
                },
                padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
                heading: AppTexts.parties,
                headingStyle: AppTextStyle.bodySmallBold
                    .copyWith(color: AppColors.generalSecondary),
                svgImg: homeController.isPartyOpen.isTrue
                    ? AppAssets.angleUp
                    : AppAssets.angleDown,
                expandData: homeController.isPartyOpen.isTrue
                    ? DrawerExpandableData(
                        creationHeading: AppTexts.introduceParty,
                        createOnTap: () {},
                      )
                    : const SizedBox()),
          ),
          Padding(
              padding: EdgeInsets.only(bottom: 12.h, top: 12.h),
              child: const CommonDivider()),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
            ),
            child: CommonExpandable(
                showBorder: false,
                isBgRequired: false,
                onExpand: () {
                  homeController.isOrgOpen.toggle();

                  homeController.update();
                },
                padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
                heading: AppTexts.organizations,
                headingStyle: AppTextStyle.bodySmallBold
                    .copyWith(color: AppColors.generalSecondary),
                svgImg: homeController.isOrgOpen.isTrue
                    ? AppAssets.angleUp
                    : AppAssets.angleDown,
                expandData: homeController.isOrgOpen.isTrue
                    ? DrawerExpandableData(
                        creationHeading: AppTexts.introAnOrganization,
                        createOnTap: () {},
                      )
                    : const SizedBox()),
          ),
          Padding(
              padding: EdgeInsets.only(bottom: 12.h, top: 12.h),
              child: const CommonDivider()),
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
            ),
            child: CommonExpandable(
                showBorder: false,
                isBgRequired: false,
                onExpand: () {
                  homeController.isBusinessOpen.toggle();

                  homeController.update();
                },
                padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
                heading: AppTexts.business,
                headingStyle: AppTextStyle.bodySmallBold
                    .copyWith(color: AppColors.generalSecondary),
                svgImg: homeController.isBusinessOpen.isTrue
                    ? AppAssets.angleUp
                    : AppAssets.angleDown,
                expandData: homeController.isBusinessOpen.isTrue
                    ? DrawerExpandableData(
                        creationHeading: AppTexts.introVendor,
                        createOnTap: () {},
                      )
                    : const SizedBox()),
          ),
          Padding(
              padding: EdgeInsets.only(bottom: 12.h, top: 12.h),
              child: const CommonDivider()),
          WidgetSpacer(
            height: 20.h,
          )
        ],
      );
    });
  }
}
