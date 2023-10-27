import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/home/component/common_candidate_image.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_compare_drawer.dart';
import 'package:select_elect/utils/extra_function.dart';

class HomePoliticianProfileCompare extends StatelessWidget {
  HomePoliticianProfileCompare({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        key: _scaffoldKey,
        backgroundColor: AppColors.background,
        endDrawer: Drawer(
            backgroundColor: Colors.white,
            width: 318.w,
            child: const PoliticianCompareDrawer()),
        appBar: customAppBar(
          showBackButton: true,
          onLeadingTap: () {
            Get.back();
            homeController.isCompareSearchOpen.value = false;
            homeController.compareList.clear();
            homeController.update();
          },
          title: homeController.isCompareSearchOpen.isFalse ? AppTexts.compare : null,
          titleWidget: homeController.isCompareSearchOpen.isTrue
              ? CommonTextFieldNewWithLabel(
                  outerLabelText: "",
                  hintText: "Search",
                  showLabel: false,
                  disableBorder: true,
                  prefixSvg: AppAssets.search,
                  isDense: true,
                  prefixHeight: 10,
                  prefixWidth: 10,
                  suffixSvg: AppAssets.cross,
                  suffixOnTap: () {
                    homeController.isCompareSearchOpen.value = false;
                    homeController.update();
                  },
                  contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
                  fillColor: AppColors.generalBG1,
                  onSaved: (value) {},
                  validator: (value) {
                    return null;
                  },
                )
              : null,
          centerTitle: false,
          actions: homeController.isCompareSearchOpen.isFalse
              ? [
                  GestureDetector(
                    onTap: () {
                      homeController.isCompareSearchOpen.toggle();

                      homeController.update();
                      log(homeController.isCompareSearchOpen.toString());
                    },
                    child: SvgPicture.asset(
                      AppAssets.search,
                    ),
                  ),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  GestureDetector(
                    onTap: () {
                      _scaffoldKey.currentState!.openEndDrawer();
                    },
                    child: SvgPicture.asset(
                      AppAssets.filterSvg,
                    ),
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                ]
              : null,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              children: [
                GridView.builder(
                    itemCount: resultImage.length,
                    shrinkWrap: true,
                    physics: const ClampingScrollPhysics(),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 0.9,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16),
                    itemBuilder: (context, index) {
                      return Stack(
                        children: [
                          GestureDetector(
                            onTap: () {
                              ///TODO of compare politician
                            },
                            child: CommonCandidateImage(
                              image:
                                  "https://images.unsplash.com/photo-1575936123452-b67c3203c357?auto=format&fit=crop&q=80&w=2940&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                              index: index,
                              name: "Lonna",
                              errorImage: "Avc",
                            ),
                          ),
                          Positioned(
                              right: 30.w,
                              top: 23.h,
                              child: GestureDetector(
                                onTap: () {
                                  ///TODO of compare politician
                                },
                                child: SvgPicture.asset(
                                    homeController.compareList.isNotEmpty
                                        ? AppAssets.checkedRadio
                                        : AppAssets.unchecked),
                              ))
                        ],
                      );
                    }),
              ],
            ),
          ),
        ),
        bottomNavigationBar: Container(
          height: 124.h,
          decoration: BoxDecoration(color: AppColors.background, boxShadow: [
            BoxShadow(
              color: AppColors.primary.withOpacity(0.16),
              blurRadius: 24,
              spreadRadius: 0,
              offset: const Offset(0, -8),
            )
          ]),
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
                          : AppTexts.selectOneMorePerson,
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
        ),
      );
    });
  }
}
