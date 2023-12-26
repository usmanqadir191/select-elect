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
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/home/home_find_ballot/home_find_ballot.dart';
import 'package:select_elect/screens/home/home_newsfeed/home_news_feed.dart';
import 'package:select_elect/utils/extra_function.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({
    super.key,
  });

  final GlobalKey<ScaffoldState> _key = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        resizeToAvoidBottomInset: false,
        key: _key,
        // drawer: const Drawer(
        //   child: HomeDrawer(),
        // ),
        appBar: customAppBar(
          showBackButton: false,
          title: AppTexts.home,
          titleSpacing: 16.w,
          centerTitle: false,
          // leadingWidget: GestureDetector(
          //   onTap: () {
          //     _key.currentState?.openDrawer();
          //   },
          //   child: Row(
          //     crossAxisAlignment: CrossAxisAlignment.center,
          //     children: [
          //       WidgetSpacer(
          //         width: 3.w,
          //       ),
          //       IconButton(
          //         onPressed: null,
          //         icon: SvgPicture.asset(
          //           AppAssets.menuBurgerSvg,
          //           width: 16.w,
          //           height: 20.w,
          //           fit: BoxFit.contain,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
          actions: [
            CommonIconButton(
              onTap: () {
                Get.find<DiscoverSearchController>().isGeneralSearch.value = true;
                Get.find<DiscoverSearchController>().searchController.clear();
                Get.find<DiscoverSearchController>().update();
                Get.toNamed(routeSearch, arguments: true);
              },
              svg: AppAssets.search,
              showBorder: false,
            ),

            CommonIconButton(
              onTap: () {
                Get.toNamed(routeNotificationScreen);
              },
              svg: AppAssets.bellDarker,
              showBorder: false,
            ),
            // AppBarActionButton(onTap: () {}, svg: AppAssets.chatIcon),
            // WidgetSpacer(
            //   width: 16.w,
            // )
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
