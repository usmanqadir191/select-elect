import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';

class UserProfileStateVolunteered extends StatelessWidget {
  const UserProfileStateVolunteered({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StatesController>(builder: (statesController) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            WidgetSpacer(
              height: 12.h,
            ),
            Text(
              "${statesController.statisticsData.last.volunteeredCount} ${AppTexts.volunteered}",
              style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            if (statesController.statisticsData.last.volunteeredListing == null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 10,
                ),
              )
            else if (statesController
                    .statisticsData.last.volunteeredListing?.isEmpty ??
                true)
              const Expanded(
                child: Center(
                  child: NoPoliticianExist(
                    title: "No data found",
                    subTitle: "You are not volunteering to anyone yet",
                  ),
                ),
              )
            else if (statesController
                    .statisticsData.last.volunteeredListing?.isNotEmpty ??
                false)
              Expanded(
                child: ListView.builder(
                    itemCount: statesController
                            .statisticsData.last.volunteeredListing?.length ??
                        0,
                    physics: const BouncingScrollPhysics(),
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0.h),
                        child: UsersListItemWidget(
                          title: statesController.statisticsData.last
                              .volunteeredListing?[index].page?.displayName,
                          subTitle: statesController.statisticsData.last
                              .volunteeredListing?[index].page?.pageableType,
                          onPressed: () {
                            statesController.selectedVolunteered =
                                statesController.statisticsData.last
                                    .volunteeredListing?[index];
                            Get.toNamed(routeVolunteerInfo,
                                arguments: [true, null]);
                          },
                          showArrowForward: true,
                        ),
                      );
                    }),
              ),
          ],
        ),
      );
    });
  }
}
