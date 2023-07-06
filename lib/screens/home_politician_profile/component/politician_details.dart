import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/asset_names.dart';

import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/common_info/common_info_tile.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/home_politician_profile/component/expandable_text.dart';

class PoliticianDetails extends StatelessWidget {
  const PoliticianDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return SingleChildScrollView(
        child: Column(
          children: [
            CommonExpandable(
              onExpand: () {
                homeController.isAboutOpen.value = !homeController.isAboutOpen.value;
                homeController.update();
              },
              heading: AppTexts.about,
              svgImg: homeController.isAboutOpen.isTrue
                  ? AssetNames.angleUp
                  : AssetNames.angleDown,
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
                  ? AssetNames.angleUp
                  : AssetNames.angleDown,
              expandData: homeController.isInfoOPen.isTrue
                  ? Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: const Column(
                        children: [
                          CommonInfoTile(
                              svg: AssetNames.globe, data: "www.whitehouse.gov"),
                          CommonDivider(),
                          CommonInfoTile(
                              svg: AssetNames.marker,
                              data:
                                  "1600 Pennsylvania Avenue, Northwest, Washington, 20500"),
                          CommonDivider(),
                          CommonInfoTile(
                              svg: AssetNames.envelope,
                              data: "joseph-r-biden@selectnelect.com"),
                          CommonDivider(),
                          CommonInfoTile(svg: AssetNames.phoneSvg, data: "+123456789"),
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
                  ? AssetNames.angleUp
                  : AssetNames.angleDown,
              expandData: homeController.isPersonalInfoOpen.isTrue
                  ? Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: const Column(
                        children: [
                          CommonInfoTile(
                              svg: AssetNames.envelope,
                              data: "joseph-r-biden@selectnelect.com"),
                          CommonDivider(),
                          CommonInfoTile(svg: AssetNames.personSvg, data: "Male"),
                          CommonDivider(),
                          CommonInfoTile(svg: AssetNames.phoneSvg, data: "+123456789"),
                          CommonDivider(),
                          CommonInfoTile(
                              svg: AssetNames.marker,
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
                  ? AssetNames.angleUp
                  : AssetNames.angleDown,
              expandData: SizedBox(),
            ),
          ],
        ),
      );
    });
  }
}
