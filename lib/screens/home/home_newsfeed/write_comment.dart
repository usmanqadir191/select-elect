import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class WriteComment extends StatelessWidget {
  final int profileId;
  final CommentsController commentsController;
  final GlobalKey<FormState> commentKey;

  const WriteComment(
      {super.key,
      required this.commentsController,
      required this.profileId,
      required this.commentKey});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Padding(
      padding: commentsController
                  .commentsHistoryListing[profileId].globalTimelineModel?.commentStatus ==
              0
          ? EdgeInsets.zero
          : EdgeInsets.only(
              bottom:
                  MediaQuery.of(context).padding.bottom + MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          Container(
            width: Get.width,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            decoration: BoxDecoration(
                color: commentsController
                            .commentsHistoryListing[profileId].globalTimelineModel?.commentStatus ==
                        0
                    ? AppColors.generalDisabled
                    : AppColors.background,
                boxShadow: const [
                  BoxShadow(
                      spreadRadius: 0,
                      blurRadius: 24,
                      offset: Offset(0, -8),
                      color: AppColors.generalBGG)
                ]),
            child: commentsController
                        .commentsHistoryListing[profileId].globalTimelineModel?.commentStatus ==
                    0
                ? const Text(AppTexts.commentsTurnedOff)
                : Form(
                    key: commentKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (commentsController.commentsHistoryListing[profileId].commentLocaleModel
                                .value.replyingTo !=
                            null)
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                AppTexts.replyingTo,
                                style: AppTextStyle.bodySmallRegular.copyWith(fontSize: 14.sp),
                              ),
                              Text(
                                " ${commentsController.commentsHistoryListing[profileId].commentLocaleModel.value.replyingTo ?? ""}",
                                style: AppTextStyle.bodySmallBold.copyWith(fontSize: 14.sp),
                              ),
                              Container(
                                height: 2,
                                width: 2,
                                margin: EdgeInsets.symmetric(horizontal: 4.w),
                                decoration: const BoxDecoration(
                                    shape: BoxShape.circle, color: AppColors.generalSecondary),
                              ),
                              TextButtonWidget(
                                onTap: () {
                                  commentsController.commentsHistoryListing[profileId]
                                      .commentLocaleModel.value.isLongPress = false;
                                  commentsController.commentsHistoryListing[profileId]
                                      .commentLocaleModel.value.isReply = false;
                                  commentsController.commentsHistoryListing[profileId]
                                      .commentLocaleModel.value.id = null;
                                  commentsController.commentsHistoryListing[profileId]
                                      .commentLocaleModel.value.replyingTo = null;
                                  commentsController.update();
                                },
                                label: AppTexts.cancel,
                                textStyle: AppTextStyle.bodySmallBold
                                    .copyWith(fontSize: 12.sp, color: AppColors.statesError500),
                              )
                            ],
                          ),
                        if (commentsController.commentsHistoryListing[profileId].commentLocaleModel
                                .value.replyingTo !=
                            null)
                          WidgetSpacer(
                            height: 8.h,
                          ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Expanded(
                              child: CommonTextFieldNewWithLabel(
                                controller: commentsController
                                    .commentsHistoryListing[profileId].commentTextController,
                                outerLabelText: "",
                                maxLines: 4,
                                minLines: 1,
                                autoFocused: commentsController.commentsHistoryListing[profileId]
                                            .commentLocaleModel.value.isReply ==
                                        true
                                    ? true
                                    : false,
                                hintText:
                                    "${AppTexts.commentAs} ${Get.find<UserController>().userModel.value.firstName} ${Get.find<UserController>().userModel.value.lastName}",
                                contentPadding:
                                    EdgeInsets.symmetric(vertical: 8.5.h, horizontal: 16.w),
                                showLabel: false,
                                // suffixSvg: AppAssets.switchAccount,
                                //  suffixOnTap: () {
                                //  //  Util.chooseProfileToCommentFrom();
                                //  },
                                autoValidateMode: AutovalidateMode.onUserInteraction,
                                onSaved: (v) {},
                                validator: (v) {
                                  if (v?.trim().isEmpty ?? true) {
                                    return AppTexts.emptyField;
                                  } else if ((v?.trim().length ?? 0) > 400) {
                                    return AppTexts.textTooLong;
                                  } else {
                                    return null;
                                  }
                                },
                                onChanged: (value) {
                                  commentsController.commentsHistoryListing[profileId]
                                      .commentLocaleModel.value.text = value;
                                  commentsController.update();
                                },
                              ),
                            ),
                            WidgetSpacer(
                              width: 8.w,
                            ),
                            CommonIconButton(
                              svg: AppAssets.send,
                              onTap: commentsController.isLoading == false
                                  ? () async {
                                      if (commentKey.currentState!.validate()) {
                                        closeKeyBoard(context);
                                        commentsController.commentsHistoryListing[profileId]
                                                .commentLocaleModel.value.userId =
                                            Get.find<UserController>().userModel.value.id!;
                                        if (commentsController.commentsHistoryListing[profileId]
                                                .commentLocaleModel.value.id ==
                                            null) {
                                          if (commentsController.commentsHistoryListing[profileId]
                                                      .commentLocaleModel.value.parentId !=
                                                  null &&
                                              commentsController.commentsHistoryListing[profileId]
                                                      .commentLocaleModel.value.parentId !=
                                                  0) {
                                            await commentsController.addAReplyToAComment(
                                                profileId,
                                                commentsController.commentsHistoryListing[profileId]
                                                    .commentLocaleModel.value);
                                          } else {
                                            commentsController.isLoading = true;
                                            commentsController.update();
                                            GeneralResponseModel? generaLResponse =
                                                await Get.find<HomeController>().addCommentOnTap(
                                                    commentsController
                                                        .commentsHistoryListing[profileId]
                                                        .commentLocaleModel
                                                        .value);
                                            commentsController.isLoading = false;
                                            commentsController.update();
                                            if (generaLResponse != null) {
                                              commentsController.addNewCommentToListing(
                                                  profileId,
                                                  commentsController
                                                      .commentsHistoryListing[profileId]
                                                      .globalTimelineModel!
                                                      .id!,
                                                  generaLResponse);
                                              // commentsController.commentsHistoryListing[profileId]
                                              //     .commentTextController
                                              //     .clear();
                                              // commentsController.commentsHistoryListing[profileId]
                                              //     .commentsListing ??= [];
                                              // commentsController
                                              //     .commentsHistoryListing[profileId].commentsListing
                                              //     ?.add(GlobalCommentModel.fromJson(
                                              //         generaLResponse.data));
                                              // commentsController.update();
                                            }
                                          }
                                        } else {
                                          await commentsController.updateCommentRequest(
                                              commentsController.commentsHistoryListing[profileId]
                                                  .commentLocaleModel.value);
                                        }
                                      }
                                    }
                                  : () {},
                              showBorder: false,
                              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                              fillColor: (commentsController.commentsHistoryListing[profileId]
                                              .commentLocaleModel.value.text?.isNotEmpty ??
                                          false) &&
                                      commentsController.isLoading == false
                                  ? AppColors.primary
                                  : AppColors.generalDisabled,
                              iconColor: (commentsController.commentsHistoryListing[profileId]
                                              .commentLocaleModel.value.text?.isNotEmpty ??
                                          false) &&
                                      commentsController.isLoading == false
                                  ? AppColors.white
                                  : AppColors.generalOnDisabled,
                              iconSize: 20.sp,
                            )
                          ],
                        )
                      ],
                    ),
                  ),
          ),
        ],
      ),
    ));
  }
}
