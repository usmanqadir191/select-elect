import 'dart:io';

import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/filter_chip/common_filter_chip.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/notification/component/notification_widget.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<NotificationController>(builder: (notificationCon) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: false,
          title: AppTexts.notification,
          centerTitle: false,
          titleSpacing: 16.w,
          scrollUnderElevation: 0.0,
          actions: [
            WidgetSpacer(
              width: 8.w,
            ),
            AppBarActionButton(
                onTap: () {
                  Get.toNamed(routeSearch);
                },
                svg: AppAssets.search),
            WidgetSpacer(
              width: 4.w,
            ),
            CommonPopUpMenuButton(
              items: const [
                [AppTexts.share, AppAssets.share1],
                [AppTexts.copyLink, AppAssets.copyLinkWhite],
              ],
              onSelected: (value) async {
                if (value == 0) {
                  await shareIndent("Joseph R.Biden", "text");
                } else if (value == 1) {
                  FlutterClipboard.copy('Joseph R.Biden').then((value) {
                    Util.showToast("Copied");
                  });
                }
              },
            ),
            WidgetSpacer(
              width: 16.w,
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WidgetSpacer(
              height: 12.h,
            ),
            SizedBox(
              height: 30.h,
              child: ListView.builder(
                itemCount: notificationFilter.length,
                shrinkWrap: true,
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: EdgeInsets.only(left: 16.w, right: 16.w),
                itemBuilder: (context, index) {
                  return Material(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(5.r),
                    child: InkWell(
                      customBorder: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40.r),
                      ),
                      onTap: () {
                        notificationCon.updateSelectedNotificationFilter(index);
                      },
                      child: Container(
                        margin: EdgeInsets.only(right: 8.h),
                        child: CommonFilterChip(
                          showDropDown: index == 1 ? true : false,
                          text: notificationFilter[index],
                          bgColor:
                              notificationCon.selectedNotificationFilter.value == index
                                  ? AppColors.primary
                                  : AppColors.white,
                          textColor:
                              notificationCon.selectedNotificationFilter.value == index
                                  ? AppColors.white
                                  : AppColors.generalPrimary,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            Expanded(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: 10,
                physics: const ScrollPhysics(),
                padding: EdgeInsets.only(bottom: Platform.isIOS ? 32.h : 16.h),
                itemBuilder: (context, index) {
                  return NotificationWidget(
                    unRead: index == 0 || index == 1 || index == 2,
                  );
                },
              ),
            ),
          ],
        ),
      );
    });
  }
}
