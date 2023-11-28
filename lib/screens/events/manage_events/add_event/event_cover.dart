import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/util.dart';

import '../../../../helpers/app_assets.dart';

class EventCoverPhoto extends StatelessWidget {
  final bool? showAppBar;
  const EventCoverPhoto({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventController>(builder: (eventController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(showBackButton: true, title: "name", centerTitle: false)
            : null,
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetSpacer(
                height: 16.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Text(
                  AppTexts.uploadCoverPhoto,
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
                    child:
                        // partyCon.localAddParty.value.coverPhoto != null
                        //     ? Image.file(
                        //   partyCon.localAddParty.value.coverPhoto!,
                        //   height: 170.h,
                        //   width: double.infinity,
                        //   fit: BoxFit.cover,
                        // )
                        //     :
                        Image.asset(
                      AppAssets.eventCoverImage,
                      height: 170.h,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned(
                      bottom: 56.h,
                      right: 12.w,
                      child: CommonIconButton(
                        onTap: () {
                          Util.editProfilePicture(
                            AppTexts.editProfilePicture,
                            () async {
                              List<XFile>? images =
                                  await Util.pickImage(source: ImageSource.camera);
                              Get.back();
                              if (images != null && images.isNotEmpty) {
                                // partyCon.localAddParty.value.coverPhoto =
                                await Util().cropImage(images[0], true, false);
                                //partyCon.update();
                              }
                            },
                            () async {
                              List<XFile>? images =
                                  await Util.pickImage(source: ImageSource.gallery);
                              Get.back();
                              if (images != null && images.isNotEmpty) {
                                // partyCon.localAddParty.value.coverPhoto =
                                await Util().cropImage(images[0], true, false);
                                // partyCon.update();
                              }
                            },
                            // removeOnTap: partyCon.localAddParty.value.coverPhoto != null
                            //     ? () {
                            //   partyCon.localAddParty.value.coverPhoto = null;
                            //   Get.back();
                            //   partyCon.update();
                            // }
                            //     : null
                          );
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
