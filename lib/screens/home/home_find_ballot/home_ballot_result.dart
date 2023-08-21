import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/ballot_result_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home/component/ballow_result_text.dart';
import 'package:select_elect/screens/home/component/common_candidate_image.dart';
import 'package:select_elect/screens/home/home_find_ballot/compare_data.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class HomeBallotResult extends StatelessWidget {
  const HomeBallotResult({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return DefaultTabController(
        length: 3,
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
            showBackButton: true,
            onLeadingTap: () {
              if (homeController.showCompare.isTrue) {
                homeController.compareList.clear();
                homeController.ballotResultCompareIndexOne = null;
                homeController.ballotResultCompareIndexTwo = null;
                homeController.updateShowCompare(false);
              } else {
                Get.back();
              }
            },
            title:
                homeController.showCompare.isFalse ? 'Arizona, 2020' : AppTexts.compare,
            centerTitle: false,
            actions: [
              GestureDetector(
                onTap: () {},
                child: Container(
                    margin: EdgeInsets.only(right: 16.w),
                    child: SvgPicture.asset(AppAssets.compareFilter)),
              ),
            ],

            // bottom: Container(height: 40, child: commonTabBar())
          ),
          floatingActionButton: homeController.showCompare.isFalse
              ? Container(
                  width: 160.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100.r),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.32),
                        blurRadius: 4,
                        spreadRadius: 0,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                  child: MainButtonWithIcon(
                    title: 'Compare',
                    isBefore: true,
                    isActive: true,
                    onTap: () {
                      homeController.updateShowCompare(true);
                      Util.showErrorSnackBar(AppTexts.selectTwoCandidate);
                    },
                    borderRadius: 100.r,
                    textColor: AppColors.white,
                    iconPath: AppAssets.compare,
                    padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                    iconColor: AppColors.white,
                  ),
                )
              : const SizedBox(),
          body: Column(
            children: [
              // Container(
              //   c
              // )

              commonTabBar(compareTAbs, isScrollable: true, showShadow: false),

              Expanded(
                child: TabBarView(children: [
                  CompareData(),
                  CompareData(),
                  Container(),
                ]),
              )
            ],
          ),
          bottomNavigationBar: homeController.compareList.isNotEmpty
              ? Container(
                  height: 124.h,
                  color: AppColors.background,
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Text(
                              "Joseph R. Biden",
                              style: AppTextStyle.bodySmallRegular,
                            ),
                            SizedBox(
                              width: 24.w,
                              child: Text(
                                AppTexts.vs,
                                style: AppTextStyle.bodySmallRegular,
                              ),
                            ),
                            Text(
                              "Donald J. Trump",
                              style: AppTextStyle.bodySmallRegular,
                            )
                          ],
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: MainButton(
                          title: homeController.compareList.length == 1
                              ? AppTexts.selectOneMorePerson
                              : homeController.compareList.length == 2
                                  ? AppTexts.compare
                                  : "",
                          isActive: homeController.compareList.length == 2 ? true : false,
                          onTap: () {
                            Get.toNamed(routeHomeBallotCompareResult);
                          },
                          textColor: homeController.compareList.length == 2
                              ? AppColors.white
                              : AppColors.generalOnDisabled,
                        ),
                      )
                    ],
                  ),
                )
              : const SizedBox(),
        ),
      );
    });
  }
}
