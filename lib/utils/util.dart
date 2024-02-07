// ignore_for_file: no_leading_underscores_for_local_identifiers, unused_local_variable
import 'dart:developer';
import 'dart:io';

import 'package:clipboard/clipboard.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/helpers/fcm_config.dart';
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/comment_model.dart';
import 'package:select_elect/model/local/create_post_model.dart';
import 'package:select_elect/model/local/issue_description.dart';
import 'package:select_elect/model/local/local_report_model.dart';
import 'package:select_elect/model/local/position_on_issue_local.dart';
import 'package:select_elect/screens/components/buttons/checkbox_button.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/circle_border_box.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';
import 'package:select_elect/screens/components/job_components/job_type_data.dart';
import 'package:select_elect/screens/components/news_feed_widgets/create_post_privacy_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/position_on_issues_title_field.dart';
import 'package:select_elect/screens/notification/component/notification_sheet.dart';
import 'package:select_elect/screens/politicians/components/admin_list_item.dart';
import 'package:select_elect/screens/politicians/components/ownership_item.dart';
import 'package:select_elect/screens/user_profile/components/edit_profile_pic.dart';
import 'package:select_elect/utils/extra_function.dart';

class Util {
  static ImagePicker imagePicker = ImagePicker();

  static String stripHtmlIfNeeded(String? text) {
    return text!.replaceAll(RegExp(r'<[^>]*>|&[^;]+;'), '');
  }

