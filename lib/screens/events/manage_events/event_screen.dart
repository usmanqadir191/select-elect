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
import 'package:select_elect/model/local/add_event/local_add_event.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/events/manage_events/my_events.dart';

class EventScreen extends StatelessWidget {
  final int index;

  const EventScreen({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(centerTitle: false, title: AppTexts.manageEvent, actions: [
        CommonIconButton(
          onTap: () {
            Get.find<DiscoverSearchController>().animateSearchTabToRelatedTab(PageTypeEnums.Event);
            Get.find<DiscoverSearchController>().isGeneralSearch.value = true;
            Get.find<DiscoverSearchController>().update();
            Get.toNamed(routeSearch);
          },
          svg: AppAssets.search,
          showBorder: false,
          iconColor: AppColors.generalPrimary,
          padding: EdgeInsets.symmetric(
              horizontal:
                  Get.find<EventController>().eventsDataListing[index].isPublic ? 16.w : 4.w),
        ),
        CommonIconButton(
          onTap: () {
            Get.find<EventController>().clearAddNewLocalData();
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
            Expanded(
              child: MyEvents(
                index: index,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
