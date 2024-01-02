import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_issue_model.dart';
import 'package:select_elect/model/local/create_post_model.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/news_feed_widgets/create_post_privacy_widget.dart';
import 'package:select_elect/screens/components/selected_media/selected_image.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/util.dart';
import 'package:super_tooltip/super_tooltip.dart';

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
              onLeadingTap: () {
                homeController.createPostModel.value = CreatePostModel();
                homeController.update();
                Get.back();
              },
              actions: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                      child: Center(
                        child: MainButton(
                          onTap: () {
                            closeKeyBoard(context);
                            if (homeController.createPostModel.value.id !=
                                null) {
                              homeController.updatePostFunction(
                                  homeController.createPostModel.value,
                                  homeController.createPostModel.value
                                          .timelineTypeEnum ??
                                      TimelineTypeEnums.UserTimeline,
                                  null);
                            } else {
                              homeController.createPostRequest(
                                  homeController.createPostModel.value);
                            }
                          },
                          padding: EdgeInsets.symmetric(
                              vertical: 0.h, horizontal: 12.w),
                          textColor: AppColors.white,
                          isActive: true,
                          titleStyle: AppTextStyle.bodySmallBold.copyWith(
                            color: AppColors.white,
                            height: 0,
                          ),
                          title: homeController.createPostModel.value.id != null
                              ? AppTexts.update
                              : AppTexts.post,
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
                          // Row(
                          //   mainAxisAlignment: MainAxisAlignment.start,
                          //   children: [
                          //     Text(
                          //       AppTexts.postAs,
                          //       style: AppTextStyle.bodySmallMedium.copyWith(
                          //         fontSize: 14.sp,
                          //       ),
                          //     ),
                          //   ],
                          // ),
                          // WidgetSpacer(
                          //   height: 8.h,
                          // ),
                          // GestureDetector(
                          //   onTap: () {
                          //     Util.chooseAccountForPost();
                          //   },
                          //   child: Container(
                          //     padding: EdgeInsets.symmetric(
                          //         vertical: 12.h, horizontal: 16.w),
                          //     decoration: BoxDecoration(
                          //         // color: AppColors.primary100,
                          //         borderRadius:
                          //             BorderRadius.circular(kBorderRadius8),
                          //         border: Border.all(
                          //           color: AppColors.generalTertiary,
                          //         )),
                          //     child: Row(
                          //       mainAxisAlignment:
                          //           MainAxisAlignment.spaceBetween,
                          //       crossAxisAlignment: CrossAxisAlignment.center,
                          //       children: [
                          //         Row(
                          //           mainAxisAlignment: MainAxisAlignment.start,
                          //           crossAxisAlignment:
                          //               CrossAxisAlignment.center,
                          //           children: [
                          //             UserAvatar(
                          //               radius: 20.r,
                          //             ),
                          //             WidgetSpacer(
                          //               width: 16.w,
                          //             ),
                          //             Text(
                          //               "Cory Skinner",
                          //               style: AppTextStyle.bodyNormalRegular
                          //                   .copyWith(
                          //                       color: AppColors.generalPrimary,
                          //                       fontSize: 14.sp),
                          //             )
                          //           ],
                          //         ),
                          //         SvgDisplayComponent(
                          //           iconPath: AppAssets.arrowForward,
                          //           height: 14.h,
                          //           width: 7.17,
                          //         )
                          //       ],
                          //     ),
                          //   ),
                          // ),
                          // WidgetSpacer(
                          //   height: 16.h,
                          // ),
                          CommonTextFieldNewWithLabel(
                            outerLabelText: AppTexts.post,
                            hintText: AppTexts.postHintText,
                            maxLines: 5,
                            initialText:
                                homeController.createPostModel.value.id != null
                                    ? homeController
                                        .createPostModel.value.postText
                                    : null,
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
                          if (homeController
                                  .createPostModel.value.postPrivacy ==
                              PostPrivacyEnum.public)
                            Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Text(
                                          AppTexts.associateWithIssue,
                                          style: AppTextStyle.bodySmallMedium
                                              .copyWith(fontSize: 14.sp),
                                        ),
                                        GestureDetector(
                                            onTap: () async {
                                              await homeController
                                                  .toolTipController
                                                  .showTooltip();
                                            },
                                            child: SuperTooltip(
                                              popupDirection:
                                                  TooltipDirection.up,
                                              backgroundColor:
                                                  AppColors.generalPrimary,
                                              controller: homeController
                                                  .toolTipController,
                                              sigmaX: 0.0,
                                              sigmaY: 0.0,
                                              barrierColor: Colors.transparent,
                                              shadowColor: Colors.transparent,
                                              borderRadius: 8.r,
                                              arrowLength: 10.h,
                                              arrowTipDistance: 16.h,
                                              arrowBaseWidth: 18.w,
                                              left: 16.w,
                                              right: 56.w,
                                              content: Text(
                                                  AppTexts
                                                      .anIssueIsLikeATagToKeepPost,
                                                  softWrap: true,
                                                  style: AppTextStyle
                                                      .bodySmallRegular
                                                      .copyWith(
                                                          color:
                                                              AppColors.white)),
                                              child: Container(
                                                  margin: EdgeInsets.symmetric(
                                                      horizontal: 4.w),
                                                  child: SvgPicture.asset(
                                                      AppAssets
                                                          .interrogationSvg)),
                                            )),
                                      ],
                                    ),
                                    if (homeController
                                            .createPostModel.value.pageType !=
                                        PageTypeEnums.Issue)
                                      if (homeController.createPostModel.value
                                              .globalIssueModel !=
                                          null)
                                        SizedBox(
                                          height: 22.h,
                                          width: 22.w,
                                          child: IconButton(
                                            icon: SvgPicture.asset(
                                                AppAssets.cross),
                                            onPressed: () {
                                              homeController
                                                  .createPostModel
                                                  .value
                                                  .globalIssueModel = null;
                                              homeController.update();
                                            },
                                            padding: EdgeInsets.zero,
                                          ),
                                        )
                                  ],
                                ),

                                ///Todo:- Change List here with Issue Listing
                                CommonDropdownFormField(
                                  dropdownIcon:
                                      SvgPicture.asset(AppAssets.caretDown),
                                  label: null,
                                  value: homeController
                                      .createPostModel.value.globalIssueModel,
                                  isRequired: false,
                                  validator: (value) {
                                    return simpleValidator(value, null);
                                  },
                                  hintText: Text(
                                    AppTexts.select,
                                    style: AppTextStyle.bodyNormalRegular
                                        .copyWith(
                                            fontSize: 14.sp,
                                            color:
                                                AppColors.generalPlaceHolder),
                                  ),
                                  items: (homeController.createPostModel.value
                                                  .pageType ==
                                              PageTypeEnums.Issue
                                          ? [
                                              homeController.createPostModel
                                                  .value.globalIssueModel
                                            ]
                                          : Get.find<IssuesController>()
                                              .issuesDropDownListing)
                                      .map((issue) {
                                    return DropdownMenuItem<GlobalIssueModel>(
                                      value: issue,
                                      child: Text(
                                        issue!.title!,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: AppTextStyle.bodyNormalRegular,
                                      ),
                                    );
                                  }).toList(),
                                  onChanged: (dynamic value) {
                                    homeController.createPostModel.value
                                        .globalIssueModel = value;
                                    homeController.update();
                                    return;
                                  },
                                ),
                                WidgetSpacer(
                                  height: 16.h,
                                ),
                              ],
                            ),
                          WidgetSpacer(
                            height: 8.h,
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
                          if ((homeController.createPostModel.value.postMedia
                                      ?.isEmpty ??
                                  true) &&
                              (homeController.createPostModel.value
                                      .previousMedia?.isEmpty ??
                                  true))
                            AddMediaPlaceholder(
                              onPressed: () async {
                                Util.editProfilePicture(AppTexts.pickImage,
                                    () async {
                                  List<XFile>? images = await Util.pickImage(
                                      source: ImageSource.camera);
                                  Get.back();
                                  homeController.addedSelectedImagesToPostModel(
                                      images ?? []);
                                }, () async {
                                  List<XFile>? images = await Util.pickImage(
                                      source: ImageSource.gallery);
                                  Get.back();
                                  homeController.addedSelectedImagesToPostModel(
                                      images ?? []);
                                }, closeText: "Close");
                              },
                              height: 160.h,
                              width: double.infinity,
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
                                          (homeController.createPostModel.value
                                                      .postMedia?.length ??
                                                  0) +
                                              (homeController
                                                      .createPostModel
                                                      .value
                                                      .previousMedia
                                                      ?.length ??
                                                  0)) &&
                                      ((homeController.createPostModel.value
                                                      .postMedia?.length ??
                                                  0) +
                                              (homeController
                                                      .createPostModel
                                                      .value
                                                      .previousMedia
                                                      ?.length ??
                                                  0)) <
                                          4) {
                                    return AddMediaPlaceholder(
                                      onPressed: () async {
                                        Util.editProfilePicture(
                                            AppTexts.pickImage, () async {
                                          List<XFile>? images =
                                              await Util.pickImage(
                                                  source: ImageSource.camera);
                                          Get.back();
                                          homeController
                                              .addedSelectedImagesToPostModel(
                                                  images ?? []);
                                        }, () async {
                                          List<XFile>? images =
                                              await Util.pickImage(
                                                  source: ImageSource.gallery);
                                          Get.back();
                                          homeController
                                              .addedSelectedImagesToPostModel(
                                                  images ?? []);
                                        }, closeText: "Close");
                                        //
                                        //
                                        // List<XFile>? images = await Util.pickImage();
                                        // homeController
                                        //     .addedSelectedImagesToPostModel(images ?? []);
                                      },
                                      height: 160.h,
                                      width: 358.w,
                                      isAddMore: true,
                                      title: AppTexts.mediaGuidelineText,
                                    );
                                  } else {
                                    return ImageSelectedWidget(
                                      networkImagePath: homeController
                                              .functionToDisplayMediaFromPreviousListOrCurrentMediaList(
                                                  index)
                                          ? homeController.createPostModel.value
                                              .previousMedia![index].mediaPath!
                                          : null,
                                      image: homeController
                                              .functionToDisplayMediaFromPreviousListOrCurrentMediaList(
                                                  index)
                                          ? null
                                          : homeController
                                              .createPostModel
                                              .value
                                              .postMedia![index -
                                                  (homeController
                                                          .createPostModel
                                                          .value
                                                          .previousMedia
                                                          ?.length ??
                                                      0)]
                                              .mediaFile!,
                                      previewOnTap: () {
                                        mediaPreviewCon.updateFile(
                                            homeController.createPostModel.value
                                                .postMedia![index]);
                                        mediaPreviewCon.update();
                                        Get.toNamed(routeImagePreview);
                                      },
                                      onTap: () async {
                                        if ((homeController
                                                    .createPostModel
                                                    .value
                                                    .previousMedia
                                                    ?.length ??
                                                0) >
                                            index) {
                                          homeController.createPostModel.value
                                              .deletedMedia ??= [];
                                          homeController.createPostModel.value
                                              .deletedMedia
                                              ?.add(homeController
                                                  .createPostModel
                                                  .value
                                                  .previousMedia![index]
                                                  .id!);
                                          homeController.update();
                                          homeController.createPostModel.value
                                              .previousMedia!
                                              .removeAt(index);
                                        } else {
                                          homeController
                                              .createPostModel.value.postMedia!
                                              .remove(homeController
                                                      .createPostModel
                                                      .value
                                                      .postMedia![
                                                  index -
                                                      (homeController
                                                              .createPostModel
                                                              .value
                                                              .previousMedia
                                                              ?.length ??
                                                          0)]);
                                          homeController.update();
                                        }
                                      },
                                    );
                                  }
                                },
                                itemCount: homeController
                                    .returnItemCountForPostMedia()),
                          if (homeController
                                  .createPostModel.value.globalIssueModel ==
                              null)
                            Column(
                              children: [
                                WidgetSpacer(
                                  height: 16.h,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      AppTexts.privacy,
                                      style:
                                          AppTextStyle.bodySmallMedium.copyWith(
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
