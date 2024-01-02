import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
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
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: const ListViewShimmer(
                        totalItems: 8,
                      ),
                    )
                  : (vendorController.followingVendors?.isEmpty ?? true)
                      ?

                      ///no politician
                      ///found widget
                      const Align(
                          alignment: Alignment.center,
                          child: NoDataFound(
                            title: AppTexts.notFound,
                            subTitle: AppTexts.goToDiscoverToFollowVendor,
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
                                  partyName: vendorController.checkForPartyAffiliationName(
                                      vendorController
                                          .followingVendors![index]),
                                  name: vendorController
                                          .followingVendors?[index]
                                          .page
                                          ?.displayName ??
                                      "",
                                  isFollowed: vendorController.followingVendors?[index].isFollowed == true
                                      ? 1
                                      : 0,
                                  followers: vendorController
                                          .followingVendors?[index]
                                          .followersCount
                                          ?.toString() ??
                                      "0",
                                  imageUrl: vendorController.followingVendors?[index].profileImage ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(
                                      vendorController.followingVendors![index].page!.displayName!),
                                  about: vendorController.followingVendors?[index].page?.about,
                                  onTap: () {
                                    vendorController
                                        .getVendorOrBusinessDetailRequest(
                                            vendorController
                                                .followingVendors![index]
                                                .page!
                                                .pageableId!,
                                            isPrivate: false);
                                    Get.toNamed(routeViewVendor,
                                        arguments: false);
                                  },
                                  followOnTap: () {
                                    UserGlobal user = vendorController
                                        .followingVendors![index];
                                    user.page = vendorController
                                        .followingVendors![index].page;
                                    followUnFollowDataController
                                        .followUnFollowOnTap(user,
                                            FollowablePlaces.businessDetails,
                                            pageType: PageTypeEnums.Business,
                                            isGeneralSearch: false);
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
