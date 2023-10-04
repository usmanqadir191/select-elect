import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/utils/extra_function.dart';

///following organizations listing
///
class FollowingVendorsListing extends StatelessWidget {
  const FollowingVendorsListing({Key? key}) : super(key: key);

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
              child: vendorController.followingVendors == null
                  ? const ListViewShimmer(
                      totalItems: 8,
                    )
                  : (vendorController.followingVendors?.isEmpty ?? true)
                      ?

                      ///no politician
                      ///found widget
                      const Align(
                          alignment: Alignment.center,
                          child: NoPoliticianExist(
                            title: AppTexts.notFound,
                            subTitle: AppTexts.goToDiscoverToFollowOrganization,
                          ))
                      : ListView.builder(
                          controller:
                              vendorController.followingVendorsScrollController,
                          itemCount:
                              vendorController.followingVendors?.length ?? 0,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          itemBuilder: (context, index) {
                            return Container(
                              margin: EdgeInsets.only(bottom: 12.h),
                              child: CommonDiscoverCard(
                                  isPolitician: true,
                                  partyName: vendorController
                                              .followingVendors?[index]
                                              .followablePage
                                              ?.partyAffiliationId !=
                                          null
                                      ? Get.find<AppConfigController>()
                                          .getPartyNameFromId(vendorController
                                              .followingVendors?[index]
                                              .followablePage
                                              ?.partyAffiliationId)
                                      : null,
                                  name: vendorController
                                          .followingVendors?[index]
                                          .followablePage
                                          ?.displayName ??
                                      "",
                                  isFollowed: 1,
                                  followers: vendorController
                                          .followingVendors?[index]
                                          .followablePage
                                          ?.followersCount
                                          ?.toString() ??
                                      "0",
                                  imageUrl: vendorController
                                          .followingVendors?[index]
                                          .followablePage
                                          ?.profileImage ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(vendorController.followingVendors![index].followablePage!.displayName!),
                                  about: vendorController.followingVendors?[index].followablePage?.about,
                                  onTap: () {
                                    vendorController
                                        .getVendorOrBusinessDetailRequest(
                                            vendorController
                                                .followingVendors![index]
                                                .followablePage!
                                                .pageableId!,
                                            isPrivate: false);
                                    Get.toNamed(routeViewVendor,
                                        arguments: false);
                                  },
                                  followOnTap: () {
                                    vendorController.unfollowButtonOnTap(
                                        id: vendorController
                                            .followingVendors![index]
                                            .followablePage!
                                            .id!);
                                  }),
                            );
                          }),
            ),
            WidgetSpacer(
              height: 20.h,
            ),
          ],
        ),
      );
    });
  }
}
