import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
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
                    title: AppTexts.noPostsHeading,
                    subTitle: "No records found against your search",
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
                            fromProfile: false,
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
                            captionReadMoreOnTap: () {
                              discoverSearchController.readMorePostCaption(
                                  discoverSearchController.discoverSearchModel
                                      ?.searchedPosts?[index]);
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
