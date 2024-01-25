import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';
import 'package:select_elect/screens/components/news_feed_widgets/comment_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/home/home_newsfeed/write_comment.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommentsScreen extends StatelessWidget {
  final int profileId;
  final bool? showAppBar;

  const CommentsScreen({Key? key, required this.profileId, this.showAppBar = true})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommentsController>(builder: (commentsController) {
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light.copyWith(
            systemNavigationBarColor: commentsController
                        .commentsHistoryListing[profileId].globalTimelineModel?.commentStatus ==
                    1
                ? AppColors.background
                : AppColors.generalDisabled,
            statusBarBrightness: Brightness.dark),
        child: Scaffold(
            backgroundColor: AppColors.background,
            appBar: showAppBar!
                ? customAppBar(
                    showBackButton: true,
                    title: AppTexts.comments,
                    centerTitle: false,
                    // actions: [
                    //   Padding(
                    //     padding: EdgeInsets.symmetric(horizontal: 8.w),
                    //     child: CommonIconButton(
                    //       svg: AppAssets.menu,
                    //       onTap: () {},
                    //       showBorder: false,
                    //       iconSize: 20.h,
                    //       splashRadius: 10,
                    //     ),
                    //   ),
                    // ]
                  )
                : null,
            body: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (commentsController.commentsHistoryListing[profileId].commentsListing == null)
                    const Expanded(
                      child: ListViewShimmer(
                        totalItems: 8,
                      ),
                    )
                  else if (commentsController
                          .commentsHistoryListing[profileId].commentsListing?.isEmpty ??
                      false)

                    ///no politician
                    ///found widget
                    Expanded(
                      child: Align(
                          alignment: Alignment.center,
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: const NoDataFound(
                              title: AppTexts.noCommentsFound,
                              subTitle: AppTexts.addCommentToThePost,
                            ),
                          )),
                    )
                  else
                    Expanded(
                        child: ListView.builder(
                            controller: commentsController
                                .commentsHistoryListing[profileId].commentsScrollerController,
                            itemCount: commentsController
                                    .commentsHistoryListing[profileId].commentsListing?.length ??
                                0,
                            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                            itemBuilder: (context, index) {
                              return CommentWidget(
                                index: index,
                                comments: commentsController
                                    .commentsHistoryListing[profileId].commentsListing,
                                hasChild: (commentsController.commentsHistoryListing[profileId]
                                            .commentsListing?[index].replies?.isNotEmpty ??
                                        false)
                                    ? true
                                    : false,
                                comment: commentsController
                                    .commentsHistoryListing[profileId].commentsListing?[index],
                              );
                            }))
                ],
              ),
            ),
            bottomNavigationBar: showAppBar!
                ? WriteComment(
                    profileId: profileId,
                    commentsController: commentsController,
                  )
                : null),
      );
    });
  }
}
