import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/post_statistics_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';

///post liker/'s listing widget
///
class LikedListing extends StatelessWidget {
  const LikedListing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PostStatisticsController>(builder: (postStatisticsController) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16.0.w,
        ),
        child: Column(
          children: [
            WidgetSpacer(
              height: 12.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "${postStatisticsController.postStatisticsData.last.likesCount} ${AppTexts.likes}",
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            if (postStatisticsController.postStatisticsData.last.likers == null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 10,
                ),
              )
            else if (postStatisticsController.postStatisticsData.last.likers?.isEmpty ?? true)
              const Expanded(
                child: Center(
                  child: NoDataFound(
                    title: "No Data Found",
                    subTitle: "There's nothing here",
                  ),
                ),
              )
            else if (postStatisticsController.postStatisticsData.last.likers?.isNotEmpty ?? false)
              Expanded(
                child: ListView.builder(
                    controller:
                        postStatisticsController.postStatisticsData.last.likersScrollController,
                    itemCount: postStatisticsController.postStatisticsData.last.likers?.length ?? 0,
                    shrinkWrap: false,
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0.h),
                        child: UsersListItemWidget(
                          imagePath: postStatisticsController
                              .postStatisticsData.last.likers?[index].profileImage,
                          title:
                              '${postStatisticsController.postStatisticsData.last.likers![index].firstName!} ${postStatisticsController.postStatisticsData.last.likers![index].lastName!}',
                          isFollowed: postStatisticsController
                              .postStatisticsData.last.likers?[index].isFollowed,
                          subTitle: postStatisticsController
                              .postStatisticsData.last.likers?[index].address,
                          onPressed: () {
                            Get.put(ProfileViewController());
                            Get.find<ProfileViewController>().goToUserDetailsScreen(
                                postStatisticsController.postStatisticsData.last.likers![index].id!,
                                isPublicView: postStatisticsController
                                            .postStatisticsData.last.likers![index].id !=
                                        Get.find<UserController>().userModel.value.id
                                    ? true
                                    : false);
                          },
                          unfollowOnTap:
                              postStatisticsController.postStatisticsData.last.likers![index].id !=
                                      Get.find<UserController>().userModel.value.id
                                  ? () {
                                      followUnFollowDataController.followUnFollowOnTap(
                                          postStatisticsController
                                              .postStatisticsData.last.likers![index],
                                          FollowablePlaces.postCommentsLikesListing,
                                          pageType: PageTypeEnums.User,
                                          isGeneralSearch: false);
                                    }
                                  : null,
                          onFollowTap:
                              postStatisticsController.postStatisticsData.last.likers![index].id !=
                                      Get.find<UserController>().userModel.value.id
                                  ? () {
                                      followUnFollowDataController.followUnFollowOnTap(
                                          postStatisticsController
                                              .postStatisticsData.last.likers![index],
                                          FollowablePlaces.postCommentsLikesListing,
                                          pageType: PageTypeEnums.User,
                                          isGeneralSearch: false);
                                    }
                                  : null,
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
