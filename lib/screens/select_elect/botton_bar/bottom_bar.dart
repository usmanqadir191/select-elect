import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/dashboard_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/select_elect/home/home.dart';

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
    Container(),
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
            height: Platform.isIOS ? 82.h : 54.h,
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
                      width: 71.sp,
                      child: SvgPicture.asset(
                        index == dashboardController.currentIndex.value
                            ? listOfIconsFilled[index]
                            : listOfIconsBorder[index],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  List<String> listOfIconsFilled = [
    AssetNames.homeFilled,
    AssetNames.bellFilled,
    AssetNames.addFilled,
    AssetNames.exploreFilled,
    AssetNames.profileFilled,
  ];

  List<String> listOfIconsBorder = [
    AssetNames.homeBorder,
    AssetNames.bellBorder,
    AssetNames.addBorder,
    AssetNames.exploreBorder,
    AssetNames.profileBorder,
  ];
}
