import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/post_statistics_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/user_profile/components/user_likes_listing.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../components/news_feed_widgets/post_shares_listing.dart';

class PostInfoScreen extends StatelessWidget {
  const PostInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return GetBuilder<PostStatisticsController>(builder: (postStatisticsController) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
            showBackButton: true,
            title: AppTexts.postInfo,
            centerTitle: false,
          ),
          body: DefaultTabController(
            length: 2,
            child: Column(
              children: [
                commonTabBar(postInfoTabs,
                    controller: homeController.postInfoTabController,
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
                Expanded(
                  child: Container(
                    color: AppColors.background,
                    child: TabBarView(
                      controller: homeController.postInfoTabController,
                      children: const [LikedListing(), PostSharersListing()],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      });
    });
  }
}
