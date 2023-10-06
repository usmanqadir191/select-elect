import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_followers.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_likes.dart';
import 'package:select_elect/utils/extra_function.dart';

class VendorStatTab extends StatelessWidget {
  const VendorStatTab({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            title: vendorController.vendorOrBusinessDetail?.page?.displayName ??
                "",
            centerTitle: false),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                children: [
                  commonTabBar(vendorTab,
                      controller: vendorController.tabController,
                      isScrollable: true,
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 8.h)),
                  Expanded(
                    child: TabBarView(
                      controller: vendorController.tabController,
                      children: const [
                        ProfileStateFollowers(),
                        ProfileStateLikes(),
                      ],
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      );
    });
  }
}
