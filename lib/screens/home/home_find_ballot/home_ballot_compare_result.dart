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
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home/component/common_candidate_image.dart';
import 'package:select_elect/screens/home/component/table_row.dart';
import 'package:select_elect/screens/home_politician_profile/component/expandable_text.dart';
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
                        homeController.isUserEngageOpen.value =
                            !homeController.isUserEngageOpen.value;
                        homeController.update();
                      },
                      showBorder: homeController.isUserEngageOpen.isTrue ? false : true,
                      heading: AppTexts.details,
                      svgImg: homeController.isUserEngageOpen.isTrue
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: homeController.isUserEngageOpen.isTrue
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
                                const TableRow(children: [
                                  TableRowTile(value: "145k", heading: AppTexts.follower),
                                  TableRowTile(value: "145k", heading: AppTexts.follower),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(
                                      value: "15k", heading: AppTexts.endorsements),
                                  TableRowTile(
                                      value: "12k", heading: AppTexts.endorsements),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(value: "152k", heading: AppTexts.likes),
                                  TableRowTile(value: "122k", heading: AppTexts.likes),
                                ]),
                                const TableRow(children: [
                                  TableRowTile(
                                      value: "152k", heading: AppTexts.volunteers),
                                  TableRowTile(
                                      value: "122k", heading: AppTexts.volunteers),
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
                      heading: AppTexts.positionOnIssues,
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
                                      value:
                                          "lorem ipsum sit amet dolor and is a dummy text masma",
                                      heading: "Economy",
                                      style: AppTextStyle.bodyNormalRegular.copyWith(
                                        fontSize: 14.sp,
                                      )),
                                  TableRowTile(
                                    valueWidget: const ExpandableText(
                                      max: 0.5,
                                      text:
                                          "lorem ipsum sit amet dolor and is a dummy text masma lorem ipsum sit amet dolor and is a dummy text masma",
                                      collapseTextName: " read less",
                                      expandTextName: " read more",
                                    ),
                                    heading: "Economy",
                                    style: AppTextStyle.bodyNormalRegular.copyWith(
                                      fontSize: 14.sp,
                                    ),
                                  ),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                      value: "N/A",
                                      heading: "Gun Regulation",
                                      style: AppTextStyle.bodyNormalRegular.copyWith(
                                        fontSize: 14.sp,
                                      )),
                                  TableRowTile(
                                      value: "N/A",
                                      heading: "Gun Regulation",
                                      style: AppTextStyle.bodyNormalRegular.copyWith(
                                        fontSize: 14.sp,
                                      )),
                                ]),
                                TableRow(children: [
                                  TableRowTile(
                                      value: "N/A",
                                      heading: "Healthcare",
                                      style: AppTextStyle.bodyNormalRegular.copyWith(
                                        fontSize: 14.sp,
                                      )),
                                  TableRowTile(
                                      value: "N/A",
                                      heading: "Healthcare",
                                      style: AppTextStyle.bodyNormalRegular.copyWith(
                                        fontSize: 14.sp,
                                      )),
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
