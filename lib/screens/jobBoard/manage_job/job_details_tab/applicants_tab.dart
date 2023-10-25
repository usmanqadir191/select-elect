import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/filter_chip/common_filter_chip.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';
import 'package:select_elect/utils/extra_function.dart';

class ApplicantsTab extends StatelessWidget {
  const ApplicantsTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WidgetSpacer(
            height: 12.h,
          ),
          SizedBox(
            height: 25.h,
            child: ListView.builder(
              itemCount: applicantsFilter.length,
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return Builder(builder: (context) {
                  return Container(
                    margin: EdgeInsets.only(right: 4.w),
                    child: CommonFilterChip(
                      text: applicantsFilter[index],
                      bgColor:
                          // notificationCon.selectedNotificationFilter.value.isEmpty
                          //     ?
                          AppColors.white,
                      // : AppColors.primary,
                      textColor: AppColors.generalPrimary,
                      // textColor: notificationCon.selectedNotificationFilter.value.isEmpty
                      //     ? AppColors.generalPrimary
                      //     : AppColors.white,
                    ),
                  );
                });
              },
            ),
          ),
          WidgetSpacer(
            height: 24.h,
          ),
          Expanded(
            child: ListView.builder(
              itemCount: 5,
              shrinkWrap: true,
              physics: const ScrollPhysics(),
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    Get.toNamed(routeApplicantInfo);
                  },
                  child: Container(
                    padding: EdgeInsets.only(bottom: 12.h),
                    child: const UsersListItemWidget(
                      title: "User Name",
                      showArrowForward: true,
                      subTitle: "Pending · 23m",
                      imagePath: "",
                    ),
                  ),
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
