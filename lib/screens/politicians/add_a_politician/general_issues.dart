import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/IssueDescription.dart';
import 'package:select_elect/model/local/position_on_issue_local.dart';
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/components/warning_message/warning_msg.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/screens/politicians/components/position_comment.dart';
import 'package:select_elect/utils/util.dart';

class PositionOnIssuesGeneral extends StatelessWidget {
  const PositionOnIssuesGeneral({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommonApiController>(builder: (commonAPiController) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (commonAPiController.isClose.isFalse)
                Padding(
                  padding: EdgeInsets.only(bottom: 12.h),
                  child: WarningMessage(
                    heading: AppTexts.reorderIssues,
                    message: AppTexts.taoAndHold,
                    closeOnTap: () {
                      commonAPiController.closeHomePopUp(true);
                    },
                  ),
                ),
              if (commonAPiController.positionOnIssues.isNotEmpty)
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.generalTertiary),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ReorderableListView.builder(
                    itemCount: commonAPiController.positionOnIssues.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return CommonExpandable(
                        key: Key('$index'),
                        isBgRequired: false,
                        showDragIcon: true,
                        padding: EdgeInsets.only(top: 8.h, bottom: 16.h),
                        onExpand: () {
                          commonAPiController.positionOnIssues[index].isOpened =
                              !(commonAPiController
                                      .positionOnIssues[index].isOpened ??
                                  false);
                          commonAPiController.update();
                        },
                        heading:
                            commonAPiController.positionOnIssues[index].title ??
                                "",
                        svgImg: commonAPiController
                                .positionOnIssues[index].isOpened!
                            ? AppAssets.angleUp
                            : AppAssets.angleDown,
                        expandData: commonAPiController
                                .positionOnIssues[index].isOpened!
                            ? commonAPiController.positionOnIssues[index]
                                            .description !=
                                        null &&
                                    (commonAPiController
                                            .positionOnIssues[index]
                                            .description
                                            ?.description
                                            ?.isNotEmpty ??
                                        false)
                                ? Padding(
                                    padding: EdgeInsets.only(top: 12.h),
                                    child: PositionComment(
                                      comment: commonAPiController
                                              .positionOnIssues[index]
                                              .description
                                              ?.description ??
                                          "",
                                      editOnTap: () {
                                        FocusScope.of(context).unfocus();
                                        commonAPiController
                                                .positionOnIssueLocal?.value =
                                            PositionOnIssueLocal(
                                                description:
                                                    IssueDescription());
                                        commonAPiController.positionOnIssueLocal
                                                ?.value.id =
                                            commonAPiController
                                                .positionOnIssues[index].id;
                                        commonAPiController.positionOnIssueLocal
                                                ?.value.orderId =
                                            commonAPiController
                                                .positionOnIssues[index]
                                                .positionIssueOrder
                                                ?.orderId;
                                        commonAPiController.positionOnIssueLocal
                                            ?.value.pageId = commonAPiController
                                                .positionOnIssues[index]
                                                .pageId ??
                                            commonAPiController.pageId;
                                        commonAPiController
                                            .positionOnIssueLocal
                                            ?.value
                                            .description
                                            ?.description = commonAPiController
                                                .positionOnIssues[index]
                                                .description
                                                ?.description ??
                                            commonAPiController
                                                .generalIssueDescription.value;
                                        Util.addGeneralPositionComment(
                                            commonAPiController
                                                .positionOnIssues[index].title!,
                                            commonAPiController
                                                .positionOnIssueLocal!.value);
                                      },
                                      isExpanded: commonAPiController
                                          .positionOnIssues[index]
                                          .description
                                          ?.readMore,
                                      isGeneral: commonAPiController
                                                  .positionOnIssues[index]
                                                  .isGeneral ==
                                              1
                                          ? true
                                          : false,
                                      seeLessMoreOnTap: () {
                                        commonAPiController
                                                .positionOnIssues[index]
                                                .description
                                                ?.readMore =
                                            !(commonAPiController
                                                .positionOnIssues[index]
                                                .description!
                                                .readMore!);
                                        commonAPiController.update();
                                      },
                                      removeOnTap: () {
                                        Util.deletePoliticianPage(
                                            "Issue Deletion",
                                            "${commonAPiController.positionOnIssues[index].title} will be deleted permanently, and will not recoverable. Choose your appropriate action",
                                            () {
                                          Get.back();
                                          commonAPiController.deleteCustomIssue(
                                              commonAPiController
                                                  .positionOnIssues[index].id!);
                                        });
                                      },
                                    ),
                                  )
                                : Material(
                                    color: AppColors.white,
                                    child: InkWell(
                                      onTap: () {
                                        FocusScope.of(context).unfocus();
                                        commonAPiController
                                                .positionOnIssueLocal?.value =
                                            PositionOnIssueLocal(
                                                description:
                                                    IssueDescription());
                                        commonAPiController.positionOnIssueLocal
                                                ?.value.id =
                                            commonAPiController
                                                .positionOnIssues[index].id;
                                        commonAPiController.positionOnIssueLocal
                                            ?.value.pageId = commonAPiController
                                                .positionOnIssues[index]
                                                .pageId ??
                                            commonAPiController.pageId;
                                        commonAPiController
                                                .positionOnIssueLocal
                                                ?.value
                                                .description
                                                ?.description =
                                            commonAPiController
                                                .generalIssueDescription.value;
                                        Util.addGeneralPositionComment(
                                            commonAPiController
                                                .positionOnIssues[index].title!,
                                            commonAPiController
                                                .positionOnIssueLocal!.value);
                                      },
                                      child: Padding(
                                        padding: EdgeInsets.only(
                                            bottom: 16.h, top: 12.h),
                                        child: Text(
                                          AppTexts.addInformation,
                                          style: AppTextStyle.bodyNormalBold
                                              .copyWith(
                                                  color: AppColors.primary),
                                        ),
                                      ),
                                    ),
                                  )
                            : const SizedBox(),
                        showBorder: index ==
                                commonAPiController.positionOnIssues.length - 1
                            ? false
                            : true,
                      );
                    },
                    onReorder: (oldIndex, newIndex) {
                      commonAPiController.setReOrderIndexes(oldIndex, newIndex);
                    },
                    onReorderEnd: (value) {},
                  ),
                )
              else
                Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: const NoPoliticianExist(
                        title: AppTexts.noIssueFound,
                        subTitle: AppTexts.tapOnAddIssueButtonToCreateIssue,
                      ),
                    )),
            ],
          ),
        ),
      );
    });
  }
}
