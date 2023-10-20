import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/icon_button_with_count.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_caption_widget.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_media_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class NewsFeedWidget extends StatelessWidget {
  final bool? fromProfile;
  final String? title, issueTxt;
  final bool? isLocked, isIssue, isLiked;
  final Function()? captionReadLessOnTap;
  final Function()? captionReadMoreOnTap;
  final Function()? likeOnTap, commentOnTap;
  final GlobalTimelineModel? globalTimelineModel;
  final PageTypeEnums? pageTypeEnums;

  const NewsFeedWidget(
      {Key? key,
      this.fromProfile,
      this.title,
      this.isLocked = true,
      this.issueTxt,
      this.isIssue,
      this.globalTimelineModel,
      this.captionReadLessOnTap,
      this.captionReadMoreOnTap,
      this.pageTypeEnums,
      this.likeOnTap,
      this.isLiked = false,
      this.commentOnTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      child: Padding(
        padding: EdgeInsets.all(16.h),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    UserAvatar(
                      radius: 20.h,
                      imagePath: returnImageForPost(
                          globalTimelineModel?.user, globalTimelineModel?.page),
                      errorText: splitFullNameToFirstAndLastName(title ?? ""),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(title ?? "@user",
                                style: AppTextStyle.bodySmallBold),
                            if (fromProfile != true &&
                                isShowFollowOnTimeLine(
                                    globalTimelineModel?.user,
                                    globalTimelineModel?.page))
                              Row(
                                children: [
                                  WidgetSpacer(
                                    width: 5.w,
                                  ),
                                  Container(
                                    height: 3,
                                    width: 3,
                                    decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: AppColors.generalSecondary),
                                  ),
                                  WidgetSpacer(
                                    width: 5.w,
                                  ),
                                  Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () {},
                                      child: Text(
                                        AppTexts.follow,
                                        style: AppTextStyle.bodySmallBold
                                            .copyWith(
                                                color: AppColors.secondary500,
                                                fontSize: 14.sp),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              postTimeFormat(globalTimelineModel!.updatedAt ??
                                  DateTime.now().toUtc().toString()),
                              style: AppTextStyle.captionRegular.copyWith(
                                  fontSize: 12.sp,
                                  color: AppColors.generalSecondary),
                            ),
                            WidgetSpacer(
                              width: 4.w,
                            ),
                            Container(
                              height: 3,
                              width: 3,
                              decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.generalSecondary),
                            ),
                            WidgetSpacer(
                              width: 4.w,
                            ),
                            SvgDisplayComponent(
                              iconPath: globalTimelineModel?.status ==
                                      PostPrivacyEnum.private.name
                                  ? AppAssets.lock
                                  : AppAssets.global,
                              height: 12.h,
                              width: 12.w,
                              color: AppColors.generalSecondary,
                            )
                          ],
                        )
                      ],
                    ),
                  ],
                ),
                CommonIconButton(
                  onTap: () {
                    Util.feedPostActionButtonSheet(context,
                        fromProfile: fromProfile);
                  },
                  svg: AppAssets.menu,
                  showBorder: false,
                  splashRadius: 0.1,
                )
              ],
            ),
            if (globalTimelineModel?.description?.isNotEmpty ?? false)
              WidgetSpacer(
                height: 12.h,
              ),
            PostCaptionWidget(
              isIssue: isIssue,
              issueText: globalTimelineModel?.description ?? "",
              readLessOnTap: captionReadLessOnTap,
              isExpanded: globalTimelineModel?.isExpanded,
              readMoreOnTap: captionReadMoreOnTap,
            ),
            if (globalTimelineModel?.description?.isNotEmpty ?? false)
              WidgetSpacer(
                height: 12.h,
              ),
            if (globalTimelineModel?.postMedia?.isNotEmpty ?? false)
              PostMediaWidget(
                postMedia: globalTimelineModel!.postMedia!,
                globalTimelineModel: globalTimelineModel,
                pageTypeEnums: pageTypeEnums,
              ),
            WidgetSpacer(
              height: 5.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButtonWithCount(
                  iconWidth: 22.w,
                  iconHeight: 19.04.h,
                  iconPath: isLiked! ? AppAssets.likedSvg : AppAssets.like,
                  countWithUnit:
                      globalTimelineModel?.likesCount?.toString() ?? "0",
                  color: AppColors.generalSecondary,
                  textOnTap: () {
                    Get.toNamed(routePostInfo);
                  },
                  iconOnTap: likeOnTap,
                ),
                WidgetSpacer(
                  width: 30.w,
                ),
                GestureDetector(
                  onTap: commentOnTap,
                  child: IconButtonWithCount(
                    iconWidth: 20.w,
                    iconHeight: 17.04.h,
                    iconPath: AppAssets.comment,
                    countWithUnit:
                        globalTimelineModel?.commentsCount?.toString() ?? "0",
                    color: AppColors.generalSecondary,
                  ),
                ),
                WidgetSpacer(
                  width: 30.w,
                ),
                IconButtonWithCount(
                  textOnTap: () {
                    Get.toNamed(routePostInfo);
                  },
                  iconWidth: 30.w,
                  iconHeight: 30.h,
                  iconPath: AppAssets.share,
                  countWithUnit:
                      globalTimelineModel?.sharesCount?.toString() ?? "0",
                  color: AppColors.generalSecondary,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
