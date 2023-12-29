import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/common_drawer_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class BusinessDrawer extends StatelessWidget {
  const BusinessDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
        color: AppColors.white,
        padding: EdgeInsets.zero,
        position: PopupMenuPosition.under,
        constraints: BoxConstraints.expand(width: Get.width, height: 240),
        offset: Offset.zero,
        elevation: 10,
        icon: SvgPicture.asset(AppAssets.gridSvg),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadius8)),
        itemBuilder: (context) {
          return [
            PopupMenuItem<int>(
                value: 1,
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          CommonDrawerWidget(
                              heading: AppTexts.products,
                              iconSvg: AppAssets.productSvg,
                              onTap: () {
                                Get.toNamed(routerProductList)?.then((value) {
                                  Navigator.pop(context);
                                });
                              }),
                          SizedBox(
                            width: 30.w,
                          ),
                          // CommonDrawerWidget(
                          //     heading: AppTexts.customers,
                          //     iconSvg: AppAssets.customerSvg,
                          //     onTap: () {}),
                          // SizedBox(
                          //   width: 30.w,
                          // ),
                          CommonDrawerWidget(
                              heading: AppTexts.orders,
                              iconSvg: AppAssets.orderSvg,
                              onTap: () {
                                Get.toNamed(routeOrderListing, arguments: true)!.then((value) {
                                  Navigator.of(context).pop();
                                });
                              }),
                          SizedBox(
                            width: 30.w,
                          ),
                          CommonDrawerWidget(
                              heading: AppTexts.event,
                              iconSvg: AppAssets.eventSvg,
                              onTap: () {
                                Get.back();
                                Get.find<AppConfigController>().getAllCategoryApi();
                                Get.put(EventController());
                                Get.find<EventController>().userId = Get.find<VendorController>()
                                    .vendorOrBusinessDetail!
                                    .page!
                                    .user!
                                    .id!;
                                Get.find<EventController>().getEventsListingRequest(
                                    Get.find<EventController>().userId!,
                                    updatePage: false,
                                    isPublic: 0);
                                Get.find<EventController>().goToEvents(
                                    Get.find<EventController>().userId!,
                                    isPage: true,
                                    isPublic: Get.find<VendorController>()
                                                .vendorOrBusinessDetail!
                                                .page
                                                ?.createdBy !=
                                            Get.find<UserController>().userModel.value.id
                                        ? 1
                                        : 0);
                              }),
                        ],
                      ),
                    ),
                    WidgetSpacer(
                      height: 32.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // CommonDrawerWidget(
                          //     heading: AppTexts.invoice,
                          //     iconSvg: AppAssets.invoiceSvg,
                          //     onTap: () {}),
                          // SizedBox(
                          //   width: 30.w,
                          // ),
                          // CommonDrawerWidget(
                          //     heading: AppTexts.ads, iconSvg: AppAssets.adSvg, onTap: () {}),

                          CommonDrawerWidget(
                              heading: AppTexts.editProfile,
                              iconSvg: AppAssets.editProfileSvg,
                              onTap: () {
                                Get.toNamed(routeEditVendorProfile)!.then((value) {
                                  Navigator.of(context).pop();
                                });
                              }),

                          SizedBox(
                            width: 30.w,
                          ),
                          const Expanded(child: SizedBox()),
                          SizedBox(
                            width: 30.w,
                          ),
                          const Expanded(child: SizedBox()),
                        ],
                      ),
                    ),
                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 16.w),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //     children: [
                    //       CommonDrawerWidget(
                    //           heading: AppTexts.editProfile,
                    //           iconSvg: AppAssets.editProfileSvg,
                    //           onTap: () {
                    //             Get.toNamed(routeEditPoliticianProfile);
                    //           }),
                    //       WidgetSpacer(
                    //         width: 30.w,
                    //       ),
                    //       const Expanded(child: SizedBox()),
                    //       WidgetSpacer(
                    //         width: 30.w,
                    //       ),
                    //       const Expanded(child: SizedBox()),
                    //     ],
                    //   ),
                    // ),
                  ],
                )),
          ];
        },
        onSelected: (value) {});
  }
}
