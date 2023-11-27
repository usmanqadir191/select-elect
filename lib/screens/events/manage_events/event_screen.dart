import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/events/manage_events/my_events.dart';
import 'package:select_elect/screens/events/public_explore/explore_tabs/explore_tab.dart';
import 'package:select_elect/screens/events/public_explore/explore_tabs/my_events_tab.dart';
import 'package:select_elect/utils/extra_function.dart';

class EventScreen extends StatelessWidget {
  const EventScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(centerTitle: false, title: AppTexts.event, actions: [
        SvgPicture.asset(AppAssets.search),
        WidgetSpacer(
          width: 16.w,
        ),
        CommonIconButton(
          onTap: () {
            Get.toNamed(routeAddNewEvent);
          },
          svg: AppAssets.add,
          showBorder: false,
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
                    // ExploreTab(),
                    Container(),
                    MyEvents(),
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
