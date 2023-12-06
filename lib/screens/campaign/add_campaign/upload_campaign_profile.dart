import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/controller/campaign_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/util.dart';

class UploadCampaignImages extends StatelessWidget {
  const UploadCampaignImages({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CampaignController>(builder: (campaignController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetSpacer(
                height: 8.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  AppTexts.uploadPictures,
                  style: AppTextStyle.headingsH5,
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
                    child: campaignController.localAddCampaign.value.coverPhoto != null
                        ? Image.file(
                            campaignController.localAddCampaign.value.coverPhoto!,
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
                              border: Border.all(color: AppColors.background, width: 1),
                              shape: BoxShape.circle),
                          child: ClipOval(
                            child:
                                campaignController.localAddCampaign.value.profilePhoto !=
                                        null
                                    ? Image.file(
                                        campaignController
                                            .localAddCampaign.value.profilePhoto!,
                                        height: 100.h,
                                        width: 100.h,
                                        fit: BoxFit.cover,
                                      )
                                    : Container(
                                        width: 100.w,
                                        height: 100.w,
                                        decoration: const BoxDecoration(
                                            color: AppColors.secondary100,
                                            shape: BoxShape.circle),
                                        child: Center(
                                            child: Text(
                                          campaignController.localAddCampaign.value
                                                  .campaignDetailMD.name ??
                                              "KC",
                                          style: AppTextStyle.headingsH4.copyWith(
                                              color: AppColors.secondary500,
                                              fontSize: 32.sp),
                                        )),
                                      ),
                          ),
                        ),
                        Positioned(
                            bottom: 6.h,
                            right: 1.w,
                            child: CommonIconButton(
                              onTap: () {
                                Util.editProfilePicture(AppTexts.editProfilePicture,
                                    () async {
                                  List<XFile>? images =
                                      await Util.pickImage(source: ImageSource.camera);
                                  Get.back();
                                  if (images != null && images.isNotEmpty) {
                                    campaignController
                                            .localAddCampaign.value.profilePhoto =
                                        await Util().cropImage(images[0], false, true);
                                    campaignController.update();
                                  }
                                }, () async {
                                  List<XFile>? images =
                                      await Util.pickImage(source: ImageSource.gallery);
                                  Get.back();
                                  if (images != null && images.isNotEmpty) {
                                    campaignController
                                            .localAddCampaign.value.profilePhoto =
                                        await Util().cropImage(images[0], false, true);
                                    campaignController.update();
                                  }
                                },
                                    removeOnTap: campaignController
                                                .localAddCampaign.value.profilePhoto !=
                                            null
                                        ? () {
                                            campaignController.localAddCampaign.value
                                                .profilePhoto = null;
                                            Get.back();
                                            campaignController.update();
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
                              padding:
                                  EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                            ))
                      ],
                    ),
                  ),
                  Positioned(
                      bottom: 56.h,
                      right: 12.w,
                      child: CommonIconButton(
                        onTap: () {
                          Util.editProfilePicture(AppTexts.editProfilePicture, () async {
                            List<XFile>? images =
                                await Util.pickImage(source: ImageSource.camera);
                            Get.back();
                            if (images != null && images.isNotEmpty) {
                              campaignController.localAddCampaign.value.coverPhoto =
                                  await Util().cropImage(images[0], true, false);
                              campaignController.update();
                            }
                          }, () async {
                            List<XFile>? images =
                                await Util.pickImage(source: ImageSource.gallery);
                            Get.back();
                            if (images != null && images.isNotEmpty) {
                              campaignController.localAddCampaign.value.coverPhoto =
                                  await Util().cropImage(images[0], true, false);
                              campaignController.update();
                            }
                          },
                              removeOnTap:
                                  campaignController.localAddCampaign.value.coverPhoto !=
                                          null
                                      ? () {
                                          campaignController
                                              .localAddCampaign.value.coverPhoto = null;
                                          Get.back();
                                          campaignController.update();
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
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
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
