import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/cart_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/business/following_vendors_listing.dart';
import 'package:select_elect/screens/business/business_listing.dart';
import 'package:select_elect/utils/extra_function.dart';

class BusinessScreen extends StatelessWidget {
  const BusinessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(builder: (cartController) {
      return GetBuilder<VendorController>(builder: (vendor) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              showBackButton: true,
              title: AppTexts.vendors,
              centerTitle: false,
              actions: [
                CommonIconButton(
                  onTap: () {
                    Get.toNamed(routeIntroVendor);
                  },
                  svg: AppAssets.add,
                  showBorder: false,
                  iconSize: 16,
                  iconColor: AppColors.generalPrimary,
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                ),
                CommonIconButton(
                  onTap: () {
                    Get.toNamed(routeBusinessSearch);
                  },
                  svg: AppAssets.search,
                  showBorder: false,
                  iconSize: 16,
                  iconColor: AppColors.generalPrimary,
                  padding: EdgeInsets.only(right: 16.w, left: 8.w),
                )
              ]),
          body: DefaultTabController(
            length: 2,
            child: Column(
              children: [
                commonTabBar(politiciansTab,
                    // controller: partyController.tabController,
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
                Expanded(
                  child: Container(
                    color: AppColors.background,
                    child: const TabBarView(
                      // controller: partyController.tabController,
                      children: [
                        FollowingVendorsListing(),
                        BusinessListing(),
                        // DiscoverMore(
                        //   type: PageTypeEnums.Vendor.name,
                        //   hideAppBar: true,
                        // ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      });
    });
  }
}
