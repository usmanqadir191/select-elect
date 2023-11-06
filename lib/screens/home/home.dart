import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home/home_find_ballot/home_find_ballot.dart';
import 'package:select_elect/screens/home/home_newsfeed/home_news_feed.dart';
import 'package:select_elect/utils/extra_function.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        resizeToAvoidBottomInset: false,
        appBar: customAppBar(
          showBackButton: false,
          title: AppTexts.home,
          titleSpacing: 16.w,
          centerTitle: false,
          actions: [
            AppBarActionButton(
                onTap: () {
                  Get.find<DiscoverSearchController>().isGeneralSearch.value = true;
                  Get.find<DiscoverSearchController>().searchController.clear();
                  Get.find<DiscoverSearchController>().update();
                  Get.toNamed(routeSearch, arguments: true);
                },
                svg: AppAssets.search),
            WidgetSpacer(
              width: 16.w,
            ),
            AppBarActionButton(onTap: () {}, svg: AppAssets.chatIcon),
            WidgetSpacer(
              width: 16.w,
            )
          ],
          // bottom:
        ),
        body: DefaultTabController(
          length: 2,
          child: Column(
            children: [
              commonTabBar(
                tabs,
              ),
              Expanded(
                child: Container(
                  color: AppColors.background,
                  child: const TabBarView(
                    // controller: homeController.tabController,
                    children: [HomeFindBallot(), HomeNewsFeed()],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
