import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_radio_button/custom_radio_button.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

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
              titleSpacing: 16.w,
              centerTitle: false,
              actions: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: MainButton(
                      onTap: () {},
                      height: 32.h,
                      width: 55.w,
                      textColor: AppColors.white,
                      isActive: true,
                      title: AppTexts.post),
                )
              ]),
          body: SafeArea(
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
                      CommonTextFieldNewWithLabel(
                        outerLabelText: AppTexts.post,
                        hintText: AppTexts.postHintText,
                        maxLines: 5,
                        onSaved: (value) {},
                        validator: (value) {
                          return simpleValidator(value, "");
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
                      const CreatePostMediaWidget(),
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
              ],
            ),
          ));
    });
  }
}

class CreatePostPrivacyWidget extends StatelessWidget {
  const CreatePostPrivacyWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(kBorderRadius8),
            border: Border.all(color: AppColors.generalTertiary)),
        child: Column(
          children: [
            InkWell(
              onTap: () {
                homeController.changePostPrivacyFunction(true);
              },
              splashColor: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomRadioButton(
                    isActive: homeController.createPostModel.value.isPublic,
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  SvgDisplayComponent(
                    iconPath: AssetNames.global,
                    height: 24.h,
                    width: 24.h,
                    color: AppColors.generalPrimary,
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppTexts.public,
                        style: AppTextStyle.bodySmallRegular
                            .copyWith(fontSize: 14.sp),
                      ),
                      Text(
                        AppTexts.anyoneCanViewPost,
                        style: AppTextStyle.bodySmallRegular.copyWith(
                            fontSize: 14.sp, color: AppColors.generalSecondary),
                      ),
                    ],
                  )
                ],
              ),
            ),
            Divider(
              color: AppColors.generalTertiary,
              height: 20.h,
              thickness: 1.h,
            ),
            InkWell(
              onTap: () {
                homeController.changePostPrivacyFunction(false);
              },
              splashColor: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomRadioButton(
                    isActive: !homeController.createPostModel.value.isPublic!,
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  SvgDisplayComponent(
                    iconPath: AssetNames.lock,
                    height: 24.h,
                    width: 24.h,
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        AppTexts.private,
                        style: AppTextStyle.bodySmallRegular
                            .copyWith(fontSize: 14.sp),
                      ),
                      Text(
                        AppTexts.onlyYouCanViewPost,
                        style: AppTextStyle.bodySmallRegular.copyWith(
                            fontSize: 14.sp, color: AppColors.generalSecondary),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}

class CreatePostMediaWidget extends StatelessWidget {
  const CreatePostMediaWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        AddMediaPlaceholder(
          onPressed: (){

          },
          height: 160.h,
          width: 358.w,
          title: AppTexts.mediaGuidelineText,
        ),
      ],
    );
  }
}
