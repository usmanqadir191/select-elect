// import 'dart:developer';
//
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:select_elect/constants/constants.dart';
// import 'package:select_elect/controller/home_controller.dart';
// import 'package:select_elect/helpers/app_colors.dart';
// import 'package:select_elect/helpers/app_text_style.dart';
// import 'package:select_elect/helpers/asset_names.dart';
// import 'package:select_elect/model/local/ballot_result_model.dart';
// import 'package:select_elect/screens/components/divider/common_divider.dart';
// import 'package:select_elect/screens/home/component/common_candidate_image.dart';
//
// class BallotResultExpandable extends StatelessWidget {
//   const BallotResultExpandable({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GetBuilder<HomeController>(builder: (homeController) {
//       return ListView.builder(
//         itemCount: resultList.length,
//         shrinkWrap: true,
//         physics: const NeverScrollableScrollPhysics(),
//         padding: EdgeInsets.zero,
//         itemBuilder: (context1, index) {
//           log(context1.mediaQueryShortestSide.toString());
//           return Column(
//             children: [
//               if (index != 0) const CommonDivider(),
//               GestureDetector(
//                 onTap: () {
//                   homeController.updateBallotResultSelectedIndex(index);
//
//                   if (index == homeController.ballotResultSelectIndex.value &&
//                       resultList[index].isOpen == false) {
//                     homeController.updateIsOpen(true, index);
//                   } else if (index ==
//                           homeController.ballotResultSelectIndex.value &&
//                       resultList[index].isOpen == true) {
//                     homeController.updateIsOpen(false, index);
//                   }
//                 },
//                 child: Container(
//                   color: AppColors.generalBG,
//                   padding:
//                       EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         resultList[index].heading,
//                         style: AppTextStyle.bodyNormalBold
//                             .copyWith(fontSize: 16.sp),
//                       ),
//                       SvgPicture.asset(resultList[index].isOpen == true &&
//                               homeController.ballotResultSelectIndex.value ==
//                                   index
//                           ? AssetNames.angleUp
//                           : AssetNames.angleDown)
//                     ],
//                   ),
//                 ),
//               ),
//               const CommonDivider(),
//               if (resultList[index].isOpen == true)
//                 Row(
//                   mainAxisSize: MainAxisSize.min,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Expanded(
//                       child: ListView.builder(
//                         itemCount: resultList[index].image.length > 1
//                             ? 1
//                             : resultList[index].image.length,
//                         shrinkWrap: true,
//                         padding: EdgeInsets.zero,
//                         physics: const NeverScrollableScrollPhysics(),
//                         itemBuilder: (context, cindex) {
//                           return CommonCandidateImage(
//                               image: resultList[index].image[0]);
//                         },
//                       ),
//                     ),
//                     Expanded(
//                       child: Container(
//                         decoration: const BoxDecoration(
//                             border: Border(
//                                 left: BorderSide(
//                                     color: AppColors.generalTertiary))),
//                         child: ListView.builder(
//                           itemCount: resultList[index].image.length,
//                           shrinkWrap: true,
//                           padding: EdgeInsets.zero,
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemBuilder: (context, cindex) {
//                             return CommonCandidateImage(
//                                 image: resultList[index].image[cindex]);
//                           },
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//             ],
//           );
//         },
//       );
//     });
//   }
// }
