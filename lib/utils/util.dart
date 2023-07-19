// ignore_for_file: no_leading_underscores_for_local_identifiers, unused_local_variable
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/buttons/checkbox_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/circle_border_box.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/news_feed_widgets/create_post_privacy_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';

class Util {
  static ImagePicker imagePicker = ImagePicker();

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

  ///image picker from camera and gallery
  ///
  static Future<List<XFile>?> pickImage(
      {ImageSource? source, bool? getMultiImages}) async {
    List<XFile>? pickedImages;
    if (source == ImageSource.gallery) {
      if (getMultiImages != true) {
        XFile? image = await imagePicker.pickImage(source: ImageSource.gallery);
        if (image != null) {
          pickedImages = [];
          pickedImages.add(image);
        }
      } else {
        pickedImages = await imagePicker.pickMultiImage();
      }
      return pickedImages;
    } else {
      XFile? image = await imagePicker.pickImage(source: ImageSource.camera);
      if (image != null) {
        pickedImages = [];
        pickedImages.add(image);
      }
      return pickedImages;
    }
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
      backgroundColor: AppColors.generalPrimary,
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

  void createAccountToContinue() {
    Get.bottomSheet(
      ignoreSafeArea: false,
      isDismissible: true,
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 200),
      exitBottomSheetDuration: const Duration(milliseconds: 200),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      backgroundColor: AppColors.white,
      enableDrag: false,
      StatefulBuilder(builder: (context, StateSetter setState) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppTexts.createAccountToContinue,
                style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              MainButtonWithIcon(
                onTap: () {
                  Get.toNamed(routeSignUp, arguments: [true]);
                },
                isActive: true,
                title: AppTexts.signUpWithEmail,
                color: AppColors.primary,
                isOutlined: false,
                isBefore: true,
                textColor: AppColors.background,
                iconPath: AppAssets.email,
                iconColor: AppColors.background,
              ),
              WidgetSpacer(
                height: 8.h,
              ),

              ///continue with phone button widget
              ///
              MainButtonWithIcon(
                onTap: () {
                  Get.toNamed(routeSignUp, arguments: [false]);
                },
                isActive: true,
                title: AppTexts.continueWithPhone,
                isBefore: true,
                isOutlined: true,
                textColor: AppColors.generalPrimary,
                iconPath: AppAssets.phone,
                iconColor: AppColors.generalPrimary,
              ),

              //spacer
              WidgetSpacer(
                height: 8.h,
              ),

              ///continue as guest button widget
              const MainButtonWithIcon(
                title: AppTexts.continueAsGuest,
                isBefore: true,
                isOutlined: true,
                textColor: AppColors.generalPrimary,
                iconPath: AppAssets.person,
                iconColor: AppColors.generalPrimary,
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  ///sign in with google button
                  CircleBorderedBox(
                      child: ImageDisplayComponent(
                    imagePath: AppAssets.googleLogo,
                    height: 24.h,
                    width: 24.w,
                  )),

                  //spacer
                  WidgetSpacer(
                    width: 16.w,
                  ),

                  //sign in with apple button widget
                  CircleBorderedBox(
                      child: Center(
                    child: ImageDisplayComponent(
                      imagePath: AppAssets.appleLogo,
                      height: 24.h,
                      width: 24.w,
                    ),
                  ))
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    AppTexts.alreadyHaveAnAccount,
                    style: AppTextStyle.bodyNormalRegular,
                  ),
                  WidgetSpacer(
                    width: 2.w,
                  ),
                  InkWell(
                    onTap: () {
                      Get.toNamed(routeLogin);
                    },
                    child: Text(
                      AppTexts.login,
                      style: AppTextStyle.headingsH4
                          .copyWith(color: AppColors.secondary),
                    ),
                  )
                ],
              ),

              WidgetSpacer(
                height: Platform.isIOS ? 40.h : 16.h,
              ),
            ],
          ),
        );
      }),
    );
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

  ///loading dialog
  ///
  static void verificationDialog({String? title}) {
    Get.dialog(
        AlertDialog(
          contentPadding:
              EdgeInsets.symmetric(horizontal: 14.sp, vertical: 14.sp),
          backgroundColor: AppColors.generalPrimary.withOpacity(0.05),
          alignment: Alignment.center,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
          ),
          content: Center(
            child: Container(
              width: 110.sp,
              height: 110.sp,
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(kBorderRadius8),
              ),
              child: Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Center(
                        child: CircularProgressIndicator(
                      color: AppColors.primary,
                    )),
                    WidgetSpacer(
                      height: 12.h,
                    ),
                    Text(
                      title ?? AppTexts.verifying,
                      style: AppTextStyle.bodySmallRegular
                          .copyWith(fontSize: 12.sp),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        barrierColor: AppColors.generalPrimary.withOpacity(0.05),
        barrierDismissible: true);
  }

  ///choose account to create post dialog
  ///
  static void chooseAccountForPost({String? title}) {
    Get.dialog(
        AlertDialog(
          backgroundColor: Colors.transparent,
          alignment: Alignment.center,
          shadowColor: Colors.transparent,
          clipBehavior: Clip.hardEdge,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
          ),
          content: Center(
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(kBorderRadius8),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppTexts.chooseAccountToPost,
                    style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp),
                  ),
                  WidgetSpacer(
                    height: 12.h,
                  ),
                  SizedBox(
                    height: 60.h * 4,
                    width: Get.width,
                    child: ListView.builder(
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return ListTile(
                          contentPadding: EdgeInsets.symmetric(vertical: 8.h),
                          dense: true,
                          onTap: () {
                            ///TODO of account selection for post
                          },
                          leading: UserAvatar(
                            radius: 20.w,
                          ),
                          title: Text(
                            "Cory Skinner",
                            style: AppTextStyle.bodyNormalRegular
                                .copyWith(fontSize: 16.sp),
                          ),
                          trailing: CommonCheckboxButton(
                            onTap: null,
                            svg: AppAssets.check,
                            showBorder: false,
                            fillColor: index == 0
                                ? AppColors.primary
                                : Colors.transparent,
                            boxShape: BoxShape.circle,
                            splashRadius: 20,
                            height: 24.h,
                            width: 24.w,
                          ),
                        );
                      },
                      itemCount: 4,
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
        barrierColor: AppColors.generalPrimary.withOpacity(0.3),
        barrierDismissible: true);
  }

  ///feed post reaction bottom sheet
  static feedPostActionButtonSheet(BuildContext context,
      {bool? fromProfile = false}) {
    return Get.bottomSheet(
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            listTileItemWidget(AppAssets.comment, AppTexts.comment),
            WidgetSpacer(
              height: 4.h,
            ),
            listTileItemWidget(AppAssets.copy, AppTexts.copyText),
            WidgetSpacer(
              height: 4.h,
            ),
            listTileItemWidget(AppAssets.download, AppTexts.downloadPhotos),
            WidgetSpacer(
              height: 4.h,
            ),
            if (fromProfile == true)
              Column(
                children: [
                  listTileItemWidget(AppAssets.lock, AppTexts.editPrivacy,
                      onTap: () {
                    Get.back();
                    editPostPrivacyBottomSheet(context);
                  }),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  listTileItemWidget(AppAssets.editSvg, AppTexts.editPost),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  listTileItemWidget(AppAssets.delete, AppTexts.deletePost),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  listTileItemWidget(AppAssets.cross, AppTexts.turnOffComments),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                ],
              ),
            if (fromProfile == false)
              listTileItemWidget(AppAssets.warning, AppTexts.reportPost),
            WidgetSpacer(
              height: MediaQuery.of(context).padding.bottom + 32.h,
            )
          ],
        ),
      ),
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r))),
      elevation: 0,
      enableDrag: true,
    );
  }

  ///feed post reaction bottom sheet
  static createPostCampaignOrPageBottomSheet(BuildContext context) {
    return Get.bottomSheet(
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  AppTexts.create,
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 4.h,
            ),
            listTileItemWidget(AppAssets.createPost, AppTexts.post, onTap: () {
              Get.back();
              Get.toNamed(routeCreatePost);
            }),
            WidgetSpacer(
              height: 4.h,
            ),
            listTileItemWidget(AppAssets.createCampaign, AppTexts.campaign,
                onTap: () {}),
            WidgetSpacer(
              height: MediaQuery.of(context).padding.bottom + 15.h,
            )
          ],
        ),
      ),
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r))),
      elevation: 0,
      enableDrag: true,
    );
  }

  ///feed post reaction bottom sheet
  static selectedCommentOptionBottomSheet(BuildContext context) {
    return Get.bottomSheet(
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            listTileItemWidget(AppAssets.comment, AppTexts.reply, onTap: () {
              ///TODO of comment reply
            }),
            WidgetSpacer(
              height: 4.h,
            ),
            listTileItemWidget(AppAssets.copy, AppTexts.copyText, onTap: () {
              ///TODO fo comment copy text
            }),
            WidgetSpacer(
              height: 4.h,
            ),
            listTileItemWidget(AppAssets.warning, AppTexts.reportComment,
                onTap: () {
              ///TODO of report comment
            }),
            WidgetSpacer(
              height: MediaQuery.of(context).padding.bottom + 15.h,
            )
          ],
        ),
      ),
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r))),
      elevation: 0,
      enableDrag: true,
    );
  }

  static Widget listTileItemWidget(String iconPath, String title,
      {Function()? onTap}) {
    return ListTile(
      onTap: onTap,
      dense: true,
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 12.w,
      leading: SvgDisplayComponent(
        iconPath: iconPath,
        height: 24.h,
        width: 24.w,
        color: AppColors.generalPrimary,
      ),
      title: Text(
        title,
        style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
      ),
    );
  }

  ///feed post reaction bottom sheet
  static editPostPrivacyBottomSheet(BuildContext context) {
    return Get.bottomSheet(
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  AppTexts.editPrivacy,
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 6.h,
            ),
            const CreatePostPrivacyWidget(
              borderColor: Colors.transparent,
              horizontalPadding: 0,
            ),
            WidgetSpacer(
              height: MediaQuery.of(context).padding.bottom + 15.h,
            )
          ],
        ),
      ),
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r))),
      elevation: 0,
      enableDrag: true,
    );
  }
}
