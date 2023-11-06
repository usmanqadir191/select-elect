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

class ProfileStateVolunteer extends StatelessWidget {
  const ProfileStateVolunteer({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StatesController>(builder: (statesController) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            WidgetSpacer(
              height: 8.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "${statesController.statisticsData.last.volunteersCount} ${AppTexts.volunteers}",
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 18.h,
            ),
            if (statesController.statisticsData.last.volunteersListing == null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 8,
                ),
              )
            else if (statesController
                    .statisticsData.last.volunteersListing?.isEmpty ??
                true)
              const Expanded(
                child: Align(
                    alignment: Alignment.center,
                    child: NoPoliticianExist(
                      title: "No data found",
                      subTitle:
                          "You don't have volunteers yet, Make sure your profile is completed as it affects your reach",
                    )),
              )
            else
              Expanded(
                child: ListView.builder(
                  controller: statesController.volunteersScrollController,
                  itemCount: statesController
                          .statisticsData.last.volunteersListing?.length ??
                      0,
                  shrinkWrap: false,
                  physics: const ClampingScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 24.h),
                      child: UsersListItemWidget(
                        imagePath: statesController.statisticsData.last
                            .volunteersListing?[index].userGlobal?.profileImage,
                        title: (statesController
                                    .statisticsData
                                    .last
                                    .volunteersListing?[index]
                                    .userGlobal
                                    ?.firstName ??
                                "") +
                            (" ${statesController.statisticsData.last.volunteersListing?[index].userGlobal?.lastName ?? ""}"),
                        subTitle: statesController
                                .statisticsData
                                .last
                                .volunteersListing?[index]
                                .userGlobal
                                ?.address ??
                            "",
                        isFollowed: index % 2 == 0 ? false : true,
                        onPressed: () {
                          statesController.selectedVolunteer = statesController
                              .statisticsData.last.volunteersListing?[index];
                          Get.toNamed(routeVolunteerInfo, arguments: [
                            false,
                            statesController
                                .statisticsData
                                .last
                                .volunteersListing?[index]
                                .globalVolunteerModel
                                ?.status
                          ]);
                        },
                        onFollowTap: () {},
                        showArrowForward: true,
                      ),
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
