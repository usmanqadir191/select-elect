import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_notification_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/filter_chip/common_filter_chip.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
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
          showBackButton: true,
          title: AppTexts.notification,
          centerTitle: false,
          titleSpacing: 0.w,
          scrollUnderElevation: 0.0,
          actions: [
            // WidgetSpacer(
            //   width: 8.w,
            // ),
            // CommonIconButton(
            //   onTap: () {
            //     Get.find<DiscoverSearchController>()
            //         .animateSearchTabToRelatedTab(PageTypeEnums.Post);
            //     Get.toNamed(routeSearch);
            //   },
            //   svg: AppAssets.search,
            //   showBorder: false,
            // ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: CommonPopUpMenuButton(
                items: const [
                  [AppTexts.markAllAsRead, AppAssets.envelopeOpen],
                  [AppTexts.markAllAsUnread, AppAssets.envelope],
                ],
                width: 150.w,
                onSelected: (value) {
                  if (value == 0) {
                    Get.find<NotificationController>().markAsReadNotificationsRequest(null);
                  } else if (value == 1) {
                    Get.find<NotificationController>().markAsUnreadNotificationsRequest(null);
                  }
                },
              ),
            ),
          ],
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WidgetSpacer(
              height: 12.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                children: [
                  if (notificationCon.selectedNotificationFilter.value.isNotEmpty ||
                      notificationCon.selectedSortFilter.value.isNotEmpty)
                    InkWell(
                      onTap: () {
                        notificationCon.clearNotificationFilters();
                        notificationCon.getNotificationsListingRequest(
                            updatePage: false);
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 8.w),
                        child: SvgPicture.asset(
                          AppAssets.crossCircle,
                          width: 16.w,
                          height: 16.w,
                        ),
                      ),
                    ),
                  Material(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(5.r),
                    child: InkWell(
                      customBorder: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40.r),
                      ),
                      onTap: () {
                        notificationCon.updateSelectedNotificationFilter(AppTexts.unReadAll);
                        notificationCon.notifications = null;
                        notificationCon.localNotificationFilter.value.unread = 1;
                        notificationCon.update();
                        notificationCon.getNotificationsListingRequest(
                            updatePage: false);
                      },
                      child: Container(
                        margin: EdgeInsets.only(right: 8.h),
                        child: CommonFilterChip(
                          text: AppTexts.unReadAll,
                          bgColor: notificationCon.selectedNotificationFilter.value.isEmpty
                              ? AppColors.white
                              : AppColors.primary,
                          textColor: notificationCon.selectedNotificationFilter.value.isEmpty
                              ? AppColors.generalPrimary
                              : AppColors.white,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Util.notificationPagesSort();
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                      decoration: BoxDecoration(
                          color: notificationCon.selectedSortFilter.value.isEmpty
                              ? AppColors.white
                              : AppColors.primary,
                          borderRadius: BorderRadius.circular(50.r),
                          border: Border.all(color: AppColors.generalTertiary)),
                      child: Row(
                        children: [
                          Text(
                            notificationCon.selectedSortFilter.value.isEmpty
                                ? AppTexts.sort
                                : notificationCon.selectedSortFilter.value,
                            style: AppTextStyle.captionMedium.copyWith(
                              color: notificationCon.selectedSortFilter.value.isEmpty
                                  ? AppColors.generalPrimary
                                  : AppColors.white,
                            ),
                          ),
                          WidgetSpacer(
                            width: 4.w,
                          ),
                          Icon(
                            Icons.arrow_drop_down,
                            color: notificationCon.selectedSortFilter.value.isEmpty
                                ? AppColors.generalPrimary
                                : AppColors.white,
                          )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            if (notificationCon.notifications == null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 8,
                ),
              )
            else if (notificationCon.notifications!.isEmpty)

              ///no politician
              ///found widget
              Expanded(
                child: Align(
                    alignment: Alignment.center,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: NoDataFound(
                        title: "No data found",
                        subTitle: "No notifications found",
                        showRefreshButton: true,
                        refreshOnTap: () async {
                          notificationCon.notifications = null;
                          notificationCon.update();
                          await notificationCon.getNotificationsListingRequest(updatePage: false);
                        },
                      ),
                    )),
              )
            else
              Expanded(
                child: RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: () async {
                    await notificationCon.getNotificationsListingRequest(updatePage: false);
                  },
                  child: ListView.builder(
                    shrinkWrap: true,
                    controller: notificationCon.notificationsScrollController,
                    itemCount: notificationCon.notifications?.length ?? 0,
                    physics: const ScrollPhysics(),
                    padding: EdgeInsets.only(bottom: Platform.isIOS ? 32.h : 16.h),
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          notificationCon.markAsReadNotificationsRequest(
                              notificationCon.notifications?[index].id!);
                          notificationCon.getSingleNotificationDetail(
                              notificationCon.notifications?[index] ?? GlobalNotificationModel());
                          notificationCon.routeNotificationBasesOnType();
                        },
                        child: NotificationWidget(
                          imageUrl: notificationCon.notifications?[index].image,
                          title: notificationCon.notifications?[index].title,
                          date: functionToFormatTheDate(
                              notificationCon.notifications?[index].createdAt ?? "", [
                            "M",
                            " ",
                            "dd",
                            ", ",
                            "yyyy",
                            " at ",
                            "hh",
                            ":",
                            "nn",
                            " ",
                            "am",
                          ]),
                          description: notificationCon.notifications?[index].description,
                          unRead: notificationCon.notifications?[index].status ==
                                  NotificationStatuses.read.name
                              ? false
                              : true,
                          name: notificationCon.notifications?[index].resourceName,
                          iconUrl: notificationCon.notifications![index].description!
                                  .contains("Follow Request")
                              ? AppAssets.followIconSvg
                              : notificationCon.notifications![index].description!
                                      .contains("Comment Added")
                                  ? AppAssets.commentSvg
                                  : notificationCon.notifications![index].description!
                                          .contains("Post Like")
                                      ? AppAssets.likeIconSvg
                                      : notificationCon.notifications![index].description!
                                              .contains("Volunteer Request")
                                          ? AppAssets.volunteerIconSvg
                                          : null,
                        ),
                      );
                    },
                  ),
                ),
              ),
            if(notificationCon.isLoadingData)
              Util().loadingStateForListing(context)
          ],
        ),
      );
    });
  }
}
