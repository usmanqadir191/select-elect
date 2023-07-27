import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/model/local/ballot_result_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home/component/ballow_result_text.dart';
import 'package:select_elect/screens/home/component/common_candidate_image.dart';
import 'package:select_elect/utils/util.dart';

class HomeBallotResult extends StatelessWidget {
  const HomeBallotResult({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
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
          title: homeController.showCompare.isFalse
              ? 'Arizona, 2020'
              : AppTexts.compare,
          centerTitle: false,
          actions: [
            homeController.showCompare.isFalse
                ? GestureDetector(
                    onTap: () {
                      homeController.updateShowCompare(true);
                      Util.showErrorSnackBar(AppTexts.selectTwoCandidate);
                    },
                    child: SvgPicture.asset(
                      AppAssets.compare,
                    ),
                  )
                : const SizedBox(),
            WidgetSpacer(
              width: 16.w,
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              decoration:
                  BoxDecoration(color: AppColors.background, boxShadow: [
                BoxShadow(
                  color: AppColors.primary700.withOpacity(0.04),
                  blurRadius: 4,
                  spreadRadius: 0,
                  offset: const Offset(0, 4),
                )
              ]),
              child: const IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    BallotResultText(text: AppTexts.incumbents),
                    VerticalDivider(
                      color: AppColors.generalTertiary,
                      thickness: 1,
                    ),
                    BallotResultText(text: AppTexts.candidates),
                  ],
                ),
              ),
            ),
            Expanded(
              child: ListView(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                children: [
                  ListView.builder(
                    itemCount: resultList.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemBuilder: (context1, index) {
                      return Column(
                        children: [
                          if (index != 0) const CommonDivider(),
                          GestureDetector(
                            onTap: () {
                              homeController
                                  .updateBallotResultSelectedIndex(index);

                              if (index ==
                                      homeController
                                          .ballotResultSelectIndex.value &&
                                  resultList[index].isOpen == false) {
                                homeController.updateIsOpen(true, index);
                              } else if (index ==
                                      homeController
                                          .ballotResultSelectIndex.value &&
                                  resultList[index].isOpen == true) {
                                homeController.updateIsOpen(false, index);
                              }
                            },
                            child: Container(
                              color: AppColors.generalBG,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 16.w, vertical: 16.h),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      resultList[index].heading,
                                      style: AppTextStyle.bodyNormalBold
                                          .copyWith(fontSize: 16.sp),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  SvgPicture.asset(
                                      resultList[index].isOpen == true &&
                                              homeController
                                                      .ballotResultSelectIndex
                                                      .value ==
                                                  index
                                          ? AppAssets.angleUp
                                          : AppAssets.angleDown)
                                ],
                              ),
                            ),
                          ),
                          const CommonDivider(),
                          if (resultList[index].isOpen == true)
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Container(
                                    child: ListView.builder(
                                      itemCount:
                                          resultList[index].image.length > 1
                                              ? 1
                                              : resultList[index].image.length,
                                      shrinkWrap: true,
                                      padding: EdgeInsets.zero,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, cindex) {
                                        return Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                if (homeController
                                                    .showCompare.isFalse) {
                                                  Get.toNamed(
                                                      routeHomePoliticianProfile,
                                                      arguments: false);
                                                } else {
                                                  homeController
                                                      .updateBallotCompareIndexOne(
                                                          cindex);

                                                  if (homeController
                                                          .compareList.length <
                                                      2) {
                                                    homeController.compareList
                                                        .insert(
                                                            0,
                                                            resultList[index]
                                                                .heading);
                                                  } else {
                                                    homeController.compareList
                                                        .removeAt(0);
                                                    homeController.compareList
                                                        .insert(
                                                            0,
                                                            resultList[index]
                                                                .heading);
                                                  }
                                                }
                                              },
                                              child: CommonCandidateImage(
                                                  image: resultList[index]
                                                      .image[0]),
                                            ),
                                            if (homeController
                                                .showCompare.isTrue)
                                              Positioned(
                                                  right: 30.w,
                                                  top: 23.h,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      homeController
                                                          .updateBallotCompareIndexOne(
                                                              cindex);

                                                      if (homeController
                                                              .compareList
                                                              .length <
                                                          2) {
                                                        homeController
                                                            .compareList
                                                            .insert(
                                                                0,
                                                                resultList[
                                                                        index]
                                                                    .heading);
                                                      } else {
                                                        homeController
                                                            .compareList
                                                            .removeAt(0);
                                                        homeController
                                                            .compareList
                                                            .insert(
                                                                0,
                                                                resultList[
                                                                        index]
                                                                    .heading);
                                                      }
                                                    },
                                                    child: SvgPicture.asset(
                                                        cindex ==
                                                                homeController
                                                                    .ballotResultCompareIndexOne
                                                            ? AppAssets
                                                                .checkedRadio
                                                            : AppAssets
                                                                .unchecked),
                                                  )),
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                                const WidgetSpacer(
                                  width: 3,
                                ),
                                Expanded(
                                  child: Container(
                                    padding: EdgeInsets.only(bottom: 8.h),
                                    decoration: const BoxDecoration(
                                        border: Border(
                                            left: BorderSide(
                                                color:
                                                    AppColors.generalTertiary,
                                                width: 1))),
                                    child: ListView.builder(
                                      itemCount: resultList[index].image.length,
                                      shrinkWrap: true,
                                      padding: EdgeInsets.zero,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, dindex) {
                                        return Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                if (homeController
                                                    .showCompare.isFalse) {
                                                  Get.toNamed(
                                                      routeHomePoliticianProfile,
                                                      arguments: false);
                                                } else {
                                                  homeController
                                                      .updateBallotCompareIndexTwo(
                                                          dindex);
                                                  if (homeController
                                                          .compareList.length <
                                                      2) {
                                                    homeController.compareList
                                                        .insert(
                                                            1,
                                                            resultList[index]
                                                                .heading);
                                                  } else {
                                                    homeController.compareList
                                                        .removeAt(1);
                                                    homeController.compareList
                                                        .insert(
                                                            1,
                                                            resultList[index]
                                                                .heading);
                                                  }
                                                }
                                              },
                                              child: CommonCandidateImage(
                                                image: resultList[index]
                                                    .image[dindex],
                                                index: dindex,
                                              ),
                                            ),
                                            if (homeController
                                                .showCompare.isTrue)
                                              Positioned(
                                                  right: 30.w,
                                                  top: 23.h,
                                                  child: GestureDetector(
                                                    onTap: () {
                                                      homeController
                                                          .updateBallotCompareIndexTwo(
                                                              dindex);
                                                      if (homeController
                                                              .compareList
                                                              .length <
                                                          2) {
                                                        homeController
                                                            .compareList
                                                            .insert(
                                                                1,
                                                                resultList[
                                                                        index]
                                                                    .heading);
                                                      } else {
                                                        homeController
                                                            .compareList
                                                            .removeAt(1);
                                                        homeController
                                                            .compareList
                                                            .insert(
                                                                1,
                                                                resultList[
                                                                        index]
                                                                    .heading);
                                                      }
                                                    },
                                                    child: SvgPicture.asset(
                                                        dindex ==
                                                                homeController
                                                                    .ballotResultCompareIndexTwo
                                                            ? AppAssets
                                                                .checkedRadio
                                                            : AppAssets
                                                                .unchecked),
                                                  ))
                                          ],
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ),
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
                      padding:
                          EdgeInsets.symmetric(vertical: 8.h, horizontal: 12.w),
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
                        isActive: homeController.compareList.length == 2
                            ? true
                            : false,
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
      );
    });
  }
}
