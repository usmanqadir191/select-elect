import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/filter_chip/common_filter_chip.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/politicians_listing_item.dart';
import 'package:select_elect/utils/extra_function.dart';

class IssueScreen extends StatelessWidget {
  const IssueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<IssuesController>(builder: (issueController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
          title: AppTexts.issues,
          centerTitle: false,
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              // WidgetSpacer(
              //   height: 12.h,
              // ),
              // SizedBox(
              //   height: 30.h,
              //   child: ListView.builder(
              //     itemCount: filterIssues.length,
              //     shrinkWrap: true,
              //     scrollDirection: Axis.horizontal,
              //     physics: const BouncingScrollPhysics(),
              //     padding: EdgeInsets.only(left: 16.w, right: 16.w),
              //     itemBuilder: (context, index) {
              //       return Material(
              //         color: AppColors.white,
              //         borderRadius: BorderRadius.circular(5.r),
              //         child: InkWell(
              //           customBorder: RoundedRectangleBorder(
              //             borderRadius: BorderRadius.circular(40.r),
              //           ),
              //           onTap: () {
              //             issueController.updateSelectIssueFilter(index);
              //             // filter = bookingsFilter[index];
              //             // if (filter.isEmpty || filter == "All") {
              //             //   foundList = bookingController.bookingListing;
              //             // } else {
              //             //   foundList = bookingController.bookingListing.where((booking) => booking.statusName!.toLowerCase().contains(filter.toLowerCase())).toList();
              //             // }
              //           },
              //           child: Container(
              //             margin: EdgeInsets.only(right: 8.h),
              //             child: CommonFilterChip(
              //               text: filterIssues[index],
              //               bgColor: issueController.selectIssueFilter.value == index
              //                   ? AppColors.primary
              //                   : AppColors.white,
              //               textColor: issueController.selectIssueFilter.value == index
              //                   ? AppColors.white
              //                   : AppColors.generalPrimary,
              //             ),
              //           ),
              //         ),
              //       );
              //     },
              //   ),
              // ),
              // WidgetSpacer(
              //   height: 12.h,
              // ),
              Padding(
                padding: EdgeInsets.only(bottom: 12.h),
                child: ListView.builder(
                    itemCount: 2,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return PoliticiansListingItem(
                        imagePath: '',
                        title: "Healthcare",
                        isImage: false,
                        onPressed: () {
                          Get.toNamed(routeViewIssue);
                        },
                        subTitle: "City, County, State",
                        isVerified: false,
                        isPending: index == 0 ? true : false,
                      );
                    }),
              )
            ],
          ),
        ),
      );
    });
  }
}
