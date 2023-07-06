import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/buttons/text_icon_button.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_caption_widget.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_like_share_comment.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_media_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/utils/util.dart';

class NewsFeedWidget extends StatelessWidget {
  const NewsFeedWidget({Key? key}) : super(key: key);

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
                            Text(
                              "Cory Skinner",
                              style: AppTextStyle.bodySmallBold
                                  .copyWith(fontSize: 14.sp),
                            ),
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
                            Text(
                              AppTexts.follow,
                              style: AppTextStyle.bodySmallBold
                                  .copyWith(color: AppColors.secondary500),
                            )
                          ],
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "23m",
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
                              iconPath: AssetNames.lock,
                              height: 12.h,
                              width: 12.w,
                            )
                          ],
                        )
                      ],
                    ),
                  ],
                ),
                TextIconButton(
                  onPressed: () {
                    Util.feedPostActionButtonSheet(context);
                  },
                  iconPath: AssetNames.menu,
                  height: 32.h,
                  width: 32.w,
                )
              ],
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            const PostCaptionWidget(),
            WidgetSpacer(
              height: 12.h,
            ),
            const PostMediaWidget(),
            WidgetSpacer(
              height: 5.h,
            ),
            const PostLikeCommentShareWidgets()
          ],
        ),
      ),
    );
  }
}
