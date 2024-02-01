import 'dart:developer';

import 'package:easy_debounce/easy_debounce.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/find_your_ballot/candidate.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/compare_politician_shimmer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/home/component/common_candidate_image.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_compare_drawer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class HomePoliticianProfileCompare extends StatelessWidget {
  HomePoliticianProfileCompare({super.key});

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return RefreshIndicator(
        onRefresh: () async {
          await homeController.getPoliticiansToCompare(homeController.localCompareFilters);
        },
        child: Scaffold(
          key: _scaffoldKey,
          backgroundColor: AppColors.background,
          endDrawer: Drawer(
              backgroundColor: Colors.white, width: 318.w, child: const PoliticianCompareDrawer()),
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
                      homeController.localCompareFilters.searchKeyword = null;
                      homeController.comparePoliticiansListing = null;
                      homeController.update();
                      homeController.getPoliticiansToCompare(homeController.localCompareFilters);
                    },
                    contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 10.h),
                    fillColor: AppColors.generalBG1,
                    onSaved: (value) {},
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {
                      homeController.comparePoliticiansListing = null;
                      homeController.update();
                      homeController.localCompareFilters.searchKeyword = value?.trimRight();
                      EasyDebounce.debounce(
                          'my-debounce', // <-- An ID for this particular debouncer
                          const Duration(seconds: 1), // <-- The debounce duration
                          () => homeController.getPoliticiansToCompare(
                              homeController.localCompareFilters) // <-- The target method
                          );
                    },
                  )
                : null,
            centerTitle: false,
            actions: homeController.isCompareSearchOpen.isFalse
                ? [
                    CommonIconButton(
                      onTap: () {
                        homeController.isCompareSearchOpen.toggle();
                        homeController.update();
                        log(homeController.isCompareSearchOpen.toString());
                      },
                      showBorder: false,
                      padding: EdgeInsets.symmetric(horizontal: 6.w),
                      svg: AppAssets.search,
                    ),
                    CommonIconButton(
                        onTap: () {
                          _scaffoldKey.currentState!.openEndDrawer();
                        },
                        iconSize: 28.w,
                        padding: EdgeInsets.symmetric(horizontal: 9.w),
                        svg: AppAssets.filterSvg,
                        showBorder: false),
                  ]
                : null,
          ),
          body: SafeArea(
            child: Column(
              children: [
                if (homeController.comparePoliticiansListing == null)
                  const PoliticianCompareListingShimmer(length: 6)
                else if (homeController.comparePoliticiansListing?.isEmpty ?? true)
                  Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 30.h),
                      child: NoDataFound(
                          title: AppTexts.noMemberFoundTitle,
                          titleSize: 14.sp,
                          subTitle: AppTexts.youDontHaveAnyMember),
                    ),
                  )
                else
                  Expanded(
                    child: GridView.builder(
                        controller: homeController.comparePoliticiansScrollController,
                        itemCount: homeController.comparePoliticiansListing?.length ?? 0,
                        physics: const ClampingScrollPhysics(),
                        padding: EdgeInsets.only(bottom: 40.h, left: 16.w, right: 16.w),
                        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                          maxCrossAxisExtent: 240.w,
                          crossAxisSpacing: 16.h,
                          mainAxisSpacing: 16.h,
                          childAspectRatio: 1 / 1.2,
                        ),
                        itemBuilder: (context, index) {
                          return Stack(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  homeController.updateCompareListFromPoliticians(Candidates(
                                    userId: homeController.comparePoliticiansListing![index].id,
                                    politicianDetail:
                                        homeController.comparePoliticiansListing![index],
                                  ));
                                },
                                child: CommonCandidateImage(
                                  image: homeController
                                      .comparePoliticiansListing![index].page?.profileImage,
                                  index: index,
                                  name: homeController
                                          .comparePoliticiansListing![index].page?.displayName ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(homeController
                                          .comparePoliticiansListing![index].page?.displayName ??
                                      ""),
                                ),
                              ),
                              Align(
                                  alignment: Alignment.topRight,
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                                    child: GestureDetector(
                                      onTap: () {
                                        homeController.updateCompareListFromPoliticians(Candidates(
                                          userId:
                                              homeController.comparePoliticiansListing![index].id,
                                          politicianDetail:
                                              homeController.comparePoliticiansListing![index],
                                        ));
                                      },
                                      child: SvgPicture.asset(homeController.compareList
                                              .where((politician) =>
                                                  politician.politicianDetail?.id ==
                                                  homeController
                                                      .comparePoliticiansListing![index].id)
                                              .toList()
                                              .isNotEmpty
                                          ? AppAssets.checkedRadio
                                          : AppAssets.unchecked),
                                    ),
                                  ))
                            ],
                          );
                        }),
                  ),
                if (homeController.isLoadingMoreData) Util().loadingStateForListing(context),
              ],
            ),
          ),
          bottomNavigationBar: homeController.compareList.isNotEmpty
              ? Container(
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
                            Expanded(
                              flex: 5,
                              child: Text(
                                homeController
                                        .compareList.first.politicianDetail!.page?.displayName ??
                                    "",
                                style: AppTextStyle.bodySmallRegular,
                                textAlign: TextAlign.center,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8.0),
                              child: Text(
                                AppTexts.vs,
                                style: AppTextStyle.bodySmallRegular,
                                textAlign: TextAlign.end,
                              ),
                            ),
                            Expanded(
                              flex: 5,
                              child: Text(
                                homeController.compareList.length > 1
                                    ? homeController
                                            .compareList.last.politicianDetail?.page?.displayName ??
                                        ""
                                    : "",
                                style: AppTextStyle.bodySmallRegular,
                                textAlign: TextAlign.center,
                              ),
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
                            if (homeController.compareList.length == 2) {
                              homeController.compareTwoCandidates([
                                homeController.compareList.first.politicianDetail!.id!,
                                homeController.compareList.last.politicianDetail!.id!
                              ]);
                            }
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
