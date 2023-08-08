import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/politicians_listing_item.dart';

class VendorListing extends StatelessWidget {
  const VendorListing({super.key});

  @override
  Widget build(BuildContext context) {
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
            child: ListView.builder(
                itemCount: 2,
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemBuilder: (context, index) {
                  return PoliticiansListingItem(
                    imagePath: '',
                    title: "New Vendor",
                    onPressed: () {
                      Get.toNamed(routeViewVendor, arguments: true);
                    },
                    subTitle: "Pending Approval",
                    isVerified: index == 1 ? true : false,
                    isPending: index == 0 ? true : false,
                  );
                }),
          ),

          ///no politician
          ///found widget
          // const Expanded(
          //     child: Align(
          //         alignment: Alignment.center,
          //         child: NoPoliticianExist(
          //           title: AppTexts.noPartyFound,
          //           subTitle: AppTexts.addParty,
          //         ))),
        ],
      ),
    );
  }
}
