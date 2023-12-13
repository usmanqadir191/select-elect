import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/event_widgets/common_event_widget.dart';
import 'package:select_elect/screens/components/shimmer/event_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      // padding: EdgeInsets.symmetric(horizontal: 16.w),
      children: [
        WidgetSpacer(
          height: 16.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                AppTexts.eventsYourAreGoingTo,
                style: AppTextStyle.headingH6,
              ),
              Text(
                AppTexts.seeAll,
                style: AppTextStyle.bodySmallBold.copyWith(color: AppColors.secondary500),
              ),
            ],
          ),
        ),
        WidgetSpacer(
          height: 16.h,
        ),
        // EventShimmer(),
        SizedBox(
          height: 414.h,
          child: ListView.builder(
            itemCount: 3,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(left: 16.w, right: 16.w),
            physics: const BouncingScrollPhysics(),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  Get.toNamed(routeExploreEventDetail);
                },
                child: const CommonEventWidget(
                    imageUrl: "",
                    eventTitle: "Event Title",
                    pageTitle: "DEMOCRATS",
                    location: "Lawrence,Kansas",
                    dateTime: "Starts 23 Oct at 12:00 PM",
                    hostName: "Host Name",
                    hostImageUrl: ""),
              );
            },
          ),
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetSpacer(
                height: 16.h,
              ),
              Text(
                AppTexts.exploreEvents,
                style: AppTextStyle.headingH6,
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              ListView.builder(
                itemCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return CommonEventWidget(
                      eventImageHeight: 180.h,
                      margin: EdgeInsets.only(bottom: 12.h),
                      eventImageWidth: double.infinity,
                      imageUrl: "",
                      eventTitle: "Event Title",
                      pageTitle: "DEMOCRATS",
                      location: "Lawrence,Kansas",
                      dateTime: "Starts 23 Oct at 12:00 PM",
                      hostName: "Host Name",
                      buttonWidth: double.infinity,
                      hostImageUrl: "");
                },
              ),
            ],
          ),
        ),
        WidgetSpacer(
          height: 42.h,
        ),
      ],
    );
  }
}
