import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/news_feed_widgets/create_post_privacy_widget.dart';
import 'package:select_elect/screens/components/selected_media/selected_image.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/utils/util.dart';

import '../../../utils/extra_function.dart';

class CreatePostScreen extends StatelessWidget {
  const CreatePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              showBackButton: true,
              title: AppTexts.postInfo,
              centerTitle: false,
              actions: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 11.h),
                      child: Center(
                        child: MainButton(
                          onTap: () {
                            homeController.createPostRequest(
                                homeController.createPostModel.value);
                          },
                          padding: EdgeInsets.symmetric(
                              vertical: 6.h, horizontal: 12.w),
                          textColor: AppColors.white,
                          isActive: true,
                          titleStyle: AppTextStyle.bodySmallBold.copyWith(
                            color: AppColors.white,
                            height: 0,
                          ),
                          title: AppTexts.post,
                        ),
                      ),
                    ),
                  ],
                )
              ]),
          body: GetBuilder<MediaPreviewController>(builder: (mediaPreviewCon) {
            return SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Divider(
                      color: AppColors.generalBG1,
                      thickness: 4.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                AppTexts.postAs,
                                style: AppTextStyle.bodySmallMedium.copyWith(
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          GestureDetector(
                            onTap: () {
                              Util.chooseAccountForPost();
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 12.h, horizontal: 16.w),
                              decoration: BoxDecoration(
                                  // color: AppColors.primary100,
                                  borderRadius:
                                      BorderRadius.circular(kBorderRadius8),
                                  border: Border.all(
                                    color: AppColors.generalTertiary,
                                  )),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      UserAvatar(
                                        radius: 20.r,
                                      ),
                                      WidgetSpacer(
                                        width: 16.w,
                                      ),
                                      Text(
                                        "Cory Skinner",
                                        style: AppTextStyle.bodyNormalRegular
                                            .copyWith(
                                                color: AppColors.generalPrimary,
                                                fontSize: 14.sp),
                                      )
                                    ],
                                  ),
                                  SvgDisplayComponent(
                                    iconPath: AppAssets.arrowForward,
                                    height: 14.h,
                                    width: 7.17,
                                  )
                                ],
                              ),
                            ),
                          ),
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          CommonTextFieldNewWithLabel(
                            outerLabelText: AppTexts.post,
                            hintText: AppTexts.postHintText,
                            maxLines: 5,
                            minLines: 4,
                            onSaved: (value) {
                              homeController.createPostModel.value.postText =
                                  value;
                              homeController.update();
                            },
                            validator: (value) {
                              return simpleValidator(value, "");
                            },
                            onChanged: (value) {
                              homeController.createPostModel.value.postText =
                                  value;
                              homeController.update();
                            },
                          ),
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                AppTexts.media,
                                style: AppTextStyle.bodySmallMedium.copyWith(
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          if (homeController
                                  .createPostModel.value.postMedia?.isEmpty ??
                              true)
                            AddMediaPlaceholder(
                              onPressed: () async {
                                List<XFile>? images = await Util.pickImage();
                                homeController.addedSelectedImagesToPostModel(
                                    images ?? []);
                              },
                              height: 160.h,
                              width: 358.w,
                              title: AppTexts.mediaGuidelineText,
                            )
                          else
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 2,
                                      mainAxisExtent: 140.h,
                                      crossAxisSpacing: 8.h,
                                      mainAxisSpacing: 8.h),
                              itemBuilder: (BuildContext context, int index) {
                                if ((index ==
                                        homeController.createPostModel.value
                                            .postMedia!.length) &&
                                    homeController.createPostModel.value
                                            .postMedia!.length <
                                        4) {
                                  return AddMediaPlaceholder(
                                    onPressed: () async {
                                      List<XFile>? images =
                                          await Util.pickImage();
                                      homeController
                                          .addedSelectedImagesToPostModel(
                                              images ?? []);
                                    },
                                    height: 160.h,
                                    width: 358.w,
                                    isAddMore: true,
                                    title: AppTexts.mediaGuidelineText,
                                  );
                                } else {
                                  return ImageSelectedWidget(
                                    image: homeController.createPostModel.value
                                        .postMedia![index].mediaFile!,
                                    previewOnTap: () {
                                      mediaPreviewCon.updateFile(File(
                                          homeController
                                              .createPostModel
                                              .value
                                              .postMedia![index]
                                              .mediaFile!
                                              .path));
                                      mediaPreviewCon.update();
                                      Get.toNamed(routeImagePreview);
                                    },
                                    onTap: () {
                                      homeController
                                          .createPostModel.value.postMedia!
                                          .remove(homeController.createPostModel
                                              .value.postMedia![index]);
                                      homeController.update();
                                    },
                                  );
                                }
                              },
                              itemCount: (homeController.createPostModel.value
                                              .postMedia?.length ??
                                          0) <
                                      4
                                  ? ((homeController.createPostModel.value
                                              .postMedia?.length ??
                                          0) +
                                      1)
                                  : homeController.createPostModel.value
                                          .postMedia?.length ??
                                      0,
                            ),
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                AppTexts.privacy,
                                style: AppTextStyle.bodySmallMedium.copyWith(
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          const CreatePostPrivacyWidget(),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 30.h,
                    ),
                  ],
                ),
              ),
            );
          }));
    });
  }
}
