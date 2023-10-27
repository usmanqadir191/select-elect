import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/utils/extra_function.dart';

///following organizations listing
///
class FollowingOrganizationsListing extends StatelessWidget {
  const FollowingOrganizationsListing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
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
              child: partyController.followingOrganizations == null
                  ? const ListViewShimmer(
                      totalItems: 8,
                    )
                  : (partyController.followingOrganizations?.isEmpty ?? true)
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
                              partyController.followingOrgScrollController,
                          itemCount:
                              partyController.followingOrganizations?.length ??
                                  0,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          itemBuilder: (context, index) {
                            return Container(
                              margin: EdgeInsets.only(bottom: 12.h),
                              child: CommonDiscoverCard(
                                  isPolitician: true,
                                  partyName: partyController
                                              .followingOrganizations?[index]
                                              .followablePage
                                              ?.partyAffiliationId !=
                                          null
                                      ? Get.find<AppConfigController>()
                                          .getPartyNameFromId(partyController
                                              .followingOrganizations?[index]
                                              .followablePage
                                              ?.partyAffiliationId)
                                      : null,
                                  name: partyController
                                          .followingOrganizations?[index]
                                          .followablePage
                                          ?.displayName ??
                                      "",
                                  isFollowed: 1,
                                  followers: partyController
                                          .followingOrganizations?[index]
                                          .followablePage
                                          ?.followersCount
                                          ?.toString() ??
                                      "0",
                                  imageUrl: partyController
                                          .followingOrganizations?[index]
                                          .followablePage
                                          ?.profileImage ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(partyController.followingOrganizations![index].followablePage!.displayName!),
                                  about: partyController.followingOrganizations?[index].followablePage?.about,
                                  onTap: () {
                                    partyController.partyDetail = null;
                                    partyController
                                        .getOrganizationDetailRequest(
                                            partyController
                                                .followingOrganizations![index]
                                                .followablePage!
                                                .pageableId!,
                                            isPrivate: false);
                                    partyController.isPublic.value = true;
                                    partyController.update();
                                    Get.toNamed(routeViewPartyScreen,
                                        arguments: false);
                                  },
                                  followOnTap: () {
                                    partyController.unfollowButtonOnTap(
                                        id: partyController
                                            .followingOrganizations![index]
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
