import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/events/public_explore/explore_tabs/explore_tab.dart';
import 'package:select_elect/screens/events/public_explore/explore_tabs/my_events_tab.dart';
import 'package:select_elect/utils/extra_function.dart';

class ExploreEvents extends StatelessWidget {
  final int index;

  const ExploreEvents({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(centerTitle: false, title: AppTexts.event, actions: [
        CommonIconButton(
          onTap: () {
            Get.find<DiscoverSearchController>().animateSearchTabToRelatedTab(PageTypeEnums.Event);
            Get.find<DiscoverSearchController>().isGeneralSearch.value = true;
            Get.find<DiscoverSearchController>().update();
            Get.toNamed(routeSearch);
          },
          svg: AppAssets.search,
          showBorder: false,
          iconSize: 16.h,
          iconColor: AppColors.generalPrimary,
          padding: EdgeInsets.symmetric(horizontal: 4.w),
        ),
        CommonIconButton(
          onTap: () {
            Get.find<EventController>().clearAddNewLocalData();
            Get.toNamed(routeAddNewEvent);
          },
          svg: AppAssets.add,
          showBorder: false,
          iconSize: 16.h,
          iconColor: AppColors.generalPrimary,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
        )
      ]),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            commonTabBar(publicExploreEvent,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
            Expanded(
              child: Container(
                color: AppColors.background,
                child: TabBarView(
                  children: [
                    const ExploreTab(),
                    MyEventTabs(
                      index: index,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
