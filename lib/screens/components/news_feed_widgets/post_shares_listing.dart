import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/post_statistics_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';

///post sharers listing widget
///
class PostSharersListing extends StatelessWidget {
  const PostSharersListing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PostStatisticsController>(
        builder: (postStatisticsController) {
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
                  "${postStatisticsController.postStatisticsData.last.shares} ${AppTexts.shares}",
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
            else if (postStatisticsController
                    .postStatisticsData.last.shares?.isEmpty ??
                true)
              const Expanded(
                child: Center(
                  child: NoPoliticianExist(
                    title: "No Data Found",
                    subTitle: "There's nothing here",
                  ),
                ),
              )
            else if (postStatisticsController
                    .postStatisticsData.last.likers?.isNotEmpty ??
                false)
              Expanded(
                child: ListView.builder(
                    controller: postStatisticsController
                        .postStatisticsData.last.sharesScrollController,
                    itemCount: postStatisticsController
                            .postStatisticsData.last.shares?.length ??
                        0,
                    shrinkWrap: false,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        child: UsersListItemWidget(
                          title:
                              "${postStatisticsController.postStatisticsData.last.shares![index].firstName!} ${postStatisticsController.postStatisticsData.last.shares![index].lastName!}",
                          isFollowed: postStatisticsController
                              .postStatisticsData
                              .last
                              .shares![index]
                              .isFollowed,
                          onPressed: () {},
                          onFollowTap: () {},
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
