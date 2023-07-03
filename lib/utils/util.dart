// ignore_for_file: no_leading_underscores_for_local_identifiers, unused_local_variable
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class Util {
  static String stripHtmlIfNeeded(String? text) {
    return text!.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '');
  }

  static void showToast(String message) {
    EasyLoading.showToast(
      message,
      duration: const Duration(seconds: 3),
      toastPosition: EasyLoadingToastPosition.bottom,
      dismissOnTap: true,
      maskType: EasyLoadingMaskType.clear,
    );
  }

  static void showLoading(String message) {
    EasyLoading.show(
      status: message,
      indicator: const CircularProgressIndicator.adaptive(
        backgroundColor: AppColors.background,
      ),
      dismissOnTap: false,
      maskType: EasyLoadingMaskType.clear,
    );
  }

  static void showErrorSnackBar(String message) {
    Get.snackbar(
      "",
      "",
      duration: const Duration(milliseconds: 1200),
      snackPosition: SnackPosition.BOTTOM,
      titleText: Text(
        message,
        style: AppTextStyle.bodyNormalRegular
            .copyWith(color: AppColors.background),
      ),
      messageText: const SizedBox(),
      padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
      margin: EdgeInsets.only(bottom: 70.h, left: 16.w, right: 16.w),
      backgroundColor: AppColors.primary,
    );
  }

  static void setEasyLoading() {
    EasyLoading.instance
      ..textColor = AppColors.primary
      ..indicatorSize = 22.w
      ..indicatorColor = AppColors.primary
      ..indicatorType = EasyLoadingIndicatorType.foldingCube
      ..userInteractions = false
      ..dismissOnTap = false
      ..backgroundColor = AppColors.background
      ..animationStyle = EasyLoadingAnimationStyle.opacity
      ..animationDuration = const Duration(milliseconds: 400);
  }

  static void dismiss() {
    EasyLoading.dismiss();
  }

  // static String getTime(dynamic time) {
  //   return DateFormat().add_jm().format(DateFormat("HH:mm:ss").parse(time));
  // }
  // static String getISODate(String date) {
  //   DateTime now = DateTime.parse(date);
  //   return formatDate(now, [
  //     D,
  //     ', ',
  //     dd,
  //     ' ',
  //     M,
  //   ]);
  // }
  //
  // static String geCompleteDate(dynamic date) {
  //   String tempDate = DateFormat("EE, d MMM,").add_jm().format(date);
  //   return tempDate;
  // }

  // static void showNotificationOnAndroid(
  //     RemoteMessage message, String title, String body, BuildContext context,
  //     {required String payload}) {
  //   Get.snackbar(
  //     "",
  //     "",
  //     snackPosition: SnackPosition.TOP,
  //     titleText: Align(
  //       alignment: Alignment.centerLeft,
  //       child: Text(
  //         title,
  //         textAlign: TextAlign.left,
  //         style: AppTextStyle.bodyNormalBold.copyWith(),
  //       ),
  //     ),
  //     messageText: body.isEmpty
  //         ? const SizedBox()
  //         : Text(
  //             body,
  //             textAlign: TextAlign.left,
  //             maxLines: 2,
  //             overflow: TextOverflow.ellipsis,
  //             style: AppTextStyle.bodyNormalRegular.copyWith(),
  //           ),
  //     onTap: (value) async {
  //       await onTapFgNotification(message, context);
  //     },
  //     boxShadows: [
  //       BoxShadow(
  //         color: Colors.grey.withOpacity(0.5),
  //         spreadRadius: 5,
  //         blurRadius: 7,
  //         offset: const Offset(0, 3), // changes position of shadow
  //       ),
  //     ],
  //     borderRadius: 16.r,
  //     padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
  //     margin: EdgeInsets.only(top: 44.h, left: 16.w, right: 16.w),
  //     backgroundColor: AppColors.white,
  //     icon: Align(
  //       alignment: Alignment.topCenter,
  //       child: Padding(
  //         padding: EdgeInsets.only(right: 8.w),
  //         child: Image.asset(
  //           AppAssets.appIcon,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  // static void showLogoutAlertDialog() {
  //   Get.dialog(
  //     AlertDialog(
  //       contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
  //       backgroundColor: AppColors.white,
  //       alignment: Alignment.center,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.all(
  //           Radius.circular(8.r),
  //         ),
  //       ),
  //       insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
  //       content: SizedBox(
  //         width: 358.w,
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.center,
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Padding(
  //               padding: EdgeInsets.only(bottom: 24.h),
  //               child: Text(
  //                 'Logout',
  //                 style: AppTextStyle.headingH6,
  //               ),
  //             ),
  //             Text(
  //               'Are you sure you want to logout?',
  //               style: AppTextStyle.bodyNormalRegular.copyWith(
  //                 color: AppColors.generalPrimary,
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //       actions: [
  //         Row(
  //           children: [
  //             Expanded(
  //               flex: 2,
  //               child: CustomButton(
  //                   title: "Yes",
  //                   isFill: true,
  //                   onPressed: () async {
  //                     await Get.find<AuthController>().logoutLocally();
  //                   },
  //                   isCenter: true,
  //                   buttonShouldDisable: false),
  //             ),
  //             HorizontalSpacer(space: 10.h),
  //             Expanded(
  //               flex: 2,
  //               child: CustomButton(
  //                   title: "No",
  //                   isFill: true,
  //                   onPressed: () async {
  //                     Get.back();
  //                   },
  //                   isCenter: true,
  //                   buttonShouldDisable: false),
  //             ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // static void accountDeleteDialog() {
  //   Get.dialog(
  //     AlertDialog(
  //       contentPadding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
  //       backgroundColor: AppColors.white,
  //       alignment: Alignment.center,
  //       shape: RoundedRectangleBorder(
  //         borderRadius: BorderRadius.all(
  //           Radius.circular(8.r),
  //         ),
  //       ),
  //       insetPadding: EdgeInsets.symmetric(horizontal: 16.w),
  //       content: SizedBox(
  //         width: 358.w,
  //         child: Column(
  //           crossAxisAlignment: CrossAxisAlignment.center,
  //           mainAxisSize: MainAxisSize.min,
  //           children: [
  //             Padding(
  //               padding: EdgeInsets.only(bottom: 24.h),
  //               child: Text(
  //                 'Account Delete',
  //                 style: AppTextStyle.headingH6,
  //               ),
  //             ),
  //             Text(
  //               'Are you sure you want to delete this account?',
  //               style: AppTextStyle.bodyNormalRegular.copyWith(
  //                 color: AppColors.generalPrimary,
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //       actions: [
  //         Row(
  //           children: [
  //             Expanded(
  //               flex: 2,
  //               child: CustomButton(
  //                   title: "Yes",
  //                   isFill: true,
  //                   onPressed: () async {
  //                     showLoading(AppTexts.loading);
  //                     bool temp =
  //                         await Get.find<AuthController>().deleteUserAccount();
  //                     if (temp) {
  //                       dismiss();
  //                     } else {
  //                       dismiss();
  //                     }
  //                   },
  //                   isCenter: true,
  //                   buttonShouldDisable: false),
  //             ),
  //             HorizontalSpacer(space: 10.h),
  //             Expanded(
  //               flex: 2,
  //               child: CustomButton(
  //                   title: "No",
  //                   isFill: true,
  //                   onPressed: () async {
  //                     Get.back();
  //                   },
  //                   isCenter: true,
  //                   buttonShouldDisable: false),
  //             ),
  //           ],
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
