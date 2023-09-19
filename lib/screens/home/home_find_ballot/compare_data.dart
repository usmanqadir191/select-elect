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
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home/component/ballow_result_text.dart';
import 'package:select_elect/screens/home/component/common_candidate_image.dart';
import 'package:select_elect/utils/extra_function.dart';

class CompareData extends StatelessWidget {
  const CompareData({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Column(
        children: [
          Container(
            decoration: BoxDecoration(color: AppColors.background, boxShadow: [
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
                  itemCount: homeController.findYourBallotListing?.length ?? 0,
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
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    (homeController
                                                .findYourBallotListing?[index]
                                                .googleTitles
                                                ?.isNotEmpty ??
                                            false)
                                        ? (homeController
                                                .findYourBallotListing?[index]
                                                .googleTitles?[0]
                                                .name ??
                                            (homeController
                                                    .findYourBallotListing?[
                                                        index]
                                                    .positionName ??
                                                ""))
                                        : (homeController
                                                .findYourBallotListing?[index]
                                                .positionName ??
                                            ""),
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
                                child: ListView.builder(
                                  itemCount: resultList[index].image.length > 1
                                      ? 1
                                      : resultList[index].image.length,
                                  shrinkWrap: true,
                                  padding: EdgeInsets.zero,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, cindex) {
                                    return Stack(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            if (homeController
                                                .showCompare.isFalse) {
                                              Get.put(PoliticianController(
                                                  isPrivateView: false.obs));
                                              Get.find<PoliticianController>()
                                                  .getPoliticianDetailRequest(
                                                      0);
                                              Get.put(PoliticianController(
                                                  isPrivateView: false.obs));
                                              Get.find<PoliticianController>()
                                                  .getPoliticianDetailRequest(
                                                      0);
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
                                              image:
                                                  resultList[index].image[0]),
                                        ),
                                        if (homeController.showCompare.isTrue)
                                          Positioned(
                                              right: 30.w,
                                              top: 23.h,
                                              child: GestureDetector(
                                                onTap: () {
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
                                                },
                                                child: SvgPicture.asset(cindex ==
                                                        homeController
                                                            .ballotResultCompareIndexOne
                                                    ? AppAssets.checkedRadio
                                                    : AppAssets.unchecked),
                                              )),
                                      ],
                                    );
                                  },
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
                                              color: AppColors.generalTertiary,
                                              width: 1))),
                                  child: ListView.builder(
                                    itemCount: homeController
                                            .findYourBallotListing?[index]
                                            .candidates
                                            ?.length ??
                                        0,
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
                                                Get.put(PoliticianController(
                                                    isPrivateView: false.obs));
                                                Get.find<PoliticianController>()
                                                        .currentPoliticianId
                                                        .value =
                                                    homeController
                                                        .findYourBallotListing![
                                                            index]
                                                        .candidates![dindex]
                                                        .politicianDetail!
                                                        .id!;
                                                Get.find<PoliticianController>()
                                                        .currentPageId
                                                        .value =
                                                    homeController
                                                        .findYourBallotListing![
                                                            index]
                                                        .candidates![dindex]
                                                        .politicianDetail!
                                                        .page!
                                                        .id!;
                                                Get.find<PoliticianController>()
                                                    .getPoliticianDetailRequest(
                                                        homeController
                                                            .findYourBallotListing![
                                                                index]
                                                            .candidates![dindex]
                                                            .politicianDetail!
                                                            .id!);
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
                                              image: homeController
                                                      .findYourBallotListing?[
                                                          index]
                                                      .candidates?[dindex]
                                                      .politicianDetail
                                                      ?.page
                                                      ?.profileImage ??
                                                  "",
                                              errorImage:
                                                  splitFullNameToFirstAndLastName(
                                                      homeController
                                                              .findYourBallotListing?[
                                                                  index]
                                                              .candidates?[
                                                                  dindex]
                                                              .politicianDetail
                                                              ?.page
                                                              ?.displayName ??
                                                          ""),
                                              name: homeController
                                                  .findYourBallotListing?[index]
                                                  .candidates?[dindex]
                                                  .politicianDetail
                                                  ?.page
                                                  ?.displayName,
                                              index: dindex,
                                            ),
                                          ),
                                          if (homeController.showCompare.isTrue)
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
                                                  },
                                                  child: SvgPicture.asset(dindex ==
                                                          homeController
                                                              .ballotResultCompareIndexTwo
                                                      ? AppAssets.checkedRadio
                                                      : AppAssets.unchecked),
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
      );
    });
  }
}
