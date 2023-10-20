import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/circle_border_box.dart';
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home/component/common_candidate_image.dart';
import 'package:select_elect/screens/home/component/table_row.dart';
import 'package:select_elect/utils/extra_function.dart';

class HomeBallotCompareResult extends StatelessWidget {
  const HomeBallotCompareResult({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
          title: AppTexts.compareResult,
          centerTitle: false,
          actions: [
            AppBarActionButton(
              onTap: () async {
                await shareIndent("SelectnElect", "SelectnElect");
              },
              svg: AppAssets.shareSVG,
            ),
            WidgetSpacer(
              width: 16.w,
            ),
          ],
        ),
        body: Column(
          children: [
            Container(
              decoration: BoxDecoration(color: AppColors.white, boxShadow: [
                BoxShadow(
                    color: AppColors.primary.withOpacity(0.04),
                    spreadRadius: 0,
                    blurRadius: 4,
                    offset: const Offset(0, 4))
              ]),
              child: Center(
                child: Padding(
                  padding: EdgeInsets.only(left: 8.w, right: 8.w, bottom: 8.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Get.put(PoliticianController(
                                isPrivateView:
                                    homeController.compareResult.first.id! !=
                                            Get.find<UserController>()
                                                .userModel
                                                .value
                                                .id
                                        ? false.obs
                                        : true.obs));
                            Get.find<PoliticianController>()
                                .currentPoliticianId
                                .value = homeController.compareResult.first.id!;
                            Get.find<PoliticianController>()
                                    .currentPageId
                                    .value =
                                homeController.compareResult.first.page!.id!;
                            Get.find<PoliticianController>().politicianDetail =
                                null;
                            Get.find<PoliticianController>()
                                .getPoliticianDetailRequest(
                              homeController.compareResult.first.id!,
                              isPrivate:
                                  homeController.compareResult.first.id! !=
                                          Get.find<UserController>()
                                              .userModel
                                              .value
                                              .id
                                      ? false
                                      : true,
                            );
                            Get.toNamed(
                              routeHomePoliticianProfile,
                              arguments:
                                  homeController.compareResult.first.id! !=
                                          Get.find<UserController>()
                                              .userModel
                                              .value
                                              .id
                                      ? false
                                      : true,
                            );
                          },
                          child: Column(
                            children: [
                              CommonCandidateImage(
                                image: homeController.compareResult.first.page
                                        ?.profileImage ??
                                    "",
                                errorImage: splitFullNameToFirstAndLastName(
                                    homeController.compareResult.first.page
                                            ?.displayName ??
                                        ""),
                                width: 100.h,
                                height: 120.h,
                                alignment: Alignment.center,
                                errorImageFontSize: 30.sp,
                                showName: false,
                                border: Border.all(
                                    color: AppColors.primary, width: 2),
                              ),
                              WidgetSpacer(
                                height: 8.h,
                              ),
                              Text(
                                homeController.compareResult.first.page
                                        ?.displayName ??
                                    "",
                                style: AppTextStyle.bodySmallBold
                                    .copyWith(fontSize: 15.sp),
                              ),
                              if (homeController.compareResult.isNotEmpty &&
                                  homeController.compareResult.first
                                          .candidacyDetails !=
                                      null)
                                Column(
                                  children: [
                                    WidgetSpacer(
                                      height: 8.h,
                                    ),
                                    Text(
                                      homeController
                                              .compareResult
                                              .first
                                              .candidacyDetails
                                              ?.position
                                              ?.name ??
                                          "",
                                      style: AppTextStyle.bodyNormalRegular
                                          .copyWith(fontSize: 14.sp),
                                      textAlign: TextAlign.center,
                                    )
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                      SvgPicture.asset(AppAssets.dividerSvg),
                      Expanded(
                        child: GestureDetector(
                          onTap: () {
                            Get.put(PoliticianController(
                                isPrivateView:
                                    homeController.compareResult.last.id! !=
                                            Get.find<UserController>()
                                                .userModel
                                                .value
                                                .id
                                        ? false.obs
                                        : true.obs));
                            Get.find<PoliticianController>().politicianDetail =
                                null;
                            Get.find<PoliticianController>().update();
                            Get.find<PoliticianController>()
                                .currentPoliticianId
                                .value = homeController.compareResult.last.id!;
                            Get.find<PoliticianController>()
                                    .currentPageId
                                    .value =
                                homeController.compareResult.last.page!.id!;
                            Get.find<PoliticianController>().politicianDetail =
                                null;
                            Get.find<PoliticianController>()
                                .getPoliticianDetailRequest(
                                    homeController.compareResult.last.id!,
                                    isPrivate: homeController
                                                .compareResult.first.id! !=
                                            Get.find<UserController>()
                                                .userModel
                                                .value
                                                .id
                                        ? false
                                        : true);
                            Get.toNamed(routeHomePoliticianProfile,
                                arguments:
                                    homeController.compareResult.last.id! !=
                                            Get.find<UserController>()
                                                .userModel
                                                .value
                                                .id
                                        ? false
                                        : true);
                          },
                          child: Column(
                            children: [
                              CommonCandidateImage(
                                image: homeController.compareResult.last.page
                                        ?.profileImage ??
                                    "",
                                errorImage: splitFullNameToFirstAndLastName(
                                    homeController.compareResult.last.page
                                            ?.displayName ??
                                        ""),
                                width: 100.h,
                                height: 120.h,
                                alignment: Alignment.center,
                                errorImageFontSize: 30.sp,
                                showName: false,
                                border: Border.all(
                                    color: AppColors.secondary, width: 2),
                              ),
                              WidgetSpacer(
                                height: 8.h,
                              ),
                              Text(
                                homeController
                                        .compareResult.last.page?.displayName ??
                                    "",
                                style: AppTextStyle.bodySmallBold
                                    .copyWith(fontSize: 15.sp),
                              ),
                              if (homeController.compareResult.length > 1 &&
                                  homeController.compareResult.last
                                          .candidacyDetails !=
                                      null)
                                Column(
                                  children: [
                                    WidgetSpacer(
                                      height: 8.h,
                                    ),
                                    Text(
                                      homeController
                                              .compareResult
                                              .last
                                              .candidacyDetails
                                              ?.position
                                              ?.name ??
                                          "",
                                      style: AppTextStyle.bodyNormalRegular
                                          .copyWith(fontSize: 14.sp),
                                      textAlign: TextAlign.center,
                                    )
                                  ],
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            WidgetSpacer(
              height: 4.h,
            ),
            Expanded(
              child: ListView(
                shrinkWrap: true,
                children: [
                  CommonExpandable(
                      onExpand: () {
                        homeController.comparePoliticianDetailCo.value =
                            !homeController.comparePoliticianDetailCo.value;
                        homeController.update();
                      },
                      showBorder:
                          homeController.comparePoliticianDetailCo.isTrue
                              ? false
                              : true,
                      heading: AppTexts.details,
                      svgImg: homeController.comparePoliticianDetailCo.isTrue
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: homeController
                              .comparePoliticianDetailCo.isTrue
                          ? Table(
                              border: TableBorder.all(
                                  color: AppColors.generalTertiary, width: 1),
                              children: [
                                TableRow(children: [
                                  TableRowTile(
                                      value: homeController
                                              .getCurrentPosition(homeController
                                                      .compareResult
                                                      .first
                                                      .politicalExperiences ??
                                                  [])
                                              ?.position
                                              ?.positionName ??
                                          AppTexts.notAvailable,
                                      heading: "Current Position"),
                                  TableRowTile(
                                      value: homeController
                                              .getCurrentPosition(homeController
                                                      .compareResult
                                                      .last
                                                      .politicalExperiences ??
                                                  [])
                                              ?.position
                                              ?.positionName ??
                                          AppTexts.notAvailable,
                                      heading: "Current Position"),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                      value: (homeController
                                                      .compareResult
                                                      .first
                                                      .candidacyDetails
                                                      ?.partyAffiliationId !=
                                                  null &&
                                              homeController
                                                      .compareResult
                                                      .first
                                                      .candidacyDetails
                                                      ?.partyAffiliationId
                                                      .toString() !=
                                                  "0")
                                          ? Get.find<AppConfigController>()
                                              .getPartyNameFromId(homeController
                                                  .compareResult
                                                  .first
                                                  .candidacyDetails!
                                                  .partyAffiliationId!)
                                          : AppTexts.notAvailable,
                                      heading: "Party"),
                                  TableRowTile(
                                      value: (homeController
                                                      .compareResult
                                                      .last
                                                      .candidacyDetails
                                                      ?.partyAffiliationId !=
                                                  null &&
                                              homeController
                                                      .compareResult
                                                      .last
                                                      .candidacyDetails
                                                      ?.partyAffiliationId
                                                      .toString() !=
                                                  "0")
                                          ? Get.find<AppConfigController>()
                                              .getPartyNameFromId(homeController
                                                  .compareResult
                                                  .last
                                                  .candidacyDetails!
                                                  .partyAffiliationId!)
                                          : AppTexts.notAvailable,
                                      heading: "Party"),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                      value: Get.find<AppConfigController>()
                                          .getStateNameFromId(homeController
                                                      .compareResult
                                                      .first
                                                      .candidacyDetails
                                                      ?.stateId !=
                                                  null
                                              ? homeController
                                                  .compareResult
                                                  .first
                                                  .candidacyDetails!
                                                  .stateId!
                                              : 0),
                                      heading: AppTexts.state),
                                  TableRowTile(
                                      value: Get.find<AppConfigController>()
                                          .getStateNameFromId(homeController
                                                      .compareResult
                                                      .last
                                                      .candidacyDetails
                                                      ?.stateId !=
                                                  null
                                              ? homeController
                                                  .compareResult
                                                  .last
                                                  .candidacyDetails!
                                                  .stateId!
                                              : 0),
                                      heading: AppTexts.state),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value:
                                        "${homeController.compareResult.first.page?.followersCount ?? 0}",
                                    heading: AppTexts.follower,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                  TableRowTile(
                                    value:
                                        "${homeController.compareResult.last.page?.followersCount ?? 0}",
                                    heading: AppTexts.follower,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                ]),
                                // TableRow(children: [
                                //   TableRowTile(
                                //     value: "145k",
                                //     heading: AppTexts.follower,
                                //     style: AppTextStyle.bodySmallBold,
                                //   ),
                                //   TableRowTile(
                                //     value: "145k",
                                //     heading: AppTexts.follower,
                                //     style: AppTextStyle.bodySmallBold,
                                //   ),
                                // ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value:
                                        "${homeController.compareResult.first.page?.endorsementsCount ?? 0}",
                                    heading: AppTexts.endorsements,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                  TableRowTile(
                                    value:
                                        "${homeController.compareResult.last.page?.endorsementsCount ?? 0}",
                                    heading: AppTexts.endorsements,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value:
                                        "${homeController.compareResult.first.page?.likesCount ?? 0}",
                                    heading: AppTexts.likes,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                  TableRowTile(
                                    value:
                                        "${homeController.compareResult.last.page?.likesCount ?? 0}",
                                    heading: AppTexts.likes,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value:
                                        "${homeController.compareResult.first.page?.volunteersCount ?? 0}",
                                    heading: AppTexts.volunteers,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                  TableRowTile(
                                    value:
                                        "${homeController.compareResult.last.page?.volunteersCount ?? 0}",
                                    heading: AppTexts.volunteers,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value:
                                        "${homeController.compareResult.first.page?.about ?? AppTexts.notAvailable}",
                                    heading: AppTexts.about,
                                  ),
                                  TableRowTile(
                                    value:
                                        "${homeController.compareResult.last.page?.about ?? AppTexts.notAvailable}",
                                    heading: AppTexts.about,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: (homeController.compareResult.first
                                                .page?.email?.isNotEmpty ??
                                            false)
                                        ? ((homeController
                                                    .compareResult
                                                    .first
                                                    .page
                                                    ?.email![0]
                                                    .isNotEmpty ??
                                                false)
                                            ? homeController.compareResult.first
                                                .page?.email![0]
                                            : AppTexts.notAvailable)
                                        : AppTexts.notAvailable,
                                    heading: AppTexts.email,
                                  ),
                                  TableRowTile(
                                    value: (homeController.compareResult.last
                                                .page?.email?.isNotEmpty ??
                                            false)
                                        ? ((homeController
                                                    .compareResult
                                                    .last
                                                    .page
                                                    ?.email![0]
                                                    .isNotEmpty ??
                                                false)
                                            ? homeController.compareResult.last
                                                .page?.email![0]
                                            : AppTexts.notAvailable)
                                        : AppTexts.notAvailable,
                                    heading: AppTexts.email,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: homeController
                                            .compareResult.first.dob ??
                                        AppTexts.notAvailable,
                                    heading: "Date of Birth",
                                  ),
                                  TableRowTile(
                                    value:
                                        homeController.compareResult.last.dob ??
                                            AppTexts.notAvailable,
                                    heading: "Date of Birth",
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: homeController.compareResult.first
                                            .page?.address ??
                                        AppTexts.notAvailable,
                                    heading: "Location",
                                  ),
                                  TableRowTile(
                                    value: homeController
                                            .compareResult.last.page?.address ??
                                        AppTexts.notAvailable,
                                    heading: "Location",
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: homeController
                                            .compareResult.first.gender ??
                                        AppTexts.notAvailable,
                                    heading: "Gender",
                                  ),
                                  TableRowTile(
                                    value: homeController
                                            .compareResult.last.gender ??
                                        AppTexts.notAvailable,
                                    heading: AppTexts.gender,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: homeController.compareResult.first
                                            .page?.websiteLink ??
                                        AppTexts.notAvailable,
                                    heading: AppTexts.website,
                                  ),
                                  TableRowTile(
                                    value: homeController.compareResult.last
                                            .page?.websiteLink ??
                                        AppTexts.notAvailable,
                                    heading: AppTexts.website,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    valueWidget: Container(
                                      margin: EdgeInsets.only(top: 2.h),
                                      child: Row(
                                        children: [
                                          if (homeController.compareResult.first
                                                  .page?.facebookLink !=
                                              null)
                                            GestureDetector(
                                              onTap: () {
                                                functionToLaunchURL(
                                                    homeController
                                                        .compareResult
                                                        .first
                                                        .page!
                                                        .facebookLink!);
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 2.0),
                                                child: CircleBorderedBox(
                                                    child: SvgPicture.asset(
                                                  AppAssets.facebookSvg,
                                                  height: 14.w,
                                                  width: 14.w,
                                                )),
                                              ),
                                            ),
                                          if (homeController.compareResult.first
                                                  .page?.twitterLink !=
                                              null)
                                            GestureDetector(
                                              onTap: () {
                                                functionToLaunchURL(
                                                    homeController
                                                        .compareResult
                                                        .first
                                                        .page!
                                                        .twitterLink!);
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 2.0),
                                                child: CircleBorderedBox(
                                                    child: SvgPicture.asset(
                                                  AppAssets.twitterSvg,
                                                  height: 14.w,
                                                  width: 14.w,
                                                )),
                                              ),
                                            ),
                                          if (homeController.compareResult.first
                                                  .page?.youtubeLink !=
                                              null)
                                            GestureDetector(
                                              onTap: () {
                                                functionToLaunchURL(
                                                    homeController
                                                        .compareResult
                                                        .first
                                                        .page!
                                                        .youtubeLink!);
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 2.0),
                                                child: CircleBorderedBox(
                                                    child: SvgPicture.asset(
                                                  AppAssets.youtubeSvG,
                                                  height: 14.h,
                                                  width: 14.h,
                                                )),
                                              ),
                                            ),
                                          if (homeController.compareResult.first
                                                  .page?.linkedInLink !=
                                              null)
                                            Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 2.0),
                                              child: GestureDetector(
                                                onTap: () {
                                                  functionToLaunchURL(
                                                      homeController
                                                          .compareResult
                                                          .first
                                                          .page!
                                                          .linkedInLink!);
                                                },
                                                child: CircleBorderedBox(
                                                    child: SvgPicture.asset(
                                                  AppAssets.linkedIcon,
                                                  height: 14.h,
                                                  width: 14.h,
                                                )),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    heading: AppTexts.socialMedia,
                                  ),
                                  TableRowTile(
                                    valueWidget: Container(
                                      margin: EdgeInsets.only(top: 2.h),
                                      child: Row(
                                        children: [
                                          if (homeController.compareResult.last
                                                  .page?.facebookLink !=
                                              null)
                                            GestureDetector(
                                              onTap: () {
                                                functionToLaunchURL(
                                                    homeController
                                                        .compareResult
                                                        .last
                                                        .page!
                                                        .facebookLink!);
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 2.0),
                                                child: CircleBorderedBox(
                                                    child: SvgPicture.asset(
                                                  AppAssets.facebookSvg,
                                                  height: 14.w,
                                                  width: 14.w,
                                                )),
                                              ),
                                            ),
                                          if (homeController.compareResult.last
                                                  .page?.twitterLink !=
                                              null)
                                            GestureDetector(
                                              onTap: () {
                                                functionToLaunchURL(
                                                    homeController
                                                        .compareResult
                                                        .last
                                                        .page!
                                                        .twitterLink!);
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 2.0),
                                                child: CircleBorderedBox(
                                                    child: SvgPicture.asset(
                                                  AppAssets.twitterSvg,
                                                  height: 14.w,
                                                  width: 14.w,
                                                )),
                                              ),
                                            ),
                                          if (homeController.compareResult.last
                                                  .page?.youtubeLink !=
                                              null)
                                            GestureDetector(
                                              onTap: () {
                                                functionToLaunchURL(
                                                    homeController
                                                        .compareResult
                                                        .last
                                                        .page!
                                                        .youtubeLink!);
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 2.0),
                                                child: CircleBorderedBox(
                                                    child: SvgPicture.asset(
                                                  AppAssets.youtubeSvG,
                                                  height: 14.h,
                                                  width: 14.h,
                                                )),
                                              ),
                                            ),
                                          if (homeController.compareResult.last
                                                  .page?.linkedInLink !=
                                              null)
                                            GestureDetector(
                                              onTap: () {
                                                functionToLaunchURL(
                                                    homeController
                                                        .compareResult
                                                        .last
                                                        .page!
                                                        .linkedInLink!);
                                              },
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 2.0),
                                                child: CircleBorderedBox(
                                                    child: SvgPicture.asset(
                                                  AppAssets.linkedIcon,
                                                  height: 14.h,
                                                  width: 14.h,
                                                )),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                    heading: AppTexts.socialMedia,
                                  ),
                                ]),
                              ],
                            )
                          : const SizedBox()),
                  CommonExpandable(
                      onExpand: () {
                        homeController.positionOnIssueCo.value =
                            !homeController.positionOnIssueCo.value;
                        homeController.update();
                      },
                      showBorder: homeController.positionOnIssueCo.isTrue
                          ? false
                          : true,
                      heading: AppTexts.positionOnIssues,
                      svgImg: homeController.positionOnIssueCo.isTrue
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: homeController.positionOnIssueCo.isTrue
                          ? Table(
                              border: TableBorder.all(
                                  color: AppColors.generalTertiary, width: 1),
                              children: const [
                                TableRow(children: [
                                  TableRowTile(
                                      value: "lorem ipsum sit amet dolor ",
                                      heading: "Economy"),
                                  TableRowTile(
                                      value:
                                          "lorem ipsum sit amet dolor and is a dummy text masma ",
                                      heading: "Economy"),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                      value: AppTexts.notAvailable,
                                      heading: "Gun Regulation"),
                                  TableRowTile(
                                      value: AppTexts.notAvailable,
                                      heading: "Gun Regulation"),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                      value: AppTexts.notAvailable,
                                      heading: "Healthcare"),
                                  TableRowTile(
                                      value: AppTexts.notAvailable,
                                      heading: "Healthcare"),
                                ]),
                              ],
                            )
                          : const SizedBox()),
                  CommonExpandable(
                      onExpand: () {
                        homeController.politicalExperienceCo.value =
                            !homeController.politicalExperienceCo.value;
                        homeController.update();
                      },
                      showBorder: homeController.politicalExperienceCo.isTrue
                          ? false
                          : true,
                      heading: AppTexts.politicalExperience,
                      svgImg: homeController.politicalExperienceCo.isTrue
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: homeController.politicalExperienceCo.isTrue
                          ? Table(
                              border: TableBorder.all(
                                  color: AppColors.generalTertiary, width: 1),
                              children: homeController.politicalExperiences(),
                              // [

                              // TableRow(children: [
                              //   TableRowTile(
                              //       showBadge: true,
                              //       badgeColor: AppColors.stateWarning500,
                              //       badgeText: "Running",
                              //       value: "President of the United States ",
                              //       heading: "2024"),
                              //   TableRowTile(value: "N/A ", heading: "2024"),
                              // ]),
                              // TableRow(children: [
                              //   TableRowTile(
                              //       value: "President of the United States",
                              //       heading: "2020"),
                              //   TableRowTile(
                              //       showBadge: true,
                              //       value: "President of the United States",
                              //       heading: "2020"),
                              // ]),
                              // TableRow(children: [
                              //   TableRowTile(
                              //       showBadge: true,
                              //       value:
                              //           "Vice President of the United States",
                              //       heading: "2016"),
                              //   TableRowTile(
                              //       showBadge: true,
                              //       value:
                              //           "Vice President of the United States",
                              //       heading: "2016"),
                              // ]),
                              // ],
                            )
                          : const SizedBox()),
                  CommonExpandable(
                      showBorder:
                          homeController.isPositionOPen.isTrue ? false : true,
                      onExpand: () {
                        homeController.isPositionOPen.value =
                            !homeController.isPositionOPen.value;
                        homeController.update();
                      },
                      heading: AppTexts.professionalExperience,
                      svgImg: homeController.isPositionOPen.isTrue
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: homeController.isPositionOPen.isTrue
                          ? Table(
                              border: TableBorder.all(
                                  color: AppColors.generalTertiary, width: 1),
                              children:
                                  homeController.professionalExperiences(),
                              // [
                              //   TableRow(children: [
                              //     TableRowTile(
                              //         valueWidget: Column(
                              //           children: [
                              //             Text(
                              //               "Lawyer – Lawrence Firm LLC",
                              //               style: AppTextStyle.bodySmallBold,
                              //             ),
                              //             const GeneralExpandableText(
                              //               max: 0.5,
                              //               text:
                              //                   "lorem ipsum sit amet dolor and is a dummy text masma lorem ipsum sit amet dolor and is a dummy text masma",
                              //               collapseTextName: " read less",
                              //               expandTextName: " read more",
                              //             ),
                              //           ],
                              //         ),
                              //         heading: "2018 – 2020",
                              //         style: AppTextStyle.bodyNormalRegular
                              //             .copyWith(
                              //           fontSize: 14.sp,
                              //         )),
                              //     TableRowTile(
                              //       valueWidget: Column(
                              //         children: [
                              //           Text(
                              //             "Lawyer – Lawrence Firm LLC",
                              //             style: AppTextStyle.bodySmallBold,
                              //           ),
                              //           const GeneralExpandableText(
                              //             max: 0.5,
                              //             text:
                              //                 "lorem ipsum sit amet dolor and is a dummy text masma lorem ipsum sit amet dolor and is a dummy text masma",
                              //             collapseTextName: " read less",
                              //             expandTextName: " read more",
                              //           ),
                              //         ],
                              //       ),
                              //       heading: "2018 – 2020",
                              //       style:
                              //           AppTextStyle.bodyNormalRegular.copyWith(
                              //         fontSize: 14.sp,
                              //       ),
                              //     ),
                              //   ]),
                              //   TableRow(children: [
                              //     TableRowTile(
                              //       value: "Lawyer – Lawrence Firm LLC",
                              //       heading: "2014 – 2016",
                              //       style: AppTextStyle.bodySmallBold,
                              //     ),
                              //     TableRowTile(
                              //         value: "",
                              //         heading: "",
                              //         style: AppTextStyle.bodyNormalRegular
                              //             .copyWith(
                              //           fontSize: 14.sp,
                              //         )),
                              //   ]),
                              // ],
                            )
                          : const SizedBox()),
                  CommonExpandable(
                      showBorder:
                          homeController.volunteerWorkCo.isTrue ? false : true,
                      onExpand: () {
                        homeController.volunteerWorkCo.value =
                            !homeController.volunteerWorkCo.value;
                        homeController.update();
                      },
                      heading: AppTexts.volunteerWork,
                      svgImg: homeController.volunteerWorkCo.isTrue
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: homeController.volunteerWorkCo.isTrue
                          ? Table(
                              border: TableBorder.all(
                                  color: AppColors.generalTertiary, width: 1),
                              children: homeController.volunteerExperiences(),
                            )
                          : const SizedBox()),
                  CommonExpandable(
                      onExpand: () {
                        homeController.educationCo.value =
                            !homeController.educationCo.value;
                        homeController.update();
                      },
                      showBorder:
                          homeController.educationCo.isTrue ? false : true,
                      heading: AppTexts.education,
                      svgImg: homeController.educationCo.isTrue
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: homeController.educationCo.isTrue
                          ? ListView.builder(
                              itemCount: (homeController.compareResult.first
                                              .educations?.length ??
                                          0) >
                                      (homeController.compareResult.last
                                              .educations?.length ??
                                          0)
                                  ? homeController.compareResult.first
                                          .educations?.length ??
                                      0
                                  : homeController.compareResult.last.educations
                                          ?.length ??
                                      0,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Table(
                                  border: TableBorder.all(
                                      color: AppColors.generalTertiary,
                                      width: 1),
                                  children: [
                                    TableRow(children: [
                                      TableRowTile(
                                          value: (homeController
                                                          .compareResult
                                                          .first
                                                          .educations
                                                          ?.length ??
                                                      0) >
                                                  index
                                              ? ("${homeController.compareResult.first.educations?[index].degreeTitle ?? ""} - ${homeController.compareResult.first.educations?[index].schoolOrInstitute ?? ""}")
                                              : AppTexts.notAvailable,
                                          style: AppTextStyle.bodySmallBold,
                                          heading: (homeController
                                                          .compareResult
                                                          .first
                                                          .educations
                                                          ?.length ??
                                                      0) >
                                                  index
                                              ? "${homeController.compareResult.first.educations?[index].startYear ?? ""} – ${(homeController.compareResult.first.educations?[index].endYear ?? "")}"
                                              : "${(homeController.compareResult.last.educations?[index].startYear ?? "")} – ${(homeController.compareResult.last.educations?[index].endYear ?? "")}"),
                                      TableRowTile(
                                          value: (homeController
                                                          .compareResult
                                                          .last
                                                          .educations
                                                          ?.length ??
                                                      0) >
                                                  index
                                              ? ("${homeController.compareResult.last.educations?[index].degreeTitle ?? ""} - ${homeController.compareResult.last.educations?[index].schoolOrInstitute ?? ""}")
                                              : AppTexts.notAvailable,
                                          style: AppTextStyle.bodySmallBold,
                                          heading: (homeController
                                                          .compareResult
                                                          .last
                                                          .educations
                                                          ?.length ??
                                                      0) >
                                                  index
                                              ? "${(homeController.compareResult.last.educations?[index].startYear ?? "")} – ${(homeController.compareResult.last.educations?[index].endYear ?? "")}"
                                              : "${(homeController.compareResult.first.educations?.length ?? 0) > index ? (homeController.compareResult.first.educations?[index].startYear ?? "") : ""} – ${(homeController.compareResult.first.educations?[index].endYear ?? "")}"),
                                    ]),
                                  ],
                                );
                              })
                          : const SizedBox()),
                  WidgetSpacer(
                    height: 50.h,
                  ),
                ],
              ),
            )
          ],
        ),
      );
    });
  }
}
