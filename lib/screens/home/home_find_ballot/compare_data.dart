import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/home/component/common_candidate_image.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/utils/extra_function.dart';

class CompareData extends StatelessWidget {
  const CompareData({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Column(
        children: [
          // Container(
          //   decoration: BoxDecoration(color: AppColors.background, boxShadow: [
          //     BoxShadow(
          //       color: AppColors.primary700.withOpacity(0.04),
          //       blurRadius: 4,
          //       spreadRadius: 0,
          //       offset: const Offset(0, 4),
          //     )
          //   ]),
          //   child: const IntrinsicHeight(
          //     child: Row(
          //       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          //       children: [
          //         BallotResultText(text: AppTexts.incumbents),
          //         VerticalDivider(
          //           color: AppColors.generalTertiary,
          //           thickness: 1,
          //         ),
          //         BallotResultText(text: AppTexts.candidates),
          //       ],
          //     ),
          //   ),
          // ),
          Expanded(
            child: ListView.builder(
              itemCount: homeController.findYourBallotListing?.length ?? 0,
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.zero,
              itemBuilder: (context1, index) {
                return Column(
                  children: [
                    if (index != 0) const CommonDivider(),
                    GestureDetector(
                      onTap: () {
                        if (homeController
                                .findYourBallotListing?[index].isOpened ==
                            true) {
                          homeController
                              .findYourBallotListing?[index].isOpened = false;
                          homeController.update();
                        } else {
                          homeController
                              .findYourBallotListing?[index].isOpened = true;
                          homeController.update();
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
                                homeController.findYourBallotListing?[index]
                                        .positionName ??
                                    "",
                                style: AppTextStyle.bodyNormalBold
                                    .copyWith(fontSize: 16.sp),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            SvgPicture.asset(homeController
                                        .findYourBallotListing?[index]
                                        .isOpened ==
                                    true
                                ? AppAssets.angleUp
                                : AppAssets.angleDown)
                          ],
                        ),
                      ),
                    ),
                    const CommonDivider(),
                    if (homeController.findYourBallotListing?[index].isOpened ==
                        true)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Expanded(
                          //   child: ListView.builder(
                          //     itemCount: resultList[index].image.length > 1
                          //         ? 1
                          //         : resultList[index].image.length,
                          //     shrinkWrap: true,
                          //     padding: EdgeInsets.zero,
                          //     physics: const NeverScrollableScrollPhysics(),
                          //     itemBuilder: (context, cindex) {
                          //       return Stack(
                          //         children: [
                          //           GestureDetector(
                          //             onTap: () {
                          //               if (homeController
                          //                   .showCompare.isFalse) {
                          //                 Get.put(PoliticianController(
                          //                     isPrivateView: false.obs));
                          //                 Get.find<PoliticianController>()
                          //                     .getPoliticianDetailRequest(
                          //                         0);
                          //                 Get.put(PoliticianController(
                          //                     isPrivateView: false.obs));
                          //                 Get.find<PoliticianController>()
                          //                     .getPoliticianDetailRequest(
                          //                         0);
                          //                 Get.toNamed(
                          //                     routeHomePoliticianProfile,
                          //                     arguments: false);
                          //               } else {
                          //                 homeController
                          //                     .updateBallotCompareIndexOne(
                          //                         cindex);
                          //
                          //                 if (homeController
                          //                         .compareList.length <
                          //                     2) {
                          //                   homeController.compareList
                          //                       .insert(
                          //                           0,
                          //                           resultList[index]
                          //                               .heading);
                          //                 } else {
                          //                   homeController.compareList
                          //                       .removeAt(0);
                          //                   homeController.compareList
                          //                       .insert(
                          //                           0,
                          //                           resultList[index]
                          //                               .heading);
                          //                 }
                          //               }
                          //             },
                          //             child: CommonCandidateImage(
                          //                 image:
                          //                     resultList[index].image[0]),
                          //           ),
                          //           if (homeController.showCompare.isTrue)
                          //             Positioned(
                          //                 right: 30.w,
                          //                 top: 23.h,
                          //                 child: GestureDetector(
                          //                   onTap: () {
                          //                     homeController
                          //                         .updateBallotCompareIndexOne(
                          //                             cindex);
                          //
                          //                     if (homeController
                          //                             .compareList.length <
                          //                         2) {
                          //                       homeController.compareList
                          //                           .insert(
                          //                               0,
                          //                               resultList[index]
                          //                                   .heading);
                          //                     } else {
                          //                       homeController.compareList
                          //                           .removeAt(0);
                          //                       homeController.compareList
                          //                           .insert(
                          //                               0,
                          //                               resultList[index]
                          //                                   .heading);
                          //                     }
                          //                   },
                          //                   child: SvgPicture.asset(cindex ==
                          //                           homeController
                          //                               .ballotResultCompareIndexOne
                          //                       ? AppAssets.checkedRadio
                          //                       : AppAssets.unchecked),
                          //                 )),
                          //         ],
                          //       );
                          //     },
                          //   ),
                          // ),
                          // const WidgetSpacer(
                          //   width: 3,
                          // ),
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.only(bottom: 8.h),
                              decoration: const BoxDecoration(
                                  // border: Border(
                                  //     left: BorderSide(
                                  //         color: AppColors.generalTertiary,
                                  //         width: 1))
                                  ),
                              child: homeController
                                          .findYourBallotListing?[index]
                                          .candidates
                                          ?.isEmpty ??
                                      true
                                  ? Padding(
                                      padding: EdgeInsets.symmetric(
                                          vertical: 8.h, horizontal: 16.w),
                                      child: NoPoliticianExist(
                                          title: "No Candidates found",
                                          titleSize: 16.sp,
                                          subTitle:
                                              "No one announce candidacy against this position"),
                                    )
                                  : GridView.builder(
                                      gridDelegate:
                                          SliverGridDelegateWithMaxCrossAxisExtent(
                                        maxCrossAxisExtent: 240.w,
                                        crossAxisSpacing: 16.h,
                                        mainAxisSpacing: 16.h,
                                        childAspectRatio: 1 / 1.2,
                                      ),
                                      itemCount: homeController
                                              .findYourBallotListing?[index]
                                              .candidates
                                              ?.length ??
                                          0,
                                      shrinkWrap: true,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 16.w, vertical: 12.h),
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      itemBuilder: (context, dindex) {
                                        return Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                log("id: ${homeController.findYourBallotListing![index].candidates![dindex].politicianDetail!.createdBy}");
                                                if (homeController
                                                    .showCompare.isFalse) {
                                                  Get.put(PoliticianController(
                                                      isPrivateView: (homeController
                                                                  .findYourBallotListing![
                                                                      index]
                                                                  .candidates![
                                                                      dindex]
                                                                  .politicianDetail!
                                                                  .page!
                                                                  .createdBy !=
                                                              Get.find<
                                                                      UserController>()
                                                                  .userModel
                                                                  .value
                                                                  .id)
                                                          ? false.obs
                                                          : true.obs));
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
                                                  Get.find<
                                                          PoliticianController>()
                                                      .politicianDetail = null;
                                                  Get.find<PoliticianController>().getPoliticianDetailRequest(
                                                      homeController
                                                          .findYourBallotListing![
                                                              index]
                                                          .candidates![dindex]
                                                          .politicianDetail!
                                                          .id!,
                                                      isPrivate: homeController
                                                                  .findYourBallotListing![
                                                                      index]
                                                                  .candidates![
                                                                      dindex]
                                                                  .politicianDetail!
                                                                  .page
                                                                  ?.createdBy !=
                                                              Get.find<
                                                                      UserController>()
                                                                  .userModel
                                                                  .value
                                                                  .id
                                                          ? false
                                                          : true);
                                                  Get.toNamed(
                                                      routeHomePoliticianProfile,
                                                      arguments: (homeController
                                                                  .findYourBallotListing![
                                                                      index]
                                                                  .candidates![
                                                                      dindex]
                                                                  .politicianDetail!
                                                                  .page!
                                                                  .createdBy !=
                                                              Get.find<
                                                                      UserController>()
                                                                  .userModel
                                                                  .value
                                                                  .id)
                                                          ? false
                                                          : true);
                                                } else {
                                                  homeController.updateCompareList(
                                                      homeController
                                                          .findYourBallotListing![
                                                              index]
                                                          .candidates![dindex]);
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
                                                    .findYourBallotListing?[
                                                        index]
                                                    .candidates?[dindex]
                                                    .politicianDetail
                                                    ?.page
                                                    ?.displayName,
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
                                                      homeController.updateCompareList(
                                                          homeController
                                                              .findYourBallotListing![
                                                                  index]
                                                              .candidates![dindex]);
                                                    },
                                                    child: SvgPicture.asset(homeController
                                                            .compareList
                                                            .contains(homeController
                                                                .findYourBallotListing![
                                                                    index]
                                                                .candidates![dindex])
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
          )
        ],
      );
    });
  }
}
