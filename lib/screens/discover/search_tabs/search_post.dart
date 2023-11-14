import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/utils/extra_function.dart';

class SearchPost extends StatelessWidget {
  final bool? isGeneral;

  const SearchPost({super.key, this.isGeneral});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(
        builder: (discoverSearchController) {
      return Column(
        children: [
          if (discoverSearchController.discoverSearchModel?.searchedPosts ==
              null)
            const Expanded(
              child: ListViewShimmer(
                totalItems: 6,
              ),
            )
          else if (discoverSearchController
                  .discoverSearchModel?.searchedPosts?.isEmpty ??
              true)
            const Expanded(
              child: Align(
                  alignment: Alignment.center,
                  child: NoPoliticianExist(
                    title: "No Data Found",
                    subTitle: "No posts found against your search",
                  )),
            )
          else
            Expanded(
              child: Container(
                color: AppColors.generalBG1,
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: 46.h,
                  ),
                  child: ListView.builder(
                      itemCount: discoverSearchController
                              .discoverSearchModel?.searchedPosts?.length ??
                          0,
                      physics: const ScrollPhysics(),
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 8.h),
                          child: NewsFeedWidget(
                            index: index,
                            fromProfile: false,
                            timelineTypeEnum: TimelineTypeEnums.Search,
                            globalTimelineModel: discoverSearchController
                                .discoverSearchModel?.searchedPosts?[index],
                            title: returnNameForPost(
                                discoverSearchController.discoverSearchModel
                                    ?.searchedPosts?[index].user,
                                discoverSearchController.discoverSearchModel
                                    ?.searchedPosts?[index].page),
                            captionReadLessOnTap: () {
                              discoverSearchController.readLessPostCaption(
                                  discoverSearchController.discoverSearchModel
                                      ?.searchedPosts?[index]);
                            },
                            isLiked: discoverSearchController
                                .discoverSearchModel!
                                .searchedPosts![index]
                                .isLiked,
                            captionReadMoreOnTap: () {
                              discoverSearchController.readMorePostCaption(
                                  discoverSearchController.discoverSearchModel
                                      ?.searchedPosts?[index]);
                            },
                            likeOnTap: () {
                              (discoverSearchController.discoverSearchModel!
                                          .searchedPosts![index].isLiked ??
                                      false)
                                  ? Get.find<HomeController>().unlikeAPost(
                                      discoverSearchController
                                          .discoverSearchModel!
                                          .searchedPosts![index]
                                          .id!)
                                  : Get.find<HomeController>().likeAPost(
                                      discoverSearchController
                                          .discoverSearchModel!
                                          .searchedPosts![index]
                                          .id!);
                            },
                            commentOnTap: () {
                              Get.toNamed(routeCommentsScreen,
                                  arguments: discoverSearchController
                                      .discoverSearchModel!
                                      .searchedPosts![index]);
                            },
                          ),
                        );
                      }),
                ),
              ),
            ),
        ],
      );
    });
  }
}
