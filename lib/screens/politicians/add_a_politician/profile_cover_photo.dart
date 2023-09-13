import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/util.dart';

class ProfileAndCoverPhoto extends StatelessWidget {
  final bool? showAppBar;

  const ProfileAndCoverPhoto({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
              )
            : null,
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              WidgetSpacer(
                height: 8.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      AppTexts.uploadPictures,
                      style: AppTextStyle.headingsH5
                          .copyWith(fontSize: 24.sp, height: 1.6),
                    ),
                  ],
                ),
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: 170.h,
                    margin: EdgeInsets.only(bottom: 42.h),
                    child: politiciansController
                                .localPoliticianModel.value.coverPhoto !=
                            null
                        ? Image.file(
                            politiciansController
                                .localPoliticianModel.value.coverPhoto!,
                            height: 170.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          )
                        : Image.asset(
                            AppAssets.coverImage,
                            height: 170.h,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                  ),
                  Positioned(
                    bottom: 0.sp,
                    left: 145.w,
                    child: Stack(
                      children: [
                        Container(
                          height: 100.h,
                          width: 100.h,
                          margin: EdgeInsets.all(4.h),
                          decoration: BoxDecoration(
                              border: Border.all(
                                  color: AppColors.background, width: 1),
                              shape: BoxShape.circle),
                          child: ClipOval(
                            child: politiciansController.localPoliticianModel
                                        .value.profilePhoto !=
                                    null
                                ? Image.file(
                                    politiciansController.localPoliticianModel
                                        .value.profilePhoto!,
                                    height: 100.h,
                                    width: 100.h,
                                    fit: BoxFit.cover,
                                  )
                                : ClipRRect(
                                    borderRadius: BorderRadius.circular(2),
                                    child: Container(
                                      width: 90.w,
                                      height: 90.w,
                                      alignment: Alignment.center,
                                      decoration: const BoxDecoration(
                                          color: AppColors.secondary100,
                                          shape: BoxShape.circle),
                                      child: Text(
                                        "PI",
                                        textAlign: TextAlign.center,
                                        style:
                                            AppTextStyle.bodySmallBold.copyWith(
                                          fontSize: 30.sp,
                                          color: AppColors.secondary500,
                                        ),
                                      ),
                                    ),
                                  ),
                          ),
                        ),
                        Positioned(
                            bottom: 6.h,
                            right: 1.w,
                            child: CommonIconButton(
                              onTap: () {
                                Util.editProfilePicture(
                                    AppTexts.editProfilePicture, () async {
                                  List<XFile>? images = await Util.pickImage(
                                      source: ImageSource.camera);
                                  Get.back();
                                  if (images != null && images.isNotEmpty) {
                                    politiciansController
                                        .localPoliticianModel
                                        .value
                                        .profilePhoto = File(images[0].path);
                                    politiciansController.update();
                                  }
                                }, () async {
                                  List<XFile>? images = await Util.pickImage(
                                      source: ImageSource.gallery);
                                  Get.back();
                                  if (images != null && images.isNotEmpty) {
                                    politiciansController
                                        .localPoliticianModel
                                        .value
                                        .profilePhoto = File(images[0].path);
                                    politiciansController.update();
                                  }
                                },
                                    removeOnTap: politiciansController
                                                .localPoliticianModel
                                                .value
                                                .profilePhoto !=
                                            null
                                        ? () {
                                            politiciansController
                                                .localPoliticianModel
                                                .value
                                                .profilePhoto = null;
                                            Get.back();
                                            politiciansController.update();
                                          }
                                        : null);
                              },
                              svg: AppAssets.camera,
                              boxShape: BoxShape.circle,
                              showBorder: false,
                              iconSize: 16.h,
                              isCenterAligned: true,
                              fillColor: AppColors.primary,
                              iconColor: AppColors.white,
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8.w, vertical: 8.h),
                            ))
                      ],
                    ),
                  ),
                  Positioned(
                      bottom: 56.h,
                      right: 12.w,
                      child: CommonIconButton(
                        onTap: () {
                          Util.editProfilePicture(AppTexts.editProfilePicture,
                              () async {
                            List<XFile>? images = await Util.pickImage(
                                source: ImageSource.camera);
                            Get.back();
                            if (images != null && images.isNotEmpty) {
                              politiciansController.localPoliticianModel.value
                                  .coverPhoto = File(images[0].path);
                              politiciansController.update();
                            }
                          }, () async {
                            List<XFile>? images = await Util.pickImage(
                                source: ImageSource.gallery);
                            Get.back();
                            if (images != null && images.isNotEmpty) {
                              politiciansController.localPoliticianModel.value
                                  .coverPhoto = File(images[0].path);
                              politiciansController.update();
                            }
                          },
                              removeOnTap: politiciansController
                                          .localPoliticianModel
                                          .value
                                          .coverPhoto !=
                                      null
                                  ? () {
                                      politiciansController.localPoliticianModel
                                          .value.coverPhoto = null;
                                      Get.back();
                                      politiciansController.update();
                                    }
                                  : null);
                        },
                        svg: AppAssets.camera,
                        boxShape: BoxShape.circle,
                        showBorder: false,
                        iconSize: 16.h,
                        isCenterAligned: true,
                        fillColor: AppColors.primary,
                        iconColor: AppColors.white,
                        padding: EdgeInsets.symmetric(
                            horizontal: 8.w, vertical: 8.h),
                      ))
                ],
              )
            ],
          ),
        ),
      );
    });
  }
}
