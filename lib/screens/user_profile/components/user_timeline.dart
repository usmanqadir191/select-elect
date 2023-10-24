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

  const UserTimeLine({super.key, this.isPrivateView = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileViewController>(builder: (profileViewController) {
      return Container(
        color: AppColors.generalBG1,
        child: Column(
          children: [
            if (profileViewController.timelineListing == null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 8,
                ),
              )
            else if (profileViewController.timelineListing!.isEmpty)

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
                    controller: profileViewController.timelineScrollController,
                    itemCount:
                        profileViewController.timelineListing?.length ?? 0,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        child: NewsFeedWidget(
                          fromProfile: true,
                          title: returnNameForPost(
                              profileViewController
                                  .timelineListing?[index].user,
                              profileViewController
                                  .timelineListing?[index].page),
                          globalTimelineModel:
                              profileViewController.timelineListing?[index],
                          captionReadMoreOnTap: () {
                            profileViewController.readMorePostCaption(
                                profileViewController.timelineListing?[index]);
                          },
                          isLiked: profileViewController
                              .timelineListing?[index].isLiked,
                          captionReadLessOnTap: () {
                            profileViewController.readLessPostCaption(
                                profileViewController.timelineListing?[index]);
                          },
                          likeOnTap: () {
                            profileViewController
                                        .timelineListing?[index].isLiked ==
                                    true
                                ? Get.find<HomeController>().unlikeAPost(
                                    profileViewController
                                        .timelineListing![index].id!)
                                : Get.find<HomeController>().likeAPost(
                                    profileViewController
                                        .timelineListing![index].id!);
                          },
                          commentOnTap: () {
                            Get.toNamed(routeCommentsScreen,
                                arguments: profileViewController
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
