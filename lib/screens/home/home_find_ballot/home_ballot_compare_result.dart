import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/circle_border_box.dart';
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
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
                      Column(
                        children: [
                          CommonCandidateImage(
                            image: AppAssets.candidate,
                            width: 100.h,
                            height: 120.h,
                            showName: false,
                            border: Border.all(color: AppColors.primary, width: 2),
                          ),
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          Text(
                            "Joseph R. Biden",
                            style: AppTextStyle.bodySmallBold.copyWith(fontSize: 14.sp),
                          )
                        ],
                      ),
                      SvgPicture.asset(AppAssets.dividerSvg),
                      Column(
                        children: [
                          CommonCandidateImage(
                            image: AppAssets.candidate1,
                            width: 100.h,
                            height: 120.h,
                            showName: false,
                            border: Border.all(color: AppColors.secondary, width: 2),
                          ),
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          Text(
                            "Donald J.Trump",
                            style: AppTextStyle.bodySmallBold.copyWith(fontSize: 14.sp),
                          )
                        ],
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
                          homeController.comparePoliticianDetailCo.isTrue ? false : true,
                      heading: AppTexts.details,
                      svgImg: homeController.comparePoliticianDetailCo.isTrue
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: homeController.comparePoliticianDetailCo.isTrue
                          ? Table(
                              border: TableBorder.all(
                                  color: AppColors.generalTertiary, width: 1),
                              children: [
                                const TableRow(children: [
                                  TableRowTile(
                                      value: "President of the United States",
                                      heading: "Current Position"),
                                  TableRowTile(value: "N/A", heading: "Current Position"),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(value: "Democrats", heading: "Party"),
                                  TableRowTile(value: "Republican", heading: "Party"),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(value: "Pennsylvania", heading: "State"),
                                  TableRowTile(value: "New York", heading: "State"),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: "145k",
                                    heading: AppTexts.follower,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                  TableRowTile(
                                    value: "145k",
                                    heading: AppTexts.follower,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: "145k",
                                    heading: AppTexts.follower,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                  TableRowTile(
                                    value: "145k",
                                    heading: AppTexts.follower,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: "145k",
                                    heading: AppTexts.endorsements,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                  TableRowTile(
                                    value: "145k",
                                    heading: AppTexts.endorsements,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: "145k",
                                    heading: AppTexts.likes,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                  TableRowTile(
                                    value: "145k",
                                    heading: AppTexts.likes,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: "145k",
                                    heading: AppTexts.volunteers,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                  TableRowTile(
                                    value: "145k",
                                    heading: AppTexts.volunteers,
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(
                                    value:
                                        "lorem ipsum sit amet dolor and is a dummy text masma ",
                                    heading: AppTexts.about,
                                  ),
                                  TableRowTile(
                                    value:
                                        "lorem ipsum sit amet dolor and is a dummy text masma ",
                                    heading: AppTexts.about,
                                  ),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(
                                    value: " joseph-r-biden@selectnelect.com",
                                    heading: AppTexts.email,
                                  ),
                                  TableRowTile(
                                    value: "joseph-r-biden@selectnelect.com",
                                    heading: AppTexts.email,
                                  ),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(
                                    value: " Nov 20, 1942",
                                    heading: "Date of Birth",
                                  ),
                                  TableRowTile(
                                    value: "jNov 20, 1942",
                                    heading: "Date of Birth",
                                  ),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(
                                    value:
                                        " 1600 Pennsylvania Avenue, Northwest, Washington, 20500",
                                    heading: "Location",
                                  ),
                                  TableRowTile(
                                    value:
                                        "1600 Pennsylvania Avenue, Northwest, Washington, 20500",
                                    heading: "Location",
                                  ),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(
                                    value: "Male",
                                    heading: "Gender",
                                  ),
                                  TableRowTile(
                                    value: "Male",
                                    heading: "Gender",
                                  ),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(
                                    value: "www.whitehouse.gov",
                                    heading: "Website",
                                  ),
                                  TableRowTile(
                                    value: "www.whitehouse.gov",
                                    heading: "Website",
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    valueWidget: Container(
                                      margin: EdgeInsets.only(top: 2.h),
                                      child: Row(
                                        children: [
                                          CircleBorderedBox(
                                              child: SvgPicture.asset(
                                            AppAssets.facebookSvg,
                                            height: 20.w,
                                            width: 20.w,
                                          )),
                                          CircleBorderedBox(
                                              child: SvgPicture.asset(
                                            AppAssets.twitterSvg,
                                            height: 20.w,
                                            width: 20.w,
                                          )),
                                          CircleBorderedBox(
                                              child: SvgPicture.asset(
                                            AppAssets.facebookSvg,
                                            height: 20.h,
                                            width: 20.h,
                                          )),
                                        ],
                                      ),
                                    ),
                                    heading: "Social Media",
                                  ),
                                  TableRowTile(
                                    valueWidget: Container(
                                      margin: EdgeInsets.only(top: 2.h),
                                      child: Row(
                                        children: [
                                          CircleBorderedBox(
                                              child: SvgPicture.asset(
                                            AppAssets.facebookSvg,
                                            height: 20.w,
                                            width: 20.w,
                                          )),
                                          CircleBorderedBox(
                                              child: SvgPicture.asset(
                                            AppAssets.twitterSvg,
                                            height: 20.w,
                                            width: 20.w,
                                          )),
                                          CircleBorderedBox(
                                              child: SvgPicture.asset(
                                            AppAssets.facebookSvg,
                                            height: 20.h,
                                            width: 20.h,
                                          )),
                                        ],
                                      ),
                                    ),
                                    heading: "Social Media",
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
                      showBorder: homeController.positionOnIssueCo.isTrue ? false : true,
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
                                  TableRowTile(value: "N/A", heading: "Gun Regulation"),
                                  TableRowTile(value: "N/A", heading: "Gun Regulation"),
                                ]),
                                TableRow(children: [
                                  TableRowTile(value: "N/A", heading: "Healthcare"),
                                  TableRowTile(value: "N/A", heading: "Healthcare"),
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
                      showBorder:
                          homeController.politicalExperienceCo.isTrue ? false : true,
                      heading: AppTexts.politicalExperience,
                      svgImg: homeController.politicalExperienceCo.isTrue
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: homeController.politicalExperienceCo.isTrue
                          ? Table(
                              border: TableBorder.all(
                                  color: AppColors.generalTertiary, width: 1),
                              children: const [
                                TableRow(children: [
                                  TableRowTile(
                                      showBadge: true,
                                      badgeColor: AppColors.stateWarning500,
                                      badgeText: "Running",
                                      value: "President of the United States ",
                                      heading: "2024"),
                                  TableRowTile(value: "N/A ", heading: "2024"),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                      value: "President of the United States",
                                      heading: "2020"),
                                  TableRowTile(
                                      showBadge: true,
                                      value: "President of the United States",
                                      heading: "2020"),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                      showBadge: true,
                                      value: "Vice President of the United States",
                                      heading: "2016"),
                                  TableRowTile(
                                      showBadge: true,
                                      value: "Vice President of the United States",
                                      heading: "2016"),
                                ]),
                              ],
                            )
                          : const SizedBox()),
                  CommonExpandable(
                      showBorder: homeController.isPositionOPen.isTrue ? false : true,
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
                              children: [
                                TableRow(children: [
                                  TableRowTile(
                                      valueWidget: Column(
                                        children: [
                                          Text(
                                            "Lawyer – Lawrence Firm LLC",
                                            style: AppTextStyle.bodySmallBold,
                                          ),
                                          const GeneralExpandableText(
                                            max: 0.5,
                                            text:
                                                "lorem ipsum sit amet dolor and is a dummy text masma lorem ipsum sit amet dolor and is a dummy text masma",
                                            collapseTextName: " read less",
                                            expandTextName: " read more",
                                          ),
                                        ],
                                      ),
                                      heading: "2018 – 2020",
                                      style: AppTextStyle.bodyNormalRegular.copyWith(
                                        fontSize: 14.sp,
                                      )),
                                  TableRowTile(
                                    valueWidget: Column(
                                      children: [
                                        Text(
                                          "Lawyer – Lawrence Firm LLC",
                                          style: AppTextStyle.bodySmallBold,
                                        ),
                                        const GeneralExpandableText(
                                          max: 0.5,
                                          text:
                                              "lorem ipsum sit amet dolor and is a dummy text masma lorem ipsum sit amet dolor and is a dummy text masma",
                                          collapseTextName: " read less",
                                          expandTextName: " read more",
                                        ),
                                      ],
                                    ),
                                    heading: "2018 – 2020",
                                    style: AppTextStyle.bodyNormalRegular.copyWith(
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                    value: "Lawyer – Lawrence Firm LLC",
                                    heading: "2014 – 2016",
                                    style: AppTextStyle.bodySmallBold,
                                  ),
                                  TableRowTile(
                                      value: "",
                                      heading: "",
                                      style: AppTextStyle.bodyNormalRegular.copyWith(
                                        fontSize: 14.sp,
                                      )),
                                ]),
                              ],
                            )
                          : const SizedBox()),
                  CommonExpandable(
                      showBorder: homeController.volunteerWorkCo.isTrue ? false : true,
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
                              children: [
                                TableRow(children: [
                                  TableRowTile(
                                      valueWidget: Column(
                                        children: [
                                          Text(
                                            "Lawyer – Lawrence Firm LLC",
                                            style: AppTextStyle.bodySmallBold,
                                          ),
                                          const GeneralExpandableText(
                                            max: 0.5,
                                            text:
                                                "lorem ipsum sit amet dolor and is a dummy text masma lorem ipsum sit amet dolor and is a dummy text masma",
                                            collapseTextName: " read less",
                                            expandTextName: " read more",
                                          ),
                                        ],
                                      ),
                                      heading: "2018 – 2020",
                                      style: AppTextStyle.bodyNormalRegular.copyWith(
                                        fontSize: 14.sp,
                                      )),
                                  TableRowTile(
                                    valueWidget: Column(
                                      children: [
                                        Text(
                                          "Lawyer – Lawrence Firm LLC",
                                          style: AppTextStyle.bodySmallBold,
                                        ),
                                        const GeneralExpandableText(
                                          max: 0.5,
                                          text:
                                              "lorem ipsum sit amet dolor and is a dummy text masma lorem ipsum sit amet dolor and is a dummy text masma",
                                          collapseTextName: " read less",
                                          expandTextName: " read more",
                                        ),
                                      ],
                                    ),
                                    heading: "2018 – 2020",
                                    style: AppTextStyle.bodyNormalRegular.copyWith(
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ]),
                              ],
                            )
                          : const SizedBox()),
                  CommonExpandable(
                      onExpand: () {
                        homeController.educationCo.value =
                            !homeController.educationCo.value;
                        homeController.update();
                      },
                      showBorder: homeController.educationCo.isTrue ? false : true,
                      heading: AppTexts.education,
                      svgImg: homeController.educationCo.isTrue
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: homeController.educationCo.isTrue
                          ? Table(
                              border: TableBorder.all(
                                  color: AppColors.generalTertiary, width: 1),
                              children: [
                                TableRow(children: [
                                  TableRowTile(
                                      value: "Lawyer – New York University ",
                                      style: AppTextStyle.bodySmallBold,
                                      heading: "2018 – 2020"),
                                  TableRowTile(
                                      value: "Lawyer – New York University",
                                      style: AppTextStyle.bodySmallBold,
                                      heading: "2018 – 2020"),
                                ]),
                              ],
                            )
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
