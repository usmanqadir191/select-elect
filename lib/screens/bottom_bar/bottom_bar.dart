import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/dashboard_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/helpers/fcm_config.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/discover/discover_screen.dart';
import 'package:select_elect/screens/home/home_find_ballot/home_find_ballot.dart';
import 'package:select_elect/screens/home/home_newsfeed/create_post_screen.dart';
import 'package:select_elect/screens/home/home_newsfeed/home_news_feed.dart';
import 'package:select_elect/screens/user_profile/profile_screen.dart';
import 'package:select_elect/utils/util.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({Key? key}) : super(key: key);

  @override
  BottomNavBarState createState() => BottomNavBarState();
}

class BottomNavBarState extends State<BottomNavBar> {
  final List<Widget> buildScreens = [
    const HomeNewsFeed(),
    const HomeFindBallot(),
    const CreatePostScreen(),
    const DiscoverScreen(),
    const ProfileScreen(),
  ];
  List<String> listOfIconsFilled = [
    AppAssets.homeFilled,
    AppAssets.ballotFilled,
    AppAssets.addFilled,
    AppAssets.exploreFilled,
    AppAssets.profileFilled,
  ];

  List<String> listOfIconsBorder = [
    AppAssets.homeBorder,
    AppAssets.ballotBorder,
    AppAssets.addBorder,
    AppAssets.exploreBorder,
    AppAssets.profileBorder,
  ];

  ///init state
  ///

  @override
  void initState() {
    checkNotification();
    super.initState();
  }

  checkNotification() async {
    if (Get.find<AppConfigController>().foregroundNotificationListenerCalled.isFalse) {
      onFgNotification(context);
      log("checkNotification");
      Get.find<AppConfigController>().updateForegroundNotificationListenerCalled(true);
      await handleInitialFcmMessage(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DashboardController>(builder: (dashboardController) {
      return PopScope(
        onPopInvoked: (value) async {
          if (dashboardController.currentIndex.value != 0) {
            dashboardController.updateCurrentIndex(0);
          } else {
            Util.closeAppDialog();
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          resizeToAvoidBottomInset: false,
          body: IndexedStack(
            index: dashboardController.currentIndex.value,
            children: buildScreens,
          ),
          bottomNavigationBar: Container(
            //  height: ((GetPlatform.isIOS ? 62.h : 58.h) + MediaQuery.of(context).padding.bottom),
            width: Get.width,

            padding:
                EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom + 16.h, top: 8.h),
            decoration: BoxDecoration(color: AppColors.background, boxShadow: [
              BoxShadow(
                color: AppColors.primary700.withOpacity(0.16),
                blurRadius: 24,
                spreadRadius: 0,
                offset: const Offset(0, -8),
              )
            ]),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  //  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Expanded(
                      flex: 2,
                      child: InkWell(
                        onTap: () {
                          if (dashboardController.currentIndex.value == 0) {
                            Get.find<HomeController>().newsFeedScrollController.animateTo(0.0,
                                duration: Duration(
                                    milliseconds:
                                        ((Get.find<HomeController>().newsFeedListing?.length ?? 0) *
                                            15)),
                                curve: Curves.easeInOut);
                          }
                          dashboardController.updateCurrentIndex(0);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              0 == dashboardController.currentIndex.value
                                  ? listOfIconsFilled[0]
                                  : listOfIconsBorder[0],
                              width: 24.w,
                              height: 24.w,
                            ),
                            WidgetSpacer(
                              height: 6.h,
                            ),
                            Text(
                              AppTexts.home,
                              style: AppTextStyle.captionRegular.copyWith(
                                fontSize: 10.sp,
                                color: 0 == dashboardController.currentIndex.value
                                    ? AppColors.generalPrimary
                                    : AppColors.generalSecondary,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: GestureDetector(
                        onTap: () {
                          dashboardController.updateCurrentIndex(1);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              1 == dashboardController.currentIndex.value
                                  ? listOfIconsFilled[1]
                                  : listOfIconsBorder[1],
                              width: 24.w,
                              height: 24.w,
                            ),
                            WidgetSpacer(
                              height: 6.h,
                            ),
                            Text(
                              AppTexts.ballot,
                              style: AppTextStyle.captionRegular.copyWith(
                                fontSize: 10.sp,
                                color: 1 == dashboardController.currentIndex.value
                                    ? AppColors.generalPrimary
                                    : AppColors.generalSecondary,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: InkWell(
                        onTap: () {
                          dashboardController.updateCurrentIndex(0);
                          Util().createPostOrPoll(Get.find<UserController>().userModel.value.id!,
                              PageTypeEnums.User, TimelineTypeEnums.UserTimeline);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              2 == dashboardController.currentIndex.value
                                  ? listOfIconsFilled[2]
                                  : listOfIconsBorder[2],
                              width: 24.w,
                              height: 24.w,
                            ),
                            WidgetSpacer(
                              height: 6.h,
                            ),
                            Text(
                              AppTexts.create,
                              style: AppTextStyle.captionRegular.copyWith(
                                fontSize: 10.sp,
                                color: 2 == dashboardController.currentIndex.value
                                    ? AppColors.generalPrimary
                                    : AppColors.generalSecondary,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: InkWell(
                        onTap: () {
                          if (Get.isRegistered<DiscoverSearchController>()) {
                            Get.find<DiscoverSearchController>().isGeneralSearch.value = false;
                          }
                          dashboardController.updateCurrentIndex(3);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              3 == dashboardController.currentIndex.value
                                  ? listOfIconsFilled[3]
                                  : listOfIconsBorder[3],
                              width: 24.w,
                              height: 24.w,
                            ),
                            WidgetSpacer(
                              height: 6.h,
                            ),
                            Text(
                              AppTexts.discover,
                              style: AppTextStyle.captionRegular.copyWith(
                                fontSize: 10.sp,
                                color: 3 == dashboardController.currentIndex.value
                                    ? AppColors.generalPrimary
                                    : AppColors.generalSecondary,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: InkWell(
                        onTap: () {
                          dashboardController.updateCurrentIndex(4);
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              4 == dashboardController.currentIndex.value
                                  ? listOfIconsFilled[4]
                                  : listOfIconsBorder[4],
                              width: 24.w,
                              height: 24.w,
                            ),
                            WidgetSpacer(
                              height: 6.h,
                            ),
                            Text(
                              AppTexts.profile,
                              style: AppTextStyle.captionRegular.copyWith(
                                fontSize: 10.sp,
                                color: 2 == dashboardController.currentIndex.value
                                    ? AppColors.generalPrimary
                                    : AppColors.generalSecondary,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            // ListView.builder(
            //   reverse: false,
            //   itemCount: 5,
            //   physics: const NeverScrollableScrollPhysics(),
            //   scrollDirection: Axis.horizontal,
            //   itemBuilder: (context, index) => InkWell(
            //     onTap: () {
            //       if (index == 2) {
            //         dashboardController.updateCurrentIndex(0);
            //         Get.toNamed(routeCreatePost);
            //       } else {
            //         dashboardController.updateCurrentIndex(index);
            //       }
            //     },
            //     splashColor: Colors.transparent,
            //     highlightColor: Colors.transparent,
            //     child: Row(
            //       mainAxisAlignment: MainAxisAlignment.spaceAround,
            //       children: [
            //         SvgPicture.asset(
            //           index == dashboardController.currentIndex.value
            //               ? listOfIconsFilled[index]
            //               : listOfIconsBorder[index],
            //           width: 24.w,
            //           height: 24.w,
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
          ),
        ),
      );
    });
  }
}