  static void showToast(String message) {
    EasyLoading.showToast(
      message,
      duration: const Duration(seconds: 1),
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

  ///function to show loading more data state
  ///
  Widget loadingStateForListing(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(
              height: 30,
              width: 30,
              child: Center(
                child: CircularProgressIndicator(),
              ),
            ),
            WidgetSpacer(
              width: 16.w,
            ),
            Text(
              AppTexts.loading,
              style: AppTextStyle.captionRegular,
            )
          ],
        ),
      ),
    );
  }

  ///image picker from camera and gallery
  ///
  static Future<List<XFile>?> pickImage({ImageSource? source, bool? getMultiImages}) async {
    List<XFile>? pickedImages;
    if (source == ImageSource.gallery) {
      if (getMultiImages != true) {
        XFile? image = await imagePicker.pickImage(source: ImageSource.gallery, imageQuality: 75);
        if (image != null) {
          pickedImages = [];
          pickedImages.add(image);
        }
      } else {
        pickedImages = await imagePicker.pickMultiImage(imageQuality: 75);
      }
      return pickedImages;
    } else {
      XFile? image = await imagePicker.pickImage(source: ImageSource.camera, imageQuality: 75);
      if (image != null) {
        pickedImages = [];
        pickedImages.add(image);
      }
      return pickedImages;
    }
  }

  Future<File?> cropImage(
    XFile pickedImage,
    bool? isCover,
    bool? isProfile,
  ) async {
    log("pickedImage ${pickedImage.path}");
    CroppedFile? croppedFile = await ImageCropper().cropImage(
        sourcePath: pickedImage.path,
        aspectRatio: isCover == true
            ? CropAspectRatio(ratioX: 390.w, ratioY: 160.h)
            : isProfile == true
                ? CropAspectRatio(ratioX: 100.w, ratioY: 100.h)
                : null,
        cropStyle: isProfile == true ? CropStyle.circle : CropStyle.rectangle,
        uiSettings: [
          AndroidUiSettings(
            toolbarTitle: "Crop Image",
            toolbarColor: Colors.black,
            toolbarWidgetColor: Colors.white,
            initAspectRatio: CropAspectRatioPreset.original,
            lockAspectRatio: false,
          ),
          WebUiSettings(
            context: Get.context!,
            enableZoom: true,
            showZoomer: true,
            presentStyle: CropperPresentStyle.dialog,
            barrierColor: AppColors.black.withOpacity(0.3),
            boundary: CroppieBoundary(
              height: (Get.size.height * 0.6).toInt(),
              width: (Get.size.width * 0.7).toInt(),
            ),
            viewPort: CroppieViewPort(
              height: (isCover == true)
                  ? 500
                  : (isProfile == true)
                      ? 100
                      : null,
              width: (isCover == true)
                  ? 920
                  : (isProfile == true)
                      ? 100
                      : null,
            ),
            customDialogBuilder: (cropper, crop, rotate) {
              return Dialog(
                child: Builder(
                  builder: (context) {
                    return SizedBox(
                      height: (Get.size.height * 0.9),
                      width: (Get.size.width * 0.9),
                      child: Column(children: [
                        Container(
                          height: Get.size.height * 0.08,
                          width: double.infinity,
                          color: AppColors.generalPrimary,
                          alignment: Alignment.center,
                          child: Text(
                            "Crop Image",
                            style: AppTextStyle.headingsH5.copyWith(
                              color: AppColors.white,
                            ),
                          ),
                        ),
                        WidgetSpacer(
                          height: Get.size.height * 0.02,
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: Get.size.width * 0.02),
                            child: cropper,
                          ),
                        ),
                        const Spacer(),
                        SizedBox(
                          height: Get.size.height * 0.05,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              WidgetSpacer(
                                width: Get.size.width * 0.02,
                              ),
                              Expanded(
                                child: IconButton(
                                  onPressed: () {
                                    rotate(RotationAngle.counterClockwise90);
                                  },
                                  iconSize: Get.size.height * 0.03,
                                  icon: Icon(
                                    Icons.rotate_90_degrees_ccw_outlined,
                                    color: AppColors.black.withOpacity(0.7),
                                  ),
                                ),
                              ),
                              WidgetSpacer(
                                width: Get.size.width * 0.02,
                              ),
                              Expanded(
                                child: IconButton(
                                  onPressed: () {
                                    rotate(RotationAngle.clockwise90);
                                  },
                                  iconSize: Get.size.height * 0.03,
                                  icon: Icon(
                                    Icons.rotate_90_degrees_cw_outlined,
                                    color: AppColors.black.withOpacity(0.7),
                                  ),
                                ),
                              ),
                              WidgetSpacer(
                                width: Get.size.width * 0.02,
                              ),
                            ],
                          ),
                        ),
                        WidgetSpacer(
                          height: Get.size.height * 0.02,
                        ),
                        SizedBox(
                          height: Get.size.height * 0.05,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              WidgetSpacer(
                                height: Get.size.width * 0.02,
                              ),
                              Expanded(
                                child: MainButton(
                                  title: AppTexts.search,
                                  isActive: true,
                                  titleStyle: AppTextStyle.bodyNormalBold
                                      .copyWith(fontSize: 16.sp, color: AppColors.background),
                                  onTap: () {
                                    Navigator.of(context).pop();
                                  },
                                ),
                              ),
                              // Expanded(
                              //   child: CustomButton(
                              //     onPressed: () async {
                              //       Navigator.of(context).pop();
                              //     },
                              //     textAlign: TextAlign.center,
                              //     isFill: true,
                              //     filledColor: AppColors.otherErrorDefault,
                              //     textColor: AppColors.otherOtherWhite,
                              //     borderColor: AppColors.otherErrorDefault,
                              //     title: AppTexts.cancel,
                              //     buttonShouldDisable: false,
                              //   ),
                              // ),
                              WidgetSpacer(
                                width: Get.size.width * 0.02,
                              ),
                              Expanded(
                                child: MainButton(
                                  title: AppTexts.search,
                                  isActive: true,
                                  titleStyle: AppTextStyle.bodyNormalBold
                                      .copyWith(fontSize: 16.sp, color: AppColors.background),
                                  onTap: () async {
                                    final result = await crop();
                                    // ignore: use_build_context_synchronously
                                    Navigator.of(context).pop(result);
                                  },
                                ),
                              ),

                              // Expanded(
                              //   child: CustomButton(
                              //     onPressed: () async {
                              //       final result = await crop();
                              //       Navigator.of(context).pop(result);
                              //     },
                              //     textAlign: TextAlign.center,
                              //     isFill: true,
                              //     filledColor: AppColors.mainPrimary90,
                              //     textColor: AppColors.otherOtherWhite,
                              //     title: AppTexts.crop,
                              //     buttonShouldDisable: false,
                              //   ),
                              // ),
                              WidgetSpacer(
                                height: Get.size.width * 0.02,
                              ),
                            ],
                          ),
                        ),
                        WidgetSpacer(
                          height: Get.size.height * 0.02,
                        ),
                      ]),
                    );
                  },
                ),
              );
            },
          ),
        ]);
    if (croppedFile != null) {
      File file = File(croppedFile.path);

      log("fileDAta--->> ${file.path}");
      // Uint8List bytes = await croppedFile.readAsBytes();
      // IMG.Image? img = IMG.decodeImage(bytes);
      // IMG.Image resized = IMG.copyResize(
      //   img!,
      //   interpolation: IMG.Interpolation.cubic,
      //   width: (isCover == true && isLogo == false)
      //       ? 920
      //       : (isCover == false && isLogo == false)
      //       ? 260
      //       : (isLogo == true && isCover == false)
      //       ? 288
      //       : null,
      //   height: (isCover == true && isLogo == false)
      //       ? 360
      //       : (isCover == false && isLogo == false)
      //       ? 260
      //       : (isLogo == true && isCover == false)
      //       ? 80
      //       : null,
      // );
      // Uint8List resizedImg = Uint8List.fromList(IMG.encodePng(resized));
      // if (kIsWeb == false) {
      //   final tempDir = await getTemporaryDirectory();
      //   File file = await File(
      //       '${tempDir.path}/${generateMemberPassword("IONCARD")}.png')
      //       .create();
      //   file.writeAsBytesSync(resizedImg);
      //   if (isCover == true && isLogo == false) {
      //     cover = file;
      //   } else if (isCover == false && isLogo == false) {
      //     profileImage = file;
      //   } else if (isLogo == true && isCover == false) {
      //     logo = file;
      //   }
      // }
      // if (kIsWeb) {
      //   if (isCover == true && isLogo == false) {
      //     cover = File(croppedFile.path);
      //   } else if (isCover == false && isLogo == false) {
      //     profileImage = File(croppedFile.path);
      //   } else if (isLogo == true && isCover == false) {
      //     logo = File(croppedFile.path);
      //   }
      //   //For Web
      //   if (isCover == true && isLogo == false) {
      //     coverData = resizedImg;
      //   } else if (isCover == false && isLogo == false) {
      //     profileData = resizedImg;
      //   } else if (isLogo == true && isCover == false) {
      //     logoData = resizedImg;
      //   }
      // }
      // setState(() {});
      return file;
    } else {
      return null;
    }
  }

  static void showErrorSnackBar(String message) {
    Get.snackbar(
      "",
      "",
      duration: const Duration(milliseconds: 3000),
      snackPosition: SnackPosition.BOTTOM,
      titleText: Text(
        message,
        style: AppTextStyle.bodyNormalRegular.copyWith(color: AppColors.background),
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

  createAccountToContinue() {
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
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.createAccountToContinue,
                    style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                  ),
                ],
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
                      style: AppTextStyle.headingsH4.copyWith(color: AppColors.secondary),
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

  static void showNotificationOnAndroid(
      RemoteMessage message, String title, String body, BuildContext context,
      {required String payload}) {
    Get.snackbar(
      "",
      "",
      snackPosition: SnackPosition.TOP,
      titleText: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          textAlign: TextAlign.left,
          style: AppTextStyle.bodyNormalBold.copyWith(),
        ),
      ),
      messageText: body.isEmpty
          ? const SizedBox()
          : RichText(
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              text: TextSpan(children: [
                WidgetSpan(
                  child: Html(
                    data: body,
                    shrinkWrap: true,
                    style: {
                      "b": Style(
                        fontSize: FontSize(16),
                        textAlign: TextAlign.left,
                      ),
                      '*': Style(
                          margin: Margins.zero, maxLines: 3, textOverflow: TextOverflow.ellipsis),
                    },
                  ),
                ),
                // TextSpan(
                //     text: ' "$title"',
                //     style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 14.sp))
              ]),
            ),
      // : Text(
      //     body,
      //     textAlign: TextAlign.left,
      //     maxLines: 2,
      //     overflow: TextOverflow.ellipsis,
      //     style: AppTextStyle.bodyNormalRegular.copyWith(),
      //   ),
      onTap: (value) async {
        await onTapFgNotification(message, context);
      },
      boxShadows: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5),
          spreadRadius: 5,
          blurRadius: 7,
          offset: const Offset(0, 3), // changes position of shadow
        ),
      ],
      borderRadius: 12.r,
      padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
      margin: EdgeInsets.only(top: 44.h, left: 16.w, right: 16.w),
      backgroundColor: AppColors.white,
      icon: Align(
        alignment: Alignment.topCenter,
        child: Container(
          margin: EdgeInsets.only(right: 8.w, left: 8.w),
          child: Image.asset(
            AppAssets.appIcon,
          ),
        ),
      ),
    );
  }

  ///loading dialog
  ///
  static void verificationDialog({String? title}) {
    Get.dialog(
        AlertDialog(
          contentPadding: EdgeInsets.symmetric(horizontal: 14.sp, vertical: 14.sp),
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
                      style: AppTextStyle.bodySmallRegular.copyWith(fontSize: 12.sp),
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

  static void addNewAdmin() {
    Get.put(PoliticianController(isPrivateView: RxBool(true)));
    Get.dialog(
      AlertDialog(
          alignment: Alignment.center,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
          ),
          content: StatefulBuilder(builder: (context, StateSetter setState) {
            return Container(
              width: 335.w,
              color: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppTexts.addAdmin,
                    style: AppTextStyle.headingsH5,
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.name,
                      autoFocused: true,
                      textInputAction: TextInputAction.next,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                      onSaved: (value) {
                        ///TODO of name save
                      },
                      validator: (value) {
                        return emailValidator(value, null);
                      },
                      onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
                      onChanged: (value) {
                        ///TODO of name change
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.email,
                      hintText: AppTexts.emailHintText,
                      autoFocused: true,
                      textInputAction: TextInputAction.next,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                      onSaved: (value) {
                        ///TODO of email save
                      },
                      validator: (value) {
                        return emailValidator(value, null);
                      },
                      onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
                      onChanged: (value) {
                        ///TODO of email change
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.selectRole,
                    style: AppTextStyle.bodySmallMedium,
                  ),

                  GetBuilder<PoliticianController>(builder: (politicianController) {
                    return ListView.builder(
                      itemCount: adminRoles.length,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return Column(
                          children: [
                            Container(
                              margin: EdgeInsets.only(top: 8.h),
                              child: CommonRadioTile(
                                isImageRequired: false,
                                selectedValue: politicianController.selectAdminRole.value.isNotEmpty
                                    ? politicianController.selectAdminRole.value
                                    : "",
                                radioButtonValue: adminRoles[index],
                                onPressed: () {
                                  politicianController.selectAdminRole.value = adminRoles[index];
                                  politicianController.update();
                                },
                              ),
                            ),
                          ],
                        );
                      },
                    );
                  }),
                  // CommonDropdownFormField(
                  //   dropdownIcon: const SizedBox(),
                  //   itemHeight: 55.h,
                  //   buttonHeight: 60.h,
                  //   contentPadding: EdgeInsets.symmetric(horizontal: 0.h),
                  //   hintText: Text(
                  //     "Name or email",
                  //     style: AppTextStyle.bodyNormalRegular.copyWith(
                  //         fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  //   ),
                  //   items: AdminData.allAdminData.map((AdminData user) {
                  //     return DropdownMenuItem(
                  //       value: user,
                  //       child: Padding(
                  //         padding: EdgeInsets.symmetric(vertical: 4.h),
                  //         child: Row(
                  //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //           crossAxisAlignment: CrossAxisAlignment.center,
                  //           children: [
                  //             Row(
                  //               children: [
                  //                 ClipRRect(
                  //                   borderRadius:
                  //                       BorderRadius.circular(kBorderRadius100),
                  //                   child: CustomCachedNetworkImage(
                  //                     imgUrl: "",
                  //                     height: 40.h,
                  //                     width: 40.h,
                  //                     errorImg: user.images,
                  //                     boxFit: BoxFit.cover,
                  //                   ),
                  //                 ),
                  //                 WidgetSpacer(
                  //                   width: 16.w,
                  //                 ),
                  //                 Text(
                  //                   user.name ?? "",
                  //                   style: AppTextStyle.bodyNormalRegular,
                  //                 ),
                  //               ],
                  //             ),
                  //           ],
                  //         ),
                  //       ),
                  //     );
                  //   }).toList(),
                  //   selectedItemBuilder: Padding(
                  //     padding: EdgeInsets.symmetric(vertical: 4.h),
                  //     child: Row(
                  //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //       crossAxisAlignment: CrossAxisAlignment.center,
                  //       children: [
                  //         Row(
                  //           children: [
                  //             ClipRRect(
                  //               borderRadius:
                  //                   BorderRadius.circular(kBorderRadius100),
                  //               child: CustomCachedNetworkImage(
                  //                 imgUrl: "",
                  //                 height: 40.h,
                  //                 width: 40.h,
                  //                 errorImg: Get.find<PoliticianController>()
                  //                     .addAdmin
                  //                     .value
                  //                     .images,
                  //                 boxFit: BoxFit.cover,
                  //               ),
                  //             ),
                  //             WidgetSpacer(
                  //               width: 16.w,
                  //             ),
                  //             Text(
                  //               Get.find<PoliticianController>()
                  //                       .addAdmin
                  //                       .value
                  //                       .name ??
                  //                   "",
                  //               style: AppTextStyle.bodyNormalRegular,
                  //             ),
                  //           ],
                  //         ),
                  //         const SvgDisplayComponent(iconPath: AppAssets.delete)
                  //       ],
                  //     ),
                  //   ),
                  //   onChanged: (dynamic value) {
                  //     Get.find<PoliticianController>().isAdminSelect.value =
                  //         true;
                  //     Get.find<PoliticianController>().selectAdmin(value);
                  //     Get.find<PoliticianController>().update();
                  //     return null;
                  //   },
                  // ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Align(
                    alignment: Alignment.topRight,
                    child: TextButtonWidget(
                      label: AppTexts.sendInvite,
                      onTap: () {
                        Util.showLoading(AppTexts.pleaseWait);
                        Future.delayed(const Duration(milliseconds: 300), () {
                          Util.dismiss();
                          Util.showToast("Invite sent successfully");
                          Future.delayed(const Duration(milliseconds: 300), () {
                            Get.back();
                          });
                        });
                      },
                      textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
                    ),
                  )
                ],
              ),
            );
          })),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      barrierDismissible: true,
    );
  }

  ///choose account to create post dialog
  ///
  static void chooseAccountForPost({String? title}) {
    Get.dialog(
        AlertDialog(
          backgroundColor: AppColors.background,
          alignment: Alignment.center,
          shadowColor: Colors.transparent,
          clipBehavior: Clip.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
          ),
          content: StatefulBuilder(builder: (context, setState) {
            return GetBuilder<UserController>(builder: (userController) {
              return Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(vertical: 0.h),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(kBorderRadius8),
                ),
                child: GetBuilder<HomeController>(builder: (homeController) {
                  return Column(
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
                      if (userController.allPagesList.isEmpty)
                        const NoDataFound(title: "", subTitle: AppTexts.noPagesFound)
                      else
                        SizedBox(
                          height: 70.h *
                              (userController.allPagesList.length > 3
                                  ? 4
                                  : userController.allPagesList.length),
                          width: Get.width,
                          child: ListView.builder(
                            physics: const ScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      homeController
                                          .shareAsDataSetter(userController.allPagesList[index]);
                                      setState(() {});
                                      Navigator.of(context).pop();
                                    },
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(vertical: 12.h),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              CommonCacheNetworkLetter(
                                                imgUrl: addBaseUrlToImagePath(userController
                                                        .allPagesList[index].profileImage ??
                                                    ""),
                                                height: 40.w,
                                                width: 40.w,
                                                errorImg: splitFullNameToFirstAndLastName(
                                                    userController
                                                            .allPagesList[index].displayName ??
                                                        ""),
                                              ),
                                              WidgetSpacer(
                                                width: 16.w,
                                              ),
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: [
                                                  SizedBox(
                                                    width: Get.width / 2.3,
                                                    child: Text(
                                                      userController
                                                              .allPagesList[index].displayName ??
                                                          "",
                                                      style: AppTextStyle.bodyNormalRegular
                                                          .copyWith(fontSize: 16.sp),
                                                    ),
                                                  ),
                                                  if (userController.allPagesList[index].address
                                                          ?.isNotEmpty ??
                                                      false)
                                                    SizedBox(
                                                      width: Get.width / 2.3,
                                                      child: Text(
                                                        userController.allPagesList[index].address!,
                                                        style: AppTextStyle.bodySmallRegular
                                                            .copyWith(
                                                                color: AppColors.generalSecondary),
                                                        overflow: TextOverflow.ellipsis,
                                                        maxLines: 1,
                                                      ),
                                                    ),
                                                ],
                                              ),
                                            ],
                                          ),
                                          CommonCheckboxButton(
                                            svg: homeController.createPostModel.value.typeId !=
                                                    userController.allPagesList[index].user?.id
                                                ? AppAssets.checkEmpty
                                                : AppAssets.check,
                                            showBorder: false,
                                            fillColor:
                                                homeController.createPostModel.value.typeId !=
                                                        userController.allPagesList[index].user?.id
                                                    ? Colors.transparent
                                                    : AppColors.primary,
                                            boxShape: BoxShape.circle,
                                            splashRadius: 20,
                                            height: 24.h,
                                            width: 24.w,
                                          )
                                        ],
                                      ),
                                    ),
                                  ),
                                  const CommonDivider(),
                                ],
                              );
                            },
                            itemCount: userController.allPagesList.length,
                          ),
                        )
                    ],
                  );
                }),
              );
            });
          }),
        ),
        barrierColor: AppColors.generalPrimary.withOpacity(0.6),
        barrierDismissible: true);
  }

  ///feed post reaction bottom sheet
  static feedPostActionButtonSheet(
      BuildContext context, GlobalTimelineModel post, TimelineTypeEnums timelineTypeEnum,
      {bool? fromProfile = false, bool? isPoll = false}) {
    return Get.bottomSheet(
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isPoll == false)
              listTileItemWidget(AppAssets.comment, AppTexts.comment, onTap: () {
                Navigator.pop(context);
                Get.put(CommentsController());
                Get.find<CommentsController>().goToCommentsScreen(post);
              }),
            if (isPoll == false)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 4.h),
                child: const CommonDivider(),
              ),
            if (isPoll == false)
              listTileItemWidget(AppAssets.copy, AppTexts.copyText, onTap: () {
                Navigator.pop(context);
                if (post.description?.isNotEmpty ?? false) {
                  FlutterClipboard.copy("${post.description?.toString()}").then((value) {
                    Util.showToast("Copied");
                  });
                } else {
                  Util.showToast(AppTexts.noTextToCopy);
                }
              }),
            if (isPoll == false)
              if (post.postMedia?.isNotEmpty ?? false)
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 4.h),
                  child: const CommonDivider(),
                ),
            if (post.postMedia?.isNotEmpty ?? false)
              listTileItemWidget(AppAssets.download, AppTexts.downloadPhotos, onTap: () {
                Get.back();
                if (post.postMedia?.isNotEmpty ?? false) {
                  downloadMediaToDevice(post.postMedia!
                      .map((e) => addBaseUrlToImagePath(e.mediaPath.toString()))
                      .toList());
                }
              }),
            if (isPoll == false)
              Padding(
                padding: EdgeInsets.symmetric(vertical: 4.h),
                child: const CommonDivider(),
              ),
            if (((post.createdBy?.id == Get.find<UserController>().userModel.value.id)))
              Column(
                children: [
                  if (isPoll == false && post.issueId == null)
                    listTileItemWidget(AppAssets.lock, AppTexts.editPrivacy, onTap: () {
                      Get.back();
                      Get.find<HomeController>().createPostModel.value.postPrivacy =
                          post.status == PostPrivacyEnum.public.name
                              ? PostPrivacyEnum.public
                              : post.status == PostPrivacyEnum.followers.name
                                  ? PostPrivacyEnum.followers
                                  : PostPrivacyEnum.private;
                      Get.find<HomeController>().update();
                      editPostPrivacyBottomSheet(context, post, timelineTypeEnum);
                    }),
                  if (isPoll == false && post.issueId == null)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: const CommonDivider(),
                    ),
                  if (isPoll == false)
                    listTileItemWidget(AppAssets.editSvg, AppTexts.editPost, onTap: () {
                      Get.back();
                      Get.find<HomeController>().dataAssignmentToUpdatePost(post, timelineTypeEnum);
                    }),
                  if (isPoll == false)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: const CommonDivider(),
                    ),
                  listTileItemWidget(
                      AppAssets.delete, isPoll! ? AppTexts.deletePoll : AppTexts.deletePost,
                      onTap: () {
                    Get.back();
                    Util.deletePoliticianPage(
                        AppTexts.deletePostConfirmation, AppTexts.deletePostDetail, () {
                      Get.back();
                      Get.find<CommonApiController>()
                          .deletePostRequest(post.id!, timelineTypeEnum: timelineTypeEnum);
                    }, forPoliticianDeletion: false);
                  }),
                  if (isPoll == false)
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 4.h),
                      child: const CommonDivider(),
                    ),
                  if (isPoll == false)
                    listTileItemWidget(
                        AppAssets.cross,
                        post.commentStatus == 1
                            ? AppTexts.turnOffComments
                            : AppTexts.turnOnComments, onTap: () {
                      Get.back();
                      Get.find<CommonApiController>().turnOnOffCommentsRequestFunction(
                          post.id!, timelineTypeEnum, post.commentStatus == 1 ? 0 : 1);
                    }),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                ],
              ),
            if ((post.createdBy?.id != Get.find<UserController>().userModel.value.id))
              listTileItemWidget(AppAssets.warning, AppTexts.reportPost, onTap: () {
                Get.back();
                Get.find<CommonApiController>().localReportModel = LocalReportModel();
                Get.find<CommonApiController>().localReportModel?.reportableId = post.id;
                Get.find<CommonApiController>().localReportModel?.reportedToDetails =
                    post.pollModel != null ? post.pollModel?.question : post.description;
                Get.find<CommonApiController>().localReportModel?.reportableType =
                    ReportTypeEnums.Post.name;
                Get.toNamed(routeReport, arguments: {"reportFrom": AppTexts.post});
              }),
            if ((post.createdBy?.id != Get.find<UserController>().userModel.value.id))
              Padding(
                padding: EdgeInsets.symmetric(vertical: 4.h),
                child: const CommonDivider(),
              ),
            if ((post.createdBy?.id != Get.find<UserController>().userModel.value.id))
              listTileItemWidget(AppAssets.blockSvgBlack, AppTexts.block, onTap: () {
                Get.back();
                Util().blockUserPageDialog(
                    post.user!, Get.find<UserController>().userModel.value.id!);
              }),
            WidgetSpacer(
              height: MediaQuery.of(context).padding.bottom + 32.h,
            )
          ],
        ),
      ),
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.only(topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r))),
      elevation: 0,
      isScrollControlled: true,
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
            listTileItemWidget(AppAssets.createCampaign, AppTexts.campaign, onTap: () {}),
            WidgetSpacer(
              height: MediaQuery.of(context).padding.bottom + 15.h,
            )
          ],
        ),
      ),
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.only(topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r))),
      elevation: 0,
      enableDrag: true,
    );
  }

  ///feed post reaction bottom sheet
  static selectedCommentOptionBottomSheet(BuildContext context, GlobalCommentModel commentModel,
      {bool? isPublic = true}) {
    return Get.bottomSheet(
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            listTileItemWidget(AppAssets.comment, AppTexts.reply, onTap: () {
              log("reply on tap");
              try {
                CommentsController commentsController = Get.find<CommentsController>();
                commentsController
                    .commentsHistoryListing.last.commentLocaleModel.value.isLongPress = false;
                commentsController.commentsHistoryListing.last.commentLocaleModel.value.isReply =
                    true;
                commentsController.commentsHistoryListing.last.commentLocaleModel.value.parentId =
                    commentModel.id!;
                commentsController.commentsHistoryListing.last.commentLocaleModel.value.replyingTo =
                    "${commentModel.user?.firstName ?? ""} ${commentModel.user?.lastName ?? ""}";
                Navigator.pop(context);
                commentsController.update();
                FocusScope.of(context).requestFocus();
              } catch (e) {
                log("exception in comment reply from bottom sheet");
              }
            }),
            WidgetSpacer(
              height: 4.h,
            ),
            listTileItemWidget(AppAssets.copy, AppTexts.copyText, onTap: () {
              Navigator.pop(context);
              FlutterClipboard.copy("${commentModel.commentText?.toString()}").then((value) {
                Util.showToast("Copied");
              });
            }),
            Column(
              children: [
                WidgetSpacer(
                  height: 4.h,
                ),
                if (!isPublic! &&
                    commentModel.userId == Get.find<UserController>().userModel.value.id)
                  listTileItemWidget(AppAssets.editSvg, AppTexts.editComment, onTap: () {
                    try {
                      CommentsController commentsController = Get.find<CommentsController>();
                      commentsController.commentsHistoryListing.last.commentLocaleModel.value =
                          CommentModel(
                              id: commentModel.id.toString(),
                              userId: commentModel.userId,
                              postId: commentModel.postId,
                              commentImage: commentModel.commentImage,
                              text: commentModel.commentText,
                              parentId: commentModel.parentId);
                      commentsController.commentsHistoryListing.last.commentTextController.text =
                          commentModel.commentText ?? "";
                      Navigator.pop(context);
                      commentsController.update();
                      FocusScope.of(context).requestFocus();
                    } catch (e) {
                      log("exception in comment reply from bottom sheet");
                    }
                  }),
                if (!isPublic)
                  WidgetSpacer(
                    height: 4.h,
                  ),
                if (commentModel.userId == Get.find<UserController>().userModel.value.id ||
                    Get.find<CommentsController>()
                            .commentsHistoryListing
                            .last
                            .globalTimelineModel
                            ?.userId ==
                        Get.find<UserController>().userModel.value.id)
                  listTileItemWidget(AppAssets.delete, AppTexts.deleteComment, onTap: () {
                    CommentsController commentsController = Get.find<CommentsController>();
                    Navigator.pop(context);
                    commentsController.deleteComment(commentModel.id!,
                        parentId: commentModel.parentId);
                  }),
                WidgetSpacer(
                  height: 4.h,
                ),
                if (Get.find<CommentsController>()
                        .commentsHistoryListing
                        .last
                        .globalTimelineModel
                        ?.createdBy
                        ?.id ==
                    Get.find<UserController>().userModel.value.id)
                  listTileItemWidget(commentModel.status == 1 ? AppAssets.eyeCross : AppAssets.eye,
                      commentModel.status == 1 ? AppTexts.hideComment : AppTexts.showComment,
                      onTap: () {
                    Get.back();
                    Get.find<CommentsController>().hideShowCommentRequest(
                        commentModel.id!, commentModel.status == 1 ? 0 : 1,
                        parentId: commentModel.parentId);
                  }),
              ],
            ),
            if (commentModel.user?.id != Get.find<UserController>().userModel.value.id)
              Column(
                children: [
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  listTileItemWidget(AppAssets.blockSvgBlack, AppTexts.block, onTap: () {
                    Get.back();
                    Util().blockUserPageDialog(
                        commentModel.user!, Get.find<UserController>().userModel.value.id!);
                  }),
                  WidgetSpacer(
                    height: 4.h,
                  ),
                  listTileItemWidget(AppAssets.warning, AppTexts.reportComment, onTap: () {
                    Get.back();
                    Get.find<CommonApiController>().localReportModel = LocalReportModel();
                    Get.find<CommonApiController>().localReportModel?.reportableId =
                        commentModel.id;
                    Get.find<CommonApiController>().localReportModel?.reportedToDetails =
                        commentModel.commentText;
                    Get.find<CommonApiController>().localReportModel?.reportableType =
                        ReportTypeEnums.Comment.name;
                    Get.toNamed(routeReport, arguments: {"reportFrom": AppTexts.comment});
                  }),
                ],
              ),
            WidgetSpacer(
              height: MediaQuery.of(context).padding.bottom + 15.h,
            )
          ],
        ),
      ),
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.only(topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r))),
      elevation: 0,
      enableDrag: true,
    );
  }

  static Widget listTileItemWidget(String iconPath, String title, {Function()? onTap}) {
    return ListTile(
      onTap: onTap,
      dense: true,
      contentPadding: EdgeInsets.zero,
      horizontalTitleGap: 12.w,
      minLeadingWidth: 26.w,
      leading: SvgPicture.asset(
        iconPath,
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
  static editPostPrivacyBottomSheet(
      BuildContext context, GlobalTimelineModel post, TimelineTypeEnums timelineTypeEnum) {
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
                Container(
                  margin: EdgeInsets.only(right: 16.w),
                  child: GestureDetector(
                      onTap: () {
                        Get.back();
                      },
                      child: SvgPicture.asset(AppAssets.cross)),
                ),
                Text(
                  AppTexts.editPrivacy,
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 6.h,
            ),
            CreatePostPrivacyWidget(
              borderColor: Colors.transparent,
              horizontalPadding: 0,
              globalTimelineModel: post,
              fromUpdate: true,
              timelineTypeEnum: timelineTypeEnum,
            ),
            WidgetSpacer(
              height: MediaQuery.of(context).padding.bottom + 15.h,
            )
          ],
        ),
      ),
      backgroundColor: AppColors.background,
      shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.only(topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r))),
      elevation: 0,
      enableDrag: true,
    );
  }

  void deleteOwner() {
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
              OwnerShipItem(
                  onTap: () {
                    Get.back();
                    transferOwnerShip();
                  },
                  svg: AppAssets.delete,
                  heading: AppTexts.deleteOwner,
                  secLine: AppTexts.youWillAskedToTransferOwnership),
              WidgetSpacer(
                height: Platform.isIOS ? 28.h : 15.h,
              )
            ],
          ),
        );
      }),
    );
  }

  void deleteAdmin() {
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
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            WidgetSpacer(
              height: 8.h,
            ),
            // OwnerShipItem(
            //   onTap: () {},
            //   svg: AppAssets.delete,
            //   heading: AppTexts.deleteAdmin,
            // ),
            OwnerShipItem(
              onTap: () {
                Get.back();
                transferOwnerShip();
              },
              svg: AppAssets.transfer,
              heading: AppTexts.transferOwner,
            ),
            WidgetSpacer(
              height: Platform.isIOS ? 32.h : 16.h,
            )
          ],
        );
      }),
    );
  }

  void transferOwnerShip() {
    int choosenIndex = 0;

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
                AppTexts.transferOwner,
                style: AppTextStyle.headingH6,
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              ListView.builder(
                itemCount: 2,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      AdminListItem(
                        showBorder: false,
                        showIcon: false,
                        selectIndex: choosenIndex == index,
                        textStyle: AppTextStyle.bodyNormalRegular,
                        name: adminName[index],
                        imageUrl: "",
                        transferOnTap: () {
                          log("message");
                          setState(() {
                            choosenIndex = index;
                          });
                          Future.delayed(const Duration(milliseconds: 500), () {
                            Get.back();
                            transferOwnerShipConfirm();
                          });
                          //  Get.back();
                        },
                      ),
                      if (index != 2 - 1)
                        WidgetSpacer(
                          height: 5.h,
                        ),
                      if (index != 2 - 1) const CommonDivider(),
                      if (index != 2 - 1)
                        WidgetSpacer(
                          height: 10.h,
                        ),
                    ],
                  );
                },
              ),
              WidgetSpacer(
                height: Platform.isIOS ? 28.h : 15.h,
              )
            ],
          ),
        );
      }),
    );
  }

  static void deletePoliticianPage(String title, String detail, Function() removeOnTap,
      {bool forPoliticianDeletion = true}) {
    Get.dialog(
      AlertDialog(
        alignment: Alignment.center,
        actionsPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(8.r),
          ),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 22.w),
        content: StatefulBuilder(builder: (context, StateSetter setState) {
          return Container(
            color: AppColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: AppTextStyle.headingsH5,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  detail,
                  style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
                ),
              ],
            ),
          );
        }),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButtonWidget(
                label: AppTexts.remove,
                onTap: removeOnTap,
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.statesError500),
              ),
              WidgetSpacer(
                width: 8.w,
              ),
              TextButtonWidget(
                label: AppTexts.keepIt,
                onTap: () {
                  Get.back();
                  if (forPoliticianDeletion) {
                    Get.find<PoliticianController>().isAdminSelect.value = false;
                    Get.find<PoliticianController>().update();
                  }
                },
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
              ),
            ],
          )
        ],
      ),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      barrierDismissible: true,
    );
  }

  static void addNewPositionOnIssue({bool? isUpdate = false}) {
    Get.dialog(
      AlertDialog(
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(8.r),
          ),
        ),
        content: StatefulBuilder(builder: (context, StateSetter setState) {
          return GetBuilder<CommonApiController>(builder: (commonApiController) {
            return Container(
              width: 335.w,
              // height: 40.h,
              color: AppColors.white,
              child: Form(
                key: commonApiController.issueFormKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        isUpdate!
                            ? (commonApiController.positionOnIssueLocal?.value.title ?? "")
                            : AppTexts.addIssue,
                        style: AppTextStyle.headingsH5,
                      ),
                      // WidgetSpacer(
                      //   height: 16.h,
                      // ),
                      // CommonTextFieldNewWithLabel(
                      //     outerLabelText: '',
                      //     showLabel: false,
                      //     initialText: commonApiController
                      //         .positionOnIssueLocal?.value.title,
                      //     hintText: AppTexts.issueTitleHint,
                      //     contentPadding: EdgeInsets.symmetric(
                      //         horizontal: 12.w, vertical: 12.h),
                      //     onSaved: (value) {
                      //       commonApiController
                      //           .positionOnIssueLocal?.value.title = value;
                      //       commonApiController.update();
                      //     },
                      //     onChanged: (value) {
                      //       commonApiController
                      //           .positionOnIssueLocal?.value.title = value;
                      //       commonApiController.update();
                      //     },
                      //     validator: (value) {
                      //       return simpleValidator(value, null);
                      //     },
                      //     filled: false),

                      ///position o issue title text field
                      PositionOnIssuesTitleField(
                        controller: commonApiController.issueTitle,
                        outerLabelText: AppTexts.position,
                        isRequired: true,
                        showLabel: true,
                        hintText: AppTexts.issueTitleHint,
                        onSaved: (String? newValue) {},
                        onChanged: (String? newValue) {},
                        onItemSubmitted: (PositionOnIssueLocal value) {
                          commonApiController.positionOnIssueLocal?.value.generalIssueId = value.id;
                          commonApiController.positionOnIssueLocal?.value.orderId =
                              value.orderId ?? commonApiController.positionOnIssues.length + 1;
                          commonApiController.positionOnIssueLocal?.value.isGeneral =
                              value.isGeneral;
                          commonApiController.issueTitle.text = value.title ?? "";
                          commonApiController.update();
                        },
                        validator: (value) {
                          return simpleValidator(value, null);
                        },
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      CommonTextFieldNewWithLabel(
                          outerLabelText: '',
                          showLabel: false,
                          initialText: commonApiController
                              .positionOnIssueLocal?.value.description?.description,
                          hintText: AppTexts.writeYourPositionOnThisIssue,
                          maxLines: 5,
                          minLines: 5,
                          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {
                            commonApiController.positionOnIssueLocal?.value.description ??=
                                IssueDescription();
                            commonApiController
                                .positionOnIssueLocal?.value.description?.description = value;
                            commonApiController.update();
                          },
                          validator: (value) {
                            return simpleValidator(value, null);
                          },
                          onChanged: (value) {
                            commonApiController.positionOnIssueLocal?.value.description ??=
                                IssueDescription();
                            commonApiController
                                .positionOnIssueLocal?.value.description?.description = value;
                            commonApiController.update();
                          },
                          filled: false),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                    ],
                  ),
                ),
              ),
            );
          });
        }),
        actions: [
          GetBuilder<CommonApiController>(builder: (commonApiController) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButtonWidget(
                    label: AppTexts.cancel,
                    onTap: () {
                      Get.back();
                    },
                    textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
                  ),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  TextButtonWidget(
                    label: AppTexts.save,
                    onTap: () {
                      if (commonApiController.issueFormKey.currentState!.validate()) {
                        if (!isUpdate!) {
                          commonApiController.issueFormKey.currentState!.save();
                          commonApiController.positionOnIssueLocal?.value.orderId =
                              commonApiController.positionOnIssues.length + 1;
                          commonApiController.positionOnIssueLocal?.value.isGeneral =
                              commonApiController.positionOnIssueLocal?.value.isGeneral;
                          commonApiController.positionOnIssueLocal?.value.pageId =
                              commonApiController.pageId;
                          commonApiController.positionOnIssueLocal?.value.title =
                              commonApiController.issueTitle.text;
                          log("description => ${commonApiController.positionOnIssueLocal?.value.description?.description}");
                          commonApiController.createCustomIssueRequest(
                              commonApiController.positionOnIssueLocal!.value);
                        } else {
                          log("in update request");
                          commonApiController.issueFormKey.currentState!.save();
                          commonApiController.positionOnIssueLocal?.value.orderId =
                              commonApiController.positionOnIssues.length + 1;
                          commonApiController.updateCustomIssueRequest(
                              commonApiController.positionOnIssueLocal!.value,
                              isCustom:
                                  commonApiController.positionOnIssueLocal?.value.isGeneral == 1
                                      ? false
                                      : true);
                        }
                      }
                    },
                    textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
                  ),
                ],
              ),
            );
          })
        ],
        actionsPadding: EdgeInsets.symmetric(vertical: 16.h),
      ),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      barrierDismissible: true,
    );
  }

  static void addGeneralPositionComment(String title, PositionOnIssueLocal positionOnIssueLocal) {
    Get.dialog(
      AlertDialog(
          alignment: Alignment.center,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
          ),
          content: StatefulBuilder(builder: (context, StateSetter setState) {
            return GetBuilder<CommonApiController>(builder: (commonApiController) {
              return Container(
                width: 335.w,
                color: AppColors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: AppTextStyle.headingsH5,
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    CommonTextFieldNewWithLabel(
                        outerLabelText: '',
                        showLabel: false,
                        initialText: positionOnIssueLocal.description?.description,
                        hintText: AppTexts.writeYourPositionOnThisIssue,
                        maxLines: 5,
                        minLines: 5,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                        onSaved: (value) {
                          if (value.toString().trim().isNotEmpty) {
                            commonApiController
                                .positionOnIssueLocal?.value.description?.description = value!;
                            commonApiController.update();
                          }
                        },
                        validator: (value) {
                          return simpleValidator(value, null);
                        },
                        onChanged: (value) {
                          if (value.toString().trim().isNotEmpty) {
                            commonApiController
                                .positionOnIssueLocal?.value.description?.description = value!;
                            commonApiController.update();
                          }
                        },
                        filled: false),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButtonWidget(
                          label: AppTexts.cancel,
                          onTap: () {
                            Get.back();
                          },
                          textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
                        ),
                        WidgetSpacer(
                          width: 8.w,
                        ),
                        TextButtonWidget(
                          label: AppTexts.save,
                          onTap: () {
                            commonApiController.updateCustomIssueRequest(positionOnIssueLocal,
                                isCustom: false);
                          },
                          textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
                        ),
                      ],
                    )
                  ],
                ),
              );
            });
          })),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      barrierDismissible: true,
    );
  }

  static void transferOwnerShipConfirm() {
    Get.dialog(
      AlertDialog(
          alignment: Alignment.center,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
          ),
          content: StatefulBuilder(builder: (context, StateSetter setState) {
            return Container(
              width: 335.w,
              color: AppColors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    AppTexts.areYouSure,
                    style: AppTextStyle.headingsH5,
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.ownershipWarning,
                    style:
                        AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      TextButtonWidget(
                        label: AppTexts.cancel,
                        onTap: () {
                          Get.back();
                          Get.find<PoliticianController>().isAdminSelect.value = false;
                          Get.find<PoliticianController>().update();
                        },
                        textStyle:
                            AppTextStyle.bodySmallBold.copyWith(color: AppColors.statesError500),
                      ),
                      WidgetSpacer(
                        width: 8.w,
                      ),
                      TextButtonWidget(
                        label: AppTexts.transferOwner,
                        onTap: () {
                          Get.back();
                          Get.find<PoliticianController>().isAdminSelect.value = false;
                          Get.find<PoliticianController>().update();
                          Util.showToast(AppTexts.transferOwnershipRequestSubmission);
                        },
                        textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
                      ),
                    ],
                  )
                ],
              ),
            );
          })),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      barrierDismissible: true,
    );
  }

  static void notificationPagesSort() {
    Get.bottomSheet(
      ignoreSafeArea: false,
      isDismissible: true,
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 200),
      exitBottomSheetDuration: const Duration(milliseconds: 200),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      backgroundColor: AppColors.white,
      enableDrag: false,
      shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.only(topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r))),
      StatefulBuilder(builder: (context, StateSetter setState) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                AppTexts.sortNotificationBy,
                style: AppTextStyle.headingH6,
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              // NotificationSheetTile(
              //   iconUrl: AppAssets.profileBorder,
              //   heading: AppTexts.myProfile,
              //   onTap: () {},
              // ),
              NotificationSheetTile(
                iconUrl: AppAssets.politicianIcon,
                heading: AppTexts.politician,
                onTap: () {
                  Get.back();
                  notificationSortFilter(AppTexts.politicians, PageTypeEnums.Politician.name);
                },
              ),
              NotificationSheetTile(
                iconUrl: AppAssets.partyIcon,
                heading: AppTexts.party,
                onTap: () {
                  Get.back();
                  notificationSortFilter(AppTexts.party, PageTypeEnums.Political_Party.name);
                },
              ),
              NotificationSheetTile(
                iconUrl: AppAssets.organizationIcon,
                heading: AppTexts.organization,
                onTap: () {
                  Get.back();
                  notificationSortFilter(AppTexts.organization, PageTypeEnums.Organization.name);
                },
              ),
              NotificationSheetTile(
                iconUrl: AppAssets.vendorIcon,
                heading: AppTexts.vendor,
                onTap: () {
                  Get.back();
                  notificationSortFilter(AppTexts.vendor, PageTypeEnums.Business.name);
                },
              ),
              NotificationSheetTile(
                iconUrl: AppAssets.calenderIconSvg,
                heading: AppTexts.events,
                onTap: () {
                  Get.back();
                  notificationSortFilter(AppTexts.events, PageTypeEnums.Event.name);
                },
              ),
              WidgetSpacer(
                height: Platform.isIOS ? 28.h : 15.h,
              )
            ],
          ),
        );
      }),
    );
  }

  static void notificationSortFilter(
    String filterHeading,
    String pageName,
  ) {
    Get.bottomSheet(
      ignoreSafeArea: false,
      isDismissible: true,
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 200),
      exitBottomSheetDuration: const Duration(milliseconds: 200),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      backgroundColor: AppColors.white,
      enableDrag: false,
      shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.only(topLeft: Radius.circular(16.r), topRight: Radius.circular(16.r))),
      StatefulBuilder(builder: (context, StateSetter setState) {
        return GetBuilder<NotificationController>(builder: (notificationController) {
          return GetBuilder<UserController>(builder: (userController) {
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    filterHeading,
                    style: AppTextStyle.headingH6,
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  if (pageName == PageTypeEnums.Politician.name)
                    ListView.builder(
                      itemCount: userController.politicianList?.length ?? 0,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: CommonRadioTile(
                            isImageRequired: false,
                            selectedValue:
                                notificationController.selectedSortFilter.value.isNotEmpty
                                    ? notificationController.selectedSortFilter.value
                                    : "",
                            radioButtonValue:
                                userController.politicianList?[index].displayName ?? "",
                            onPressed: () {
                              notificationController.notifications = null;
                              notificationController.localNotificationFilter.value.entityId =
                                  userController.politicianList?[index].id;
                              notificationController.localNotificationFilter.value.entityName =
                                  PageTypeEnums.Politician.name;
                              notificationController.update();
                              notificationController.getNotificationsListingRequest(
                                  updatePage: false);
                              notificationController.updateSelectSortFilter(
                                  userController.politicianList?[index].displayName ?? "");
                              Get.back();
                            },
                          ),
                        );
                      },
                    ),
                  if (pageName == PageTypeEnums.Political_Party.name)
                    ListView.builder(
                      itemCount: userController.partyList?.length ?? 0,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: CommonRadioTile(
                            isImageRequired: false,
                            selectedValue:
                                notificationController.selectedSortFilter.value.isNotEmpty
                                    ? notificationController.selectedSortFilter.value
                                    : "",
                            radioButtonValue: userController.partyList?[index].displayName ?? "",
                            onPressed: () {
                              notificationController.notifications = null;
                              notificationController.localNotificationFilter.value.entityId =
                                  userController.partyList?[index].id;
                              notificationController.localNotificationFilter.value.entityName =
                                  PageTypeEnums.Political_Party.name.replaceAll("_", " ");
                              notificationController.update();
                              notificationController.getNotificationsListingRequest(
                                  updatePage: false);
                              notificationController.updateSelectSortFilter(
                                  userController.partyList?[index].displayName ?? "");
                              Get.back();
                            },
                          ),
                        );
                      },
                    ),
                  if (pageName == PageTypeEnums.Organization.name)
                    ListView.builder(
                      itemCount: userController.organizationList?.length ?? 0,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: CommonRadioTile(
                            isImageRequired: false,
                            selectedValue:
                                notificationController.selectedSortFilter.value.isNotEmpty
                                    ? notificationController.selectedSortFilter.value
                                    : "",
                            radioButtonValue:
                                userController.organizationList?[index].displayName ?? "",
                            onPressed: () {
                              notificationController.notifications = null;
                              notificationController.localNotificationFilter.value.entityId =
                                  userController.organizationList?[index].id;
                              notificationController.localNotificationFilter.value.entityName =
                                  PageTypeEnums.Organization.name;
                              notificationController.update();

                              notificationController.getNotificationsListingRequest(
                                  updatePage: false);
                              notificationController.updateSelectSortFilter(
                                  userController.organizationList?[index].displayName ?? "");
                              Get.back();
                            },
                          ),
                        );
                      },
                    ),
                  if (pageName == PageTypeEnums.Business.name)
                    ListView.builder(
                      itemCount: userController.businessList?.length ?? 0,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: CommonRadioTile(
                            isImageRequired: false,
                            selectedValue:
                                notificationController.selectedSortFilter.value.isNotEmpty
                                    ? notificationController.selectedSortFilter.value
                                    : "",
                            radioButtonValue: userController.businessList?[index].displayName ?? "",
                            onPressed: () {
                              notificationController.notifications = null;
                              notificationController.localNotificationFilter.value.entityId =
                                  userController.businessList?[index].id;
                              notificationController.localNotificationFilter.value.entityName =
                                  PageTypeEnums.Business.name;
                              notificationController.update();
                              notificationController.getNotificationsListingRequest(
                                  updatePage: false);
                              notificationController.updateSelectSortFilter(
                                  userController.businessList?[index].displayName ?? "");
                              Get.back();
                            },
                          ),
                        );
                      },
                    ),
                  if (pageName == PageTypeEnums.Event.name)
                    ListView.builder(
                      itemCount: userController.eventList?.length ?? 0,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 12.h),
                          child: CommonRadioTile(
                            isImageRequired: false,
                            selectedValue:
                                notificationController.selectedSortFilter.value.isNotEmpty
                                    ? notificationController.selectedSortFilter.value
                                    : "",
                            radioButtonValue: userController.eventList?[index].displayName ?? "",
                            onPressed: () {
                              notificationController.notifications = null;
                              notificationController.localNotificationFilter.value.entityId =
                                  userController.eventList?[index].id;
                              notificationController.localNotificationFilter.value.entityName =
                                  PageTypeEnums.Event.name;
                              notificationController.update();
                              notificationController.getNotificationsListingRequest(
                                  updatePage: false);
                              notificationController.updateSelectSortFilter(
                                  userController.eventList?[index].displayName ?? "");

                              Get.back();
                            },
                          ),
                        );
                      },
                    ),
                  WidgetSpacer(
                    height: Platform.isIOS ? 28.h : 15.h,
                  )
                ],
              ),
            );
          });
        });
      }),
    );
  }

  static void chooseProfileToCommentFrom() {
    Get.dialog(
        AlertDialog(
          backgroundColor: AppColors.background,
          alignment: Alignment.center,
          shadowColor: Colors.transparent,
          clipBehavior: Clip.none,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
          ),
          content: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(vertical: 0.h),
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
                  height: 68.h * 2,
                  width: Get.width,
                  child: ListView.builder(
                    physics: const ScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
// ListTile(
//   contentPadding: EdgeInsets.symmetric(vertical: 8.h),
//   dense: true,
//   onTap: () {
//     ///TODO of account selection for post
//   },
//   leading: CommonCacheNetworkLetter(
//     imgUrl:
//         "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGh1bWFufGVufDB8fDB8fHww&auto=format&fit=crop&w=800&q=60",
//     height: 40.w,
//     width: 40.w,
//     showPendingWidget: true,
//     isPending: index == 1 ? true : false,
//     secImage: index == 1 ? AppAssets.commentSvg : null,
//   ),
//   title: Column(
//     crossAxisAlignment: CrossAxisAlignment.start,
//     children: [
//       Text(
//         "Cory Skinner",
//         style: AppTextStyle.bodyNormalRegular
//             .copyWith(fontSize: 16.sp),
//       ),
//       Text(
//         "Address",
//         style: AppTextStyle.bodySmallRegular
//             .copyWith(color: AppColors.generalSecondary),
//       ),
//     ],
//   ),
//   trailing: CommonCheckboxButton(
//     onTap: null,
//     svg: AppAssets.check,
//     showBorder: false,
//     fillColor:
//         index == 0 ? AppColors.primary : Colors.transparent,
//     boxShape: BoxShape.circle,
//     splashRadius: 20,
//     height: 24.h,
//     width: 24.w,
//   ),
// ),
                          Padding(
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    CommonCacheNetworkLetter(
                                      imgUrl:
                                          "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGh1bWFufGVufDB8fDB8fHww&auto=format&fit=crop&w=800&q=60",
                                      height: 40.w,
                                      width: 40.w,
                                      isPending: index == 1 ? true : false,
                                      secImage: index == 1 ? AppAssets.commentSvg : null,
                                    ),
                                    WidgetSpacer(
                                      width: 16.w,
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Cory Skinner",
                                          style: AppTextStyle.bodyNormalRegular
                                              .copyWith(fontSize: 16.sp),
                                        ),
                                        Text(
                                          "Address",
                                          style: AppTextStyle.bodySmallRegular
                                              .copyWith(color: AppColors.generalSecondary),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                CommonCheckboxButton(
                                  onTap: null,
                                  svg: AppAssets.check,
                                  showBorder: false,
                                  fillColor: index == 0 ? AppColors.primary : Colors.transparent,
                                  boxShape: BoxShape.circle,
                                  splashRadius: 20,
                                  height: 24.h,
                                  width: 24.w,
                                )
                              ],
                            ),
                          ),

                          const CommonDivider(),
                        ],
                      );
                    },
                    itemCount: 2,
                  ),
                )
              ],
            ),
          ),
        ),
        barrierColor: AppColors.generalPrimary.withOpacity(0.6),
        barrierDismissible: true);
  }

  static void editProfilePicture(
    String title,
    Function() cameraOnTap,
    Function() galleryOnTap, {
    Function()? removeOnTap,
    String? closeText,
  }) {
    Get.bottomSheet(
      ignoreSafeArea: false,
      isDismissible: true,
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 200),
      exitBottomSheetDuration: const Duration(milliseconds: 200),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      backgroundColor: AppColors.white,
      enableDrag: false,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16.r),
        topRight: Radius.circular(16.r),
      )),
      StatefulBuilder(builder: (context, StateSetter setState) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Container(
                    margin: EdgeInsets.only(right: 16.w),
                    child: GestureDetector(
                        onTap: () {
                          Get.back();
                        },
                        child: SvgPicture.asset(AppAssets.cross)),
                  ),
                  Text(
                    title,
                    style: AppTextStyle.headingH6,
                  ),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  EditProfilePic(
                    iconUrl: AppAssets.cross,
                    heading: closeText ?? AppTexts.remove,
                    onTap: removeOnTap ??
                        () {
                          Get.back();
                        },
                  ),
                  EditProfilePic(
                    iconUrl: AppAssets.camera,
                    heading: AppTexts.camera,
                    onTap: cameraOnTap,
                  ),
                  EditProfilePic(
                    iconUrl: AppAssets.gallerySvg,
                    heading: AppTexts.gallery,
                    onTap: galleryOnTap,
                  ),
                ],
              ),
              WidgetSpacer(
                height: Platform.isIOS ? 32.h : 15.h,
              )
            ],
          ),
        );
      }),
    );
  }

  static void closeAppDialog() {
    Get.dialog(
      AlertDialog(
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(8.r),
          ),
        ),
        content: StatefulBuilder(builder: (context, StateSetter setState) {
          return Container(
            width: 335.w,
            color: AppColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppTexts.exitApp,
                  style: AppTextStyle.headingsH5.copyWith(fontSize: 22.sp),
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.doYouWantToExitThisApp,
                  style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
                ),
              ],
            ),
          );
        }),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButtonWidget(
                label: AppTexts.cancel,
                onTap: () {
                  Get.back();
                  Get.back();
                },
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.statesError500),
              ),
              WidgetSpacer(
                width: 10.w,
              ),
              TextButtonWidget(
                label: AppTexts.yes,
                onTap: () {
                  SystemNavigator.pop();
                },
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
              ),
            ],
          ),
          WidgetSpacer(
            height: 10.h,
          ),
        ],
      ),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      barrierDismissible: true,
    );
  }

  static void jobAddEducation() {
    GlobalKey<FormState> formKey = GlobalKey();
    Get.dialog(
        AlertDialog(
          backgroundColor: AppColors.background,
          // alignment: Alignment.center,
          contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          shadowColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
          ),
          content: GetBuilder<JobBoardController>(builder: (jobController) {
            return SizedBox(
              width: 390.w,
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      AppTexts.addEducation,
                      style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp),
                    ),
                    WidgetSpacer(
                      height: 12.h,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: CommonDropdownFormField(
                            value: null,
                            label: AppTexts.startYear,
                            isRequired: true,
                            hintText: Text(
                              AppTexts.startYear,
                              style: AppTextStyle.bodyNormalRegular
                                  .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                            ),
                            items: years
                                .map((String item) => DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item,
                                        style: AppTextStyle.bodyNormalRegular,
                                      ),
                                    ))
                                .toList(),
                            validator: (value) {
                              return simpleValidator(value, null);
                            },
                            onSaved: (value) {
                              if (value != null) {
                                jobController.localJobEducation.value.startYear = value;
                                jobController.update();
                              }
                              return null;
                            },
                            onChanged: (dynamic value) {
                              if (value != null) {
                                jobController.localJobEducation.value.startYear = value;
                                jobController.localJobEducation.value.endYear = null;
                                // Get.find<AppConfigController>()
                                //     .getEndYearList(int.parse(value));
                                jobController.update();
                              }
                              return null;
                            },
                          ),
                        ),
                        WidgetSpacer(
                          width: 8.w,
                        ),
                        Expanded(
                          child: CommonDropdownFormField(
                            value: null,
                            label: AppTexts.endYear,
                            isRequired: true,
                            hintText: Text(
                              AppTexts.endYear,
                              style: AppTextStyle.bodyNormalRegular
                                  .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                            ),
                            items: years
                                .map((String item) => DropdownMenuItem<String>(
                                      value: item,
                                      child: Text(
                                        item,
                                        style: AppTextStyle.bodyNormalRegular,
                                      ),
                                    ))
                                .toList(),
                            validator: (value) {
                              return simpleValidator(value, null);
                            },
                            onSaved: (value) {
                              if (value != null) {
                                jobController.localJobEducation.value.endYear = value;
                                jobController.update();
                              }
                              return null;
                            },
                            onChanged: (dynamic value) {
                              if (value != null) {
                                jobController.localJobEducation.value.startYear = value;
                                jobController.update();
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    WidgetSpacer(
                      height: 12.h,
                    ),
                    Row(
                      children: [
                        CommonCheckboxButton(
                          onTap: () {
                            if (jobController.localJobEducation.value.iStillStudy == true) {
                              jobController.localJobEducation.value.iStillStudy = false;
                            } else {
                              jobController.localJobEducation.value.iStillStudy = true;
                            }
                            jobController.update();
                          },
                          svg: AppAssets.check,
                          // showBorder: false,
                          // fillColor: AppColors.primary,
                          showBorder:
                              jobController.localJobEducation.value.iStillStudy! ? false : true,
                          fillColor: jobController.localJobEducation.value.iStillStudy!
                              ? AppColors.primary
                              : AppColors.background,
                          boxShape: BoxShape.circle,
                          splashRadius: 20,
                          height: 24.h,
                          width: 24.w,
                        ),
                        WidgetSpacer(
                          width: 8.w,
                        ),
                        GestureDetector(
                          onTap: () {
                            if (jobController.localJobEducation.value.iStillStudy == true) {
                              jobController.localJobEducation.value.iStillStudy = false;
                            } else {
                              jobController.localJobEducation.value.iStillStudy = true;
                            }
                            jobController.update();
                          },
                          child: Text(
                            AppTexts.iStillStudyHere,
                            style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    CommonTextFieldNewWithLabel(
                        outerLabelText: AppTexts.degreeName,
                        isRequired: true,
                        hintText: "e.g. Lawyer",
                        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                        onSaved: (value) {
                          jobController.localJobEducation.value.degreeName = value;
                        },
                        validator: (value) {
                          return simpleValidator(value, null);
                        },
                        onChanged: (value) {
                          jobController.localJobEducation.value.degreeName = value;
                        },
                        filled: false),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    CommonTextFieldNewWithLabel(
                        outerLabelText: AppTexts.instituteName,
                        isRequired: true,
                        hintText: "e.g. Yale",
                        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                        onSaved: (value) {
                          jobController.localJobEducation.value.instituteName = value;
                        },
                        validator: (value) {
                          return simpleValidator(value, null);
                        },
                        onChanged: (value) {
                          jobController.localJobEducation.value.instituteName = value;
                        },
                        filled: false),
                    WidgetSpacer(
                      height: 24.h,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: MainButton(
                            title: AppTexts.addEducation,
                            isActive: true,
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            titleStyle: AppTextStyle.bodyNormalBold
                                .copyWith(fontSize: 16.sp, color: AppColors.background),
                            onTap: () {
                              jobController.addEducationToList();
                              // if (formKey.currentState!.validate()) {
                              //   formKey.currentState!.save();
                              //   log(jobController.localJobEducation.value.toString());
                              //   log(jobController.localJobEducation.value.instituteName ??
                              //       "");
                              //   log(jobController.localJobEducation.value.degreeName ??
                              //       "");
                              //
                              //
                              //   // Get.back();
                              // }

                              //   Get.toNamed(routeApplyJob);
                            },
                          ),
                        ),
                        WidgetSpacer(
                          width: 8.w,
                        ),
                        CommonIconButton(
                          svg: AppAssets.delete,
                          onTap: () {},
                          iconColor: AppColors.generalPrimary,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
        barrierColor: AppColors.generalPrimary.withOpacity(0.6),
        barrierDismissible: true);
  }

  static void jobAddExperience() {
    Get.dialog(
        AlertDialog(
          backgroundColor: AppColors.background,
          contentPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          shadowColor: Colors.transparent,
          insetPadding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(
              Radius.circular(8.r),
            ),
          ),
          content: SizedBox(
            width: 390.w,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppTexts.addExperience,
                  style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp),
                ),
                WidgetSpacer(
                  height: 12.h,
                ),
                CommonDropdownFormField(
                  value: null,
                  label: AppTexts.startYear,
                  isRequired: true,
                  hintText: Text(
                    AppTexts.startYear,
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: years
                      .map((String item) => DropdownMenuItem<String>(
                            value: item,
                            child: Text(
                              item,
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  onSaved: (value) {
                    if (value != null) {
                      // politicianController
                      //     .localVolunteerExperienceModel.value.startYear = value;
                      // politicianController.update();
                    }
                    return null;
                  },
                  onChanged: (dynamic value) {
                    if (value != null) {
                      // politicianController
                      //     .localVolunteerExperienceModel.value.startYear = value;
                      // politicianController
                      //     .localVolunteerExperienceModel.value.endYear = null;
                      // Get.find<AppConfigController>()
                      //     .getEndYearList(int.parse(value));
                      // politicianController.update();
                    }
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 12.h,
                ),
                Row(
                  children: [
                    CommonCheckboxButton(
                      onTap: () {
                        // partyController.localAddParty.value.isAmericanCitizen =
                        // !partyController.localAddParty.value.isAmericanCitizen!;
                        // partyController.update();
                      },
                      svg: AppAssets.check,
                      showBorder: false,
                      fillColor: AppColors.primary,
                      boxShape: BoxShape.circle,
                      splashRadius: 20,
                      height: 24.h,
                      width: 24.w,
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    GestureDetector(
                      onTap: () {
                        // partyController.localAddParty.value.isAmericanCitizen =
                        // !partyController.localAddParty.value.isAmericanCitizen!;
                        // partyController.update();
                      },
                      child: Text(
                        AppTexts.iStillWorkHere,
                        style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                      ),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.description,
                    isRequired: true,
                    hintText: "e.g. Lawyer",
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {},
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {},
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.organizationName,
                    isRequired: true,
                    hintText: "e.g. Yale",
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {},
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {},
                    filled: false),
                WidgetSpacer(
                  height: 24.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: MainButton(
                        title: AppTexts.addExperience,
                        isActive: true,
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        titleStyle: AppTextStyle.bodyNormalBold
                            .copyWith(fontSize: 16.sp, color: AppColors.background),
                        onTap: () {
                          Get.toNamed(routeApplyJob);
                        },
                      ),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    CommonIconButton(
                      svg: AppAssets.delete,
                      onTap: () {},
                      iconColor: AppColors.generalPrimary,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        barrierColor: AppColors.generalPrimary.withOpacity(0.6),
        barrierDismissible: true);
  }

  static void jobLocationFilter(Widget form) {
    Get.bottomSheet(
      ignoreSafeArea: true,
      isDismissible: true,
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 200),
      exitBottomSheetDuration: const Duration(milliseconds: 200),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      backgroundColor: AppColors.white,
      enableDrag: true,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topLeft: Radius.circular(16.r),
        topRight: Radius.circular(16.r),
      )),
      SafeArea(
        child: StatefulBuilder(builder: (context, StateSetter setState) {
          return SizedBox(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WidgetSpacer(
                    height: 20.h,
                  ),
                  Container(
                    child: form,
                  ),
                  WidgetSpacer(
                    height: Platform.isIOS ? 32.h : 15.h,
                  )
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  void jobTypeFilter() {
    int choosenIndex = 0;

    Get.bottomSheet(
      ignoreSafeArea: false,
      isDismissible: true,
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 200),
      exitBottomSheetDuration: const Duration(milliseconds: 200),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topRight: Radius.circular(16.r),
        topLeft: Radius.circular(16.r),
      )),
      enableDrag: false,
      StatefulBuilder(builder: (context, StateSetter setState) {
        return GetBuilder<JobBoardController>(builder: (jobController) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                GestureDetector(
                  onTap: () {
                    Get.back();
                  },
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 8.h),
                    child: Row(
                      children: [
                        SvgPicture.asset(AppAssets.cross),
                        WidgetSpacer(
                          width: 20.w,
                        ),
                        Text(
                          AppTexts.jobType,
                          style: AppTextStyle.headingH6,
                        ),
                      ],
                    ),
                  ),
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                ListView.builder(
                  itemCount: Get.find<AppConfigController>().covertMapIntoList().length,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        JobTypeData(
                          showBorder: false,
                          showIcon: false,
                          selectIndex: choosenIndex == index,
                          textStyle: AppTextStyle.bodyNormalRegular,
                          name: Get.find<AppConfigController>()
                                  .covertMapIntoList()[index]
                                  .replaceAll('_', ' ')
                                  .capitalizeFirst ??
                              "",
                          transferOnTap: () {
                            setState(() {
                              jobController.jobSearchModel.value.jobType =
                                  Get.find<AppConfigController>().covertMapIntoList()[index];
                              jobController.update();
                              choosenIndex = index;
                            });
                            jobController.searchFromJobs();
                            Get.back();
                          },
                        ),
                        if (index != Get.find<AppConfigController>().covertMapIntoList().length - 1)
                          WidgetSpacer(
                            height: 5.h,
                          ),
                        if (index != Get.find<AppConfigController>().covertMapIntoList().length - 1)
                          const CommonDivider(),
                        if (index != Get.find<AppConfigController>().covertMapIntoList().length - 1)
                          WidgetSpacer(
                            height: 10.h,
                          ),
                      ],
                    );
                  },
                ),
                WidgetSpacer(
                  height: Platform.isIOS ? 28.h : 15.h,
                )
              ],
            ),
          );
        });
      }),
    );
  }

  void issueSortPostBy(Function() likesSortingOnTap, Function() commentsSortingOnTap,
      Function() mostRecentSortingOnTap,
      {int? currentIndex = 0}) {
    Get.bottomSheet(
      ignoreSafeArea: false,
      isDismissible: true,
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 200),
      exitBottomSheetDuration: const Duration(milliseconds: 200),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topRight: Radius.circular(16.r),
        topLeft: Radius.circular(16.r),
      )),
      enableDrag: false,
      StatefulBuilder(builder: (context, StateSetter setState) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 8.h),
                  child: Row(
                    children: [
                      SvgPicture.asset(AppAssets.cross),
                      WidgetSpacer(
                        width: 20.w,
                      ),
                      Text(
                        AppTexts.sortPostBy,
                        style: AppTextStyle.headingH6,
                      ),
                    ],
                  ),
                ),
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              ListView.builder(
                itemCount: sortPostBy.length,
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return Column(
                    children: [
                      JobTypeData(
                        showBorder: false,
                        showIcon: false,
                        selectIndex: currentIndex == index,
                        textStyle: AppTextStyle.bodyNormalRegular,
                        name: sortPostBy[index],
                        transferOnTap: () {
                          if (index == 0) {
                            mostRecentSortingOnTap();
                          } else if (index == 1) {
                            likesSortingOnTap();
                          } else {
                            commentsSortingOnTap();
                          }
                          Get.back();
                        },
                      ),
                      if (index != 3 - 1)
                        WidgetSpacer(
                          height: 5.h,
                        ),
                      if (index != 3 - 1) const CommonDivider(),
                      if (index != 3 - 1)
                        WidgetSpacer(
                          height: 10.h,
                        ),
                    ],
                  );
                },
              ),
              WidgetSpacer(
                height: Platform.isIOS ? 28.h : 15.h,
              )
            ],
          ),
        );
      }),
    );
  }

  void createPostOrPoll(int typeId, PageTypeEnums type, TimelineTypeEnums timelineTypeEnum,
      {bool? isIssue = false}) {
    Get.bottomSheet(
      ignoreSafeArea: false,
      isDismissible: true,
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 200),
      exitBottomSheetDuration: const Duration(milliseconds: 200),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topRight: Radius.circular(16.r),
        topLeft: Radius.circular(16.r),
      )),
      enableDrag: false,
      StatefulBuilder(builder: (context, StateSetter setState) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              InkWell(
                onTap: () {
                  Get.back();
                },
                child: Container(
                  margin: EdgeInsets.symmetric(vertical: 8.h),
                  child: Text(
                    AppTexts.create,
                    style: AppTextStyle.headingH6,
                  ),
                ),
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              InkWell(
                onTap: () {
                  HomeController homeController = Get.find<HomeController>();
                  if (timelineTypeEnum == TimelineTypeEnums.IssueTimeline) {
                    homeController.createPostModel.value = CreatePostModel(
                        globalIssueModel: homeController.createPostModel.value.globalIssueModel);
                    homeController.update();
                  } else {
                    homeController.createPostModel.value = CreatePostModel();
                    homeController.update();
                  }

                  homeController.createPostModel.value.postText = null;
                  homeController.createPostModel.value.postMedia = null;
                  homeController.createPostModel.value.deletedMedia = null;
                  homeController.createPostModel.value.previousMedia = null;
                  homeController.createPostModel.value.typeId = typeId;
                  homeController.createPostModel.value.type = PageTypeEnums.User;
                  homeController.createPostModel.value.pageType = type;
                  homeController.createPostModel.value.isPoll = false;
                  homeController.createPostModel.value.timelineTypeEnum = timelineTypeEnum;
                  homeController.update();
                  Get.back();
                  Get.toNamed(routeCreatePost);
                },
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.createPost,
                      ),
                      WidgetSpacer(
                        width: 16.w,
                      ),
                      Text(
                        AppTexts.post,
                        style: AppTextStyle.bodyNormalRegular,
                      )
                    ],
                  ),
                ),
              ),
              if (!isIssue!)
                InkWell(
                  onTap: () {
                    Get.back();
                    HomeController homeController = Get.find<HomeController>();
                    homeController.createPostModel.value = CreatePostModel(
                        globalIssueModel: homeController.createPostModel.value.globalIssueModel);
                    homeController.update();
                    // homeController.createPostModel.value.typeId =
                    //     Get.find<UserController>().userModel.value.id!;
                    homeController.createPostModel.value.typeId = typeId;
                    homeController.createPostModel.value.type = PageTypeEnums.User;
                    homeController.createPostModel.value.pageType = type;
                    homeController.createPostModel.value.isPoll = true;

                    homeController.update();
                    Get.toNamed(routeCreatePolls);
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          AppAssets.pollsSvg,
                        ),
                        WidgetSpacer(
                          width: 16.w,
                        ),
                        Text(
                          AppTexts.poll,
                          style: AppTextStyle.bodyNormalRegular,
                        )
                      ],
                    ),
                  ),
                ),
              WidgetSpacer(
                height: Platform.isIOS ? 28.h : 15.h,
              )
            ],
          ),
        );
      }),
    );
  }

  void productPriceFilter() {
    final GlobalKey<FormState> formKey = GlobalKey();
    Get.bottomSheet(
      ignoreSafeArea: false,
      isDismissible: true,
      isScrollControlled: true,
      enterBottomSheetDuration: const Duration(milliseconds: 200),
      exitBottomSheetDuration: const Duration(milliseconds: 200),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.only(
        topRight: Radius.circular(16.r),
        topLeft: Radius.circular(16.r),
      )),
      enableDrag: false,
      StatefulBuilder(builder: (context, StateSetter setState) {
        return GetBuilder<VendorController>(builder: (vendorController) {
          return Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  GestureDetector(
                    onTap: () {
                      Get.back();
                    },
                    child: Container(
                      margin: EdgeInsets.symmetric(vertical: 8.h),
                      child: Row(
                        children: [
                          SvgPicture.asset(AppAssets.cross),
                          WidgetSpacer(
                            width: 20.w,
                          ),
                          Text(
                            AppTexts.price,
                            style: AppTextStyle.headingH6,
                          ),
                        ],
                      ),
                    ),
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.price,
                    style: AppTextStyle.bodySmallMedium,
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: CommonTextFieldNewWithLabel(
                            outerLabelText: "",
                            isRequired: false,
                            hintText: AppTexts.min,
                            showLabel: false,
                            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                            onSaved: (value) {
                              vendorController.localProductSearch.value.temMinPrice = value;
                            },
                            inputType: TextInputType.number,
                            validator: (value) {
                              return simpleValidator(value, null);
                            },
                            onChanged: (value) {
                              vendorController.localProductSearch.value.temMinPrice = value;
                              vendorController.update();
                            },
                            filled: false),
                      ),
                      WidgetSpacer(
                        width: 8.w,
                      ),
                      Expanded(
                        child: CommonTextFieldNewWithLabel(
                            outerLabelText: "",
                            isRequired: false,
                            hintText: AppTexts.max,
                            showLabel: false,
                            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                            onSaved: (value) {
                              vendorController.localProductSearch.value.temMaxPrice = value;
                            },
                            inputType: TextInputType.number,
                            validator: (value) {
                              return simpleValidator(value, null);
                            },
                            onChanged: (value) {
                              vendorController.localProductSearch.value.temMaxPrice = value;
                              vendorController.update();
                            },
                            filled: false),
                      ),
                    ],
                  ),
                  WidgetSpacer(
                    height: 24.h,
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: MainButton(
                      title: AppTexts.apply,
                      isActive: true,
                      onTap: () {
                        vendorController.assignTempPriceToMain();
                        vendorController.update();
                        if (formKey.currentState!.validate()) {
                          formKey.currentState!.save();
                          vendorController.searchFromProducts();
                          Get.back();
                        }
                      },
                    ),
                  ),
                  WidgetSpacer(
                    height: Platform.isIOS ? 28.h : 15.h,
                  )
                ],
              ),
            ),
          );
        });
      }),
    );
  }

  void logoutDialog() {
    Get.dialog(
      AlertDialog(
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(8.r),
          ),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 35.w),
        content: StatefulBuilder(builder: (context, StateSetter setState) {
          return Container(
            width: 350.w,
            color: AppColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppTexts.logout,
                  style: AppTextStyle.headingsH5.copyWith(fontSize: 22.sp),
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.areYouSureYouWantToLogout,
                  style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
                ),
              ],
            ),
          );
        }),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButtonWidget(
                label: AppTexts.logout,
                onTap: () {
                  Util.showLoading(AppTexts.pleaseWait);
                  Get.find<UserController>().logoutFromServerRequest();
                },
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.statesError500),
              ),
              WidgetSpacer(
                width: 10.w,
              ),
              TextButtonWidget(
                label: AppTexts.close,
                onTap: () {
                  Get.back();
                },
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
              ),
            ],
          ),
          WidgetSpacer(
            height: 10.h,
          ),
        ],
      ),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      barrierDismissible: true,
    );
  }

  void deactivateMyAccountDialog() {
    Get.dialog(
      AlertDialog(
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(8.r),
          ),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 35.w),
        content: StatefulBuilder(builder: (context, StateSetter setState) {
          return Container(
            width: 350.w,
            color: AppColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppTexts.deleteMyAccount,
                  style: AppTextStyle.headingsH5.copyWith(fontSize: 22.sp),
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.deleteMyAccountAlertMessage,
                  style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
                ),
              ],
            ),
          );
        }),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButtonWidget(
                label: AppTexts.deleteMyAccount,
                onTap: () {
                  Get.find<UserController>().deactivateMyAccountRequest();
                },
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.statesError500),
              ),
              WidgetSpacer(
                width: 10.w,
              ),
              TextButtonWidget(
                label: AppTexts.close,
                onTap: () {
                  Get.back();
                },
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
              ),
            ],
          ),
          WidgetSpacer(
            height: 10.h,
          ),
        ],
      ),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      barrierDismissible: true,
    );
  }

  void contactUsDialog() {
    Get.dialog(
      AlertDialog(
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(8.r),
          ),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 35.w),
        content: StatefulBuilder(builder: (context, StateSetter setState) {
          return Container(
            width: 350.w,
            color: AppColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppTexts.contactUs,
                  style: AppTextStyle.headingsH5.copyWith(fontSize: 22.sp),
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                RichText(
                  text: TextSpan(
                    text: AppTexts.ifYouHaveAnyQueriesPleaseEmail,
                    style: AppTextStyle.bodySmallRegular,
                    children: <TextSpan>[
                      TextSpan(
                        text: supportEmail,
                        style: AppTextStyle.bodySmallMedium.copyWith(color: AppColors.miscBlue),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () async {
                            await sendEmail(supportEmail, "", "");
                          },
                      ),
                    ],
                  ),
                )
              ],
            ),
          );
        }),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButtonWidget(
                label: AppTexts.okay,
                onTap: () {
                  Get.back();
                },
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
              ),
            ],
          ),
          WidgetSpacer(
            height: 10.h,
          ),
        ],
      ),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      barrierDismissible: true,
    );
  }

  void blockUserPageDialog(UserGlobal blockedUser, int blockerId) {
    Get.dialog(
      AlertDialog(
        alignment: Alignment.center,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(8.r),
          ),
        ),
        insetPadding: EdgeInsets.symmetric(horizontal: 35.w),
        content: StatefulBuilder(builder: (context, StateSetter setState) {
          return Container(
            width: 350.w,
            color: AppColors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "${AppTexts.block} ${blockedUser.firstName}${blockedUser.lastName != null ? " ${blockedUser.lastName ?? ""}" : ""}",
                  style: AppTextStyle.headingsH5.copyWith(fontSize: 22.sp),
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.blockUserPageDetails,
                  style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
                ),
              ],
            ),
          );
        }),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButtonWidget(
                label: AppTexts.block,
                onTap: () {
                  Get.find<UserController>().blockUserPageRequest(blockedUser.id!, blockerId);
                },
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.statesError500),
              ),
              WidgetSpacer(
                width: 10.w,
              ),
              TextButtonWidget(
                label: AppTexts.close,
                onTap: () {
                  Get.back();
                },
                textStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
              ),
            ],
          ),
          WidgetSpacer(
            height: 10.h,
          ),
        ],
      ),
      barrierColor: AppColors.generalPrimary.withOpacity(0.6),
      barrierDismissible: true,
    );
  }
}
