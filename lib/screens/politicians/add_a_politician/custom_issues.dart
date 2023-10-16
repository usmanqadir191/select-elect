// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:get/get.dart';
// import 'package:select_elect/controller/common_api_controller.dart';
// import 'package:select_elect/helpers/app_assets.dart';
// import 'package:select_elect/helpers/app_colors.dart';
// import 'package:select_elect/helpers/app_text.dart';
// import 'package:select_elect/helpers/app_text_style.dart';
// import 'package:select_elect/screens/components/buttons/main_button.dart';
// import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
// import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
// import 'package:select_elect/screens/components/spacers/spacer.dart';
// import 'package:select_elect/screens/politicians/components/position_comment.dart';
// import 'package:select_elect/utils/util.dart';
//
// class PositionIssuesCustoms extends StatelessWidget {
//   const PositionIssuesCustoms({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<CommonApiController>(builder: (commonApiController) {
//       return ListView(
//         shrinkWrap: true,
//         children: [
//           if (commonApiController.customIssues.isEmpty)
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: 16.w),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.center,
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   WidgetSpacer(
//                     height: 236.h,
//                   ),
//                   Center(
//                     child: Text(
//                       AppTexts.noIssueFound,
//                       style: AppTextStyle.headingsH5,
//                     ),
//                   ),
//                   WidgetSpacer(
//                     height: 4.h,
//                   ),
//                   Text(
//                     AppTexts.youCanAddYourOwnCustomIssue,
//                     style: AppTextStyle.bodySmallRegular
//                         .copyWith(color: AppColors.generalSecondary),
//                     textAlign: TextAlign.center,
//                   ),
//                   WidgetSpacer(
//                     height: 24.h,
//                   ),
//                   MainButton(
//                     title: AppTexts.addIssue,
//                     isActive: true,
//                     titleStyle: AppTextStyle.bodyNormalBold
//                         .copyWith(color: AppColors.background),
//                     onTap: () {
//                       Util.addNewPositionOnIssue();
//                     },
//                   ),
//                 ],
//               ),
//             )
//           else
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   margin:
//                       EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
//                   padding:
//                       EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
//                   decoration: BoxDecoration(
//                     border: Border.all(color: AppColors.generalTertiary),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: ReorderableListView.builder(
//                     itemCount: commonApiController.customIssues.length,
//                     shrinkWrap: true,
//                     itemBuilder: (context, index) {
//                       return Container(
//                         key: Key('$index'),
//                         child: CommonExpandable(
//                           isBgRequired: false,
//                           padding: EdgeInsets.symmetric(vertical: 12.h),
//                           showDragIcon: true,
//                           onExpand: () {
//                             commonApiController.customIssues[index].isOpened =
//                                 !(commonApiController
//                                     .customIssues[index].isOpened!);
//                             commonApiController.update();
//                           },
//                           heading:
//                               commonApiController.customIssues[index].title ??
//                                   "",
//                           svgImg:
//                               commonApiController.customIssues[index].isOpened!
//                                   ? AppAssets.angleUp
//                                   : AppAssets.angleDown,
//                           expandData: commonApiController
//                                   .customIssues[index].isOpened!
//                               ? PositionComment(
//                                   comment: commonApiController
//                                           .customIssues[index]
//                                           .description
//                                           ?.description ??
//                                       AppTexts.notAvailable,
//                                   editOnTap: () {
//                                     commonApiController
//                                             .positionOnIssueLocal?.value =
//                                         commonApiController.customIssues[index];
//                                     commonApiController.update();
//                                     Util.addNewPositionOnIssue(isUpdate: true);
//                                   },
//                                   removeOnTap: () {
//                                     Util.deletePoliticianPage("Issue Deletion",
//                                         "${commonApiController.customIssues[index].title} will be deleted permanently, and will not recoverable. Choose your appropriate action",
//                                         () {
//                                       Get.back();
//                                       commonApiController.deleteCustomIssue(
//                                           commonApiController
//                                               .customIssues[index].id!);
//                                     });
//                                   },
//                                   isGeneral: false,
//                                 )
//                               : const SizedBox(),
//                           showBorder: index ==
//                                   commonApiController.customIssues.length - 1
//                               ? false
//                               : true,
//                         ),
//                       );
//                     },
//                     onReorder: (oldIndex, newIndex) {
//                       commonApiController.setReOrderIndexes(oldIndex, newIndex,
//                           isGeneral: false);
//                     },
//                     onReorderEnd: (newIndex) {},
//                   ),
//                 ),
//                 Container(
//                   padding: EdgeInsets.only(left: 16.w),
//                   width: 170.w,
//                   child: MainButtonWithIcon(
//                     mainAxisAlignment: MainAxisAlignment.spaceAround,
//                     title: AppTexts.addIssue,
//                     textColor: AppColors.primary,
//                     iconPath: AppAssets.addPrimary,
//                     iconColor: AppColors.primary,
//                     isBefore: true,
//                     color: Colors.transparent,
//                     onTap: () {
//                       Util.addNewPositionOnIssue();
//                     },
//                     isActive: true,
//                     padding:
//                         EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
//                   ),
//                 )
//               ],
//             )
//         ],
//       );
//     });
//   }
// }
