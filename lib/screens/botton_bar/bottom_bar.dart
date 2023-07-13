import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/dashboard_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/home/home.dart';
import 'package:select_elect/screens/user_profile/profile_screen.dart';
import 'package:select_elect/screens/user_profile/user_profile.dart';
import 'package:select_elect/utils/util.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({Key? key}) : super(key: key);

  @override
  _BottomNavBarState createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  final List<Widget> buildScreens = [
    const HomeScreen(),
    Container(),
    Container(),
    Container(),
    const ProfileScreen(),
  ];
  List<String> listOfIconsFilled = [
    AppAssets.homeFilled,
    AppAssets.bellFilled,
    AppAssets.addFilled,
    AppAssets.exploreFilled,
    AppAssets.profileFilled,
  ];

  List<String> listOfIconsBorder = [
    AppAssets.homeBorder,
    AppAssets.bellBorder,
    AppAssets.addBorder,
    AppAssets.exploreBorder,
    AppAssets.profileBorder,
  ];

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(builder: (dashboardController) {
      return WillPopScope(
        onWillPop: () async {
          if (dashboardController.currentIndex.value != 0) {
            dashboardController.updateCurrentIndex(0);
            return false;
          } else {
            return true;
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: IndexedStack(
            index: dashboardController.currentIndex.value,
            children: buildScreens,
          ),
          bottomNavigationBar: Container(
            height: ((GetPlatform.isIOS ? 50.h : 54.h) +
                MediaQuery.of(context).padding.bottom),
            width: double.infinity,
            padding: EdgeInsets.only(bottom: Platform.isIOS ? 30.h : 0.h),
            decoration: BoxDecoration(color: AppColors.background, boxShadow: [
              BoxShadow(
                color: AppColors.primary700.withOpacity(0.16),
                blurRadius: 24,
                spreadRadius: 0,
                offset: const Offset(0, -8),
              )
            ]),
            child: ListView.builder(
              reverse: false,
              itemCount: 5,
              physics: const NeverScrollableScrollPhysics(),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => InkWell(
                onTap: () {
                  if (index == 2) {
                    // Get.toNamed(routeAddPostMPScreen,
                    // );
                    dashboardController.updateCurrentIndex(0);
                  } else {
                    dashboardController.updateCurrentIndex(index);
                  }
                },
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    SizedBox(
                      width: 78.w,
                      child: SvgPicture.asset(
                        index == dashboardController.currentIndex.value
                            ? listOfIconsFilled[index]
                            : listOfIconsBorder[index],
                        width: 20.w,
                        height: 20.w,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          // floatingActionButton: dashboardController.currentIndex.value == 4
          //     ? Row(
          //         mainAxisAlignment: MainAxisAlignment.end,
          //         children: [
          //           CommonIconButton(
          //             onTap: () {
          //               Util.createPostCampaignOrPageBottomSheet(context);
          //             },
          //             svg: AppAssets.add,
          //             height: 60.h,
          //             width: 60.h,
          //             showBorder: false,
          //             boxShape: BoxShape.circle,
          //             fillColor: AppColors.primary,
          //             iconColor: AppColors.white,
          //           ),
          //         ],
          //       )
          //     : null,
        ),
      );
    });
  }
}
