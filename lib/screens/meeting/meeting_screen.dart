import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/controller/party_controller.dart';

import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/meeting/meeting_screen_tabs/manage_meetings.dart';
import 'package:select_elect/utils/extra_function.dart';

class MeetingScreen extends StatelessWidget {
  final bool? isPrivate;

  const MeetingScreen({super.key, this.isPrivate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(centerTitle: false, title: AppTexts.meetings, actions: [
        // CommonIconButton(
        //   onTap: () {
        //     ///TODO fo search from meeting dashboard
        //   },
        //   svg: AppAssets.search,
        //   showBorder: false,
        //   iconColor: AppColors.generalPrimary,
        //   padding: (Get.find<PartyController>().partyDetail?.page?.createdBy !=
        //           Get.find<UserController>().userModel.value.id)
        //       ? EdgeInsets.symmetric(horizontal: 4.w)
        //       : EdgeInsets.symmetric(horizontal: 16.w),
        // ),
        // if (Get.find<PartyController>().partyDetail?.page?.createdBy ==
        //     Get.find<UserController>().userModel.value.id)

        if (isPrivate == true)
          CommonIconButton(
            onTap: () {
              Get.toNamed(routeCreateMeeting);
            },
            svg: AppAssets.add,
            showBorder: false,
            iconColor: AppColors.generalPrimary,
            padding: EdgeInsets.symmetric(horizontal: 16.w),
          ),
      ]),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            commonTabBar(meetingTabs,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
            Expanded(
              child: SmartRefresher(
                controller: Get.find<MeetingController>().pageMeetingsRefreshController,
                scrollController: Get.find<MeetingController>().manageMeetingScrollController,
                onRefresh: () async {
                  await Get.find<MeetingController>().getMeetingListApi(
                      userId: Get.find<PartyController>().partyDetail!.page!.user!.id.toString());
                  Get.find<MeetingController>().pageMeetingsRefreshController.refreshCompleted();
                },
                child: Container(
                  color: AppColors.background,
                  child: const TabBarView(
                    children: [
                      ManageMeeting(meetingStatusEnums: MeetingStatusEnums.manage),
                      ManageMeeting(meetingStatusEnums: MeetingStatusEnums.upcoming),
                      ManageMeeting(meetingStatusEnums: MeetingStatusEnums.past),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
