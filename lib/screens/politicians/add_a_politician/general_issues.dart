import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/warning_message/warning_msg.dart';
import 'package:select_elect/screens/politicians/components/position_comment.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PositionOnIssuesGeneral extends StatelessWidget {
  const PositionOnIssuesGeneral({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommonApiController>(builder: (commonAPiController) {
      return ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        children: [
          if (commonAPiController.isClose.isFalse)
            WarningMessage(
              heading: AppTexts.reorderIssues,
              message: AppTexts.taoAndHold,
              closeOnTap: () {
                commonAPiController.closeHomePopUp(true);
              },
            ),
          WidgetSpacer(
            height: 16.h,
          ),
          if (commonAPiController.generalIssues.isNotEmpty)
            Expanded(
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.generalTertiary),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ReorderableListView.builder(
                  itemCount: commonAPiController.generalIssues.length,
                  shrinkWrap: false,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return CommonExpandable(
                      key: Key('$index'),
                      isBgRequired: false,
                      showDragIcon: true,
                      padding: EdgeInsets.symmetric(vertical: 8.h),
                      onExpand: () {
                        commonAPiController.generalIssues[index].isOpened =
                            !commonAPiController.generalIssues[index].isOpened!;

                        log(Get.find<HomeController>().isSocialOpen.toString());
                      },
                      heading: accordionHeading[index],
                      svgImg: commonAPiController.generalIssues[index].isOpened!
                          ? AppAssets.angleUp
                          : AppAssets.angleDown,
                      expandData: commonAPiController
                              .generalIssues[index].isOpened!
                          ? commonAPiController
                                          .generalIssues[index].description !=
                                      null &&
                                  (commonAPiController
                                          .generalIssues[index]
                                          .description
                                          ?.description
                                          ?.isNotEmpty ??
                                      false)
                              ? Padding(
                                  padding: EdgeInsets.only(bottom: 16.h),
                                  child: PositionComment(
                                    comment: commonAPiController
                                            .generalIssues[index]
                                            .description
                                            ?.description ??
                                        "",
                                    editOnTap: () {},
                                    removeOnTap: () {},
                                  ),
                                )
                              : Material(
                                  color: AppColors.white,
                                  child: InkWell(
                                    onTap: () {
                                      Util.addGeneralPositionComment(
                                          accordionHeading[index],
                                          commonAPiController
                                              .generalIssues[index]);
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.only(bottom: 16.h),
                                      child: Text(
                                        AppTexts.addInformation,
                                        style: AppTextStyle.bodyNormalBold
                                            .copyWith(color: AppColors.primary),
                                      ),
                                    ),
                                  ),
                                )
                          : const SizedBox(),
                      showBorder:
                          index == commonAPiController.generalIssues.length - 1
                              ? false
                              : true,
                    );
                  },
                  onReorder: (newIndex, oldIndex) {
                    log("message");

                    ///TODO of reorder issues
                  },
                  onReorderEnd: (value) {},
                ),
              ),
            )
          else
            Expanded(
              child: Center(
                child: Text(
                  AppTexts.noIssueFound,
                  style: AppTextStyle.headingsH5,
                ),
              ),
            ),
        ],
      );
    });
  }
}
