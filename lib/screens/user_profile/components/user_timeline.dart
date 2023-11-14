import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/utils/extra_function.dart';

class UserTimeLine extends StatelessWidget {
  final bool? isPrivateView;
  final int profileIndex;

  const UserTimeLine(
      {super.key, this.isPrivateView = false, required this.profileIndex});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileViewController>(builder: (profileViewController) {
      return Container(
        color: AppColors.generalBG1,
        child: Column(
          children: [
            if (profileViewController
                    .userProfileDetailsList[profileIndex].timelineListing ==
                null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 8,
                ),
              )
            else if (profileViewController.userProfileDetailsList[profileIndex]
                    .timelineListing?.isEmpty ??
                true)

              ///no politician
              ///found widget
              Expanded(
                child: Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: NoPoliticianExist(
                        title: AppTexts.noPostsHeading,
                        subTitle: isPrivateView!
                            ? AppTexts.tapOnPlusButtonToCreatePost
                            : AppTexts.nothingPostedYetFromThisUser,
                      ),
                    )),
              )
            else
              Expanded(
                child: ListView.builder(
                    controller: profileViewController
                        .userProfileDetailsList[profileIndex]
                        .timelineScrollController,
                    itemCount: profileViewController
                            .userProfileDetailsList[profileIndex]
                            .timelineListing
                            ?.length ??
                        0,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        child: NewsFeedWidget(
                          index: index,
                          fromProfile: isPrivateView,
                          timelineTypeEnum: TimelineTypeEnums.UserTimeline,
                          title: returnNameForPost(
                              profileViewController
                                  .userProfileDetailsList[profileIndex]
                                  .timelineListing?[index]
                                  .user,
                              profileViewController
                                  .userProfileDetailsList[profileIndex]
                                  .timelineListing?[index]
                                  .page),
                          globalTimelineModel: profileViewController
                              .userProfileDetailsList[profileIndex]
                              .timelineListing?[index],
                          captionReadMoreOnTap: () {
                            profileViewController.readMorePostCaption(
                                profileViewController
                                    .userProfileDetailsList[profileIndex]
                                    .timelineListing?[index],
                                index);
                          },
                          isLiked: profileViewController
                              .userProfileDetailsList[profileIndex]
                              .timelineListing?[index]
                              .isLiked,
                          captionReadLessOnTap: () {
                            profileViewController.readLessPostCaption(
                                profileViewController
                                    .userProfileDetailsList[profileIndex]
                                    .timelineListing?[index],
                                index);
                          },
                          likeOnTap: () {
                            profileViewController
                                        .userProfileDetailsList[profileIndex]
                                        .timelineListing?[index]
                                        .isLiked ==
                                    true
                                ? Get.find<HomeController>().unlikeAPost(
                                    profileViewController
                                        .userProfileDetailsList[profileIndex]
                                        .timelineListing![index]
                                        .id!)
                                : Get.find<HomeController>().likeAPost(
                                    profileViewController
                                        .userProfileDetailsList[profileIndex]
                                        .timelineListing![index]
                                        .id!);
                          },
                          commentOnTap: () {
                            Get.toNamed(routeCommentsScreen,
                                arguments: profileViewController
                                    .userProfileDetailsList[profileIndex]
                                    .timelineListing?[index]);
                          },
                          pageTypeEnums: PageTypeEnums.User,
                        ),
                      );
                    }),
              ),
          ],
        ),
      );
    });
  }
}
