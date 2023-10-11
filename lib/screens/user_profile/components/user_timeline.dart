import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';

class UserTimeLine extends StatelessWidget {
  const UserTimeLine({super.key});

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
                      child: const NoPoliticianExist(
                        title: AppTexts.noPoliticianFound,
                        subTitle: AppTexts.addPolitician,
                      ),
                    )),
              )
            else
              Expanded(
                child: ListView.builder(
                    itemCount:
                        profileViewController.timelineListing?.length ?? 0,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        child: NewsFeedWidget(
                          fromProfile: true,
                          globalTimelineModel:
                              profileViewController.timelineListing?[index],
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
