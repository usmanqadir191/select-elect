import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/create_post_model.dart';
import 'package:select_elect/screens/components/custom_radio_button/custom_radio_button.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

import '../../../helpers/app_text_style.dart';

class CreatePostPrivacyWidget extends StatelessWidget {
  final Color? borderColor;
  final double? horizontalPadding;
  final bool? fromUpdate;
  final TimelineTypeEnums? timelineTypeEnum;
  final GlobalTimelineModel? globalTimelineModel;

  const CreatePostPrivacyWidget(
      {Key? key,
      this.borderColor,
      this.horizontalPadding,
      this.fromUpdate = false,
      this.globalTimelineModel,
      this.timelineTypeEnum})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Container(
        padding: EdgeInsets.symmetric(
            horizontal: horizontalPadding ?? 16.w, vertical: 12.h),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(kBorderRadius8),
            border:
                Border.all(color: borderColor ?? AppColors.generalTertiary)),
        child: Column(
          children: [
            InkWell(
              onTap: () {
                homeController
                    .changePostPrivacyFunction(PostPrivacyEnum.public);
                if (fromUpdate!) {
                  homeController.updatePostFunction(
                      CreatePostModel(
                        id: globalTimelineModel!.id!,
                        type: globalTimelineModel!.userAbleType ==
                                PageTypeEnums.Page.name
                            ? PageTypeEnums.Page
                            : PageTypeEnums.User,
                        typeId: globalTimelineModel!.userId!,
                        postText: globalTimelineModel?.description,
                        postPrivacy:
                            homeController.createPostModel.value.postPrivacy,
                      ),
                      timelineTypeEnum!,
                      PostPrivacyEnum.public.name);
                }
              },
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomRadioButton(
                    isActive:
                        homeController.createPostModel.value.postPrivacy ==
                            PostPrivacyEnum.public,
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  SvgDisplayComponent(
                    iconPath: AppAssets.global,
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
                homeController
                    .changePostPrivacyFunction(PostPrivacyEnum.followers);
                if (fromUpdate!) {
                  homeController.updatePostFunction(
                      CreatePostModel(
                        id: globalTimelineModel!.id!,
                        type: globalTimelineModel!.userAbleType ==
                                PageTypeEnums.Page.name
                            ? PageTypeEnums.Page
                            : PageTypeEnums.User,
                        typeId: globalTimelineModel!.userId!,
                        postText: globalTimelineModel?.description,
                        postPrivacy:
                            homeController.createPostModel.value.postPrivacy,
                      ),
                      timelineTypeEnum!,
                      PostPrivacyEnum.followers.name);
                }
              },
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomRadioButton(
                    isActive:
                        homeController.createPostModel.value.postPrivacy ==
                            PostPrivacyEnum.followers,
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  SvgDisplayComponent(
                    iconPath: AppAssets.person,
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
                        AppTexts.followers,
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
            Divider(
              color: AppColors.generalTertiary,
              height: 20.h,
              thickness: 1.h,
            ),
            InkWell(
              onTap: () {
                homeController
                    .changePostPrivacyFunction(PostPrivacyEnum.private);
                if (fromUpdate!) {
                  homeController.updatePostFunction(
                      CreatePostModel(
                        id: globalTimelineModel!.id!,
                        type: globalTimelineModel!.userAbleType ==
                                PageTypeEnums.Page.name
                            ? PageTypeEnums.Page
                            : PageTypeEnums.User,
                        typeId: globalTimelineModel!.userId,
                        postText: globalTimelineModel?.description,
                        postPrivacy:
                            homeController.createPostModel.value.postPrivacy,
                      ),
                      timelineTypeEnum!,
                      PostPrivacyEnum.private.name);
                }
              },
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  CustomRadioButton(
                    isActive:
                        homeController.createPostModel.value.postPrivacy ==
                            PostPrivacyEnum.private,
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  SvgDisplayComponent(
                    iconPath: AppAssets.lock,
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
