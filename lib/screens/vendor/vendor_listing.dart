import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/screens/politicians/components/politicians_listing_item.dart';
import 'package:select_elect/utils/extra_function.dart';

class VendorListing extends StatelessWidget {
  const VendorListing({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 4.w,
        ),
        child: Column(
          children: [
            WidgetSpacer(
              height: 12.h,
            ),
            Expanded(
              child: vendorController.myVendors == null
                  ? const Center(
                      child: ListViewShimmer(
                      totalItems: 8,
                    ))
                  : vendorController.myVendors!.isEmpty
                      ? const NoPoliticianExist(
                          title: AppTexts.noVendorsFound,
                          subTitle: AppTexts.tapButtonToCreateVendors,
                        )
                      : ListView.builder(
                          controller:
                              vendorController.myVendorsScrollController,
                          itemCount: vendorController.myVendors!.length,
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          itemBuilder: (context, index) {
                            return PoliticiansListingItem(
                              imagePath: vendorController
                                      .myVendors?[index].page?.profileImage ??
                                  "",
                              title: vendorController.myVendors?[index].name,
                              isImage: true,
                              errorImage: splitFullNameToFirstAndLastName(
                                  vendorController.myVendors?[index].name ??
                                      ""),
                              onPressed: () {
                                vendorController.vendorOrBusinessDetail = null;
                                vendorController.currentVendorId?.value =
                                    vendorController.myVendors![index].id!;
                                vendorController.update();
                                vendorController
                                    .getVendorOrBusinessDetailRequest(
                                        vendorController.myVendors![index].id!);
                                Get.toNamed(routeViewVendor, arguments: true);
                              },
                              subTitle: vendorController
                                  .myVendors?[index].page?.address,
                              isVerified: vendorController
                                          .myVendors?[index].page?.isOfficial ==
                                      1
                                  ? true
                                  : false,
                              isPending: vendorController
                                          .myVendors?[index].page?.status ==
                                      'non_verified'
                                  ? true
                                  : false,
                            );
                          }),
            ),
          ],
        ),
      );
    });
  }
}
