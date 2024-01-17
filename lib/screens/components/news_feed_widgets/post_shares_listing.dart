import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/post_statistics_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/statisticsReflectionFunctions/profile_details_routing.dart';
import 'package:select_elect/utils/extra_function.dart';

///post sharers listing widget
///
class PostSharersListing extends StatelessWidget {
  const PostSharersListing({Key? key}) : super(key: key);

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
                  "${postStatisticsController.postStatisticsData.last.sharesCount} ${AppTexts.shares}",
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            if (postStatisticsController.postStatisticsData.last.shares == null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 10,
                ),
              )
            else if (postStatisticsController.postStatisticsData.last.shares?.isEmpty ?? true)
              const Expanded(
                child: Center(
                  child: NoDataFound(
                    title: "No Data Found",
                    subTitle: "There's nothing here",
                  ),
                ),
              )
            else if (postStatisticsController.postStatisticsData.last.shares?.isNotEmpty ?? false)
              Expanded(
                child: ListView.builder(
                    controller:
                        postStatisticsController.postStatisticsData.last.sharesScrollController,
                    itemCount: postStatisticsController.postStatisticsData.last.shares?.length ?? 0,
                    shrinkWrap: false,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        child: UsersListItemWidget(
                          imagePath: addBaseUrlToImagePath(postStatisticsController
                              .postStatisticsData.last.shares![index].profileImage),
                          title:
                              "${postStatisticsController.postStatisticsData.last.shares![index].firstName!} ${postStatisticsController.postStatisticsData.last.shares![index].lastName ?? ""}",
                          isFollowed: postStatisticsController
                              .postStatisticsData.last.shares![index].isFollowed,
                          onPressed: () {
                            ProfileDetailsRouting().goToProfileDetailsFromPosts(
                                postStatisticsController.postStatisticsData.last.shares![index]);
                          },
                          onFollowTap: isShowFollowOnListing(
                                  postStatisticsController.postStatisticsData.last.shares![index])
                              ? () {
                                  followUnFollowDataController.followUnFollowOnTap(
                                      postStatisticsController
                                          .postStatisticsData.last.shares![index],
                                      FollowablePlaces.postSharesListing,
                                      pageType: PageTypeEnums.User);
                                }
                              : null,
                          unfollowOnTap: isShowFollowOnListing(
                                  postStatisticsController.postStatisticsData.last.shares![index])
                              ? () {
                                  followUnFollowDataController.followUnFollowOnTap(
                                      postStatisticsController
                                          .postStatisticsData.last.shares![index],
                                      FollowablePlaces.postSharesListing,
                                      pageType: PageTypeEnums.User);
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
