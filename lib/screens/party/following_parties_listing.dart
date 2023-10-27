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

///following parties listing
///
class FollowingPartiesListing extends StatelessWidget {
  const FollowingPartiesListing({Key? key}) : super(key: key);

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
              child: partyController.followingParties == null
                  ? const ListViewShimmer(
                      totalItems: 8,
                    )
                  : partyController.followingParties!.isEmpty
                      ?

                      ///no politician
                      ///found widget
                      const Align(
                          alignment: Alignment.center,
                          child: NoPoliticianExist(
                            title: AppTexts.notFound,
                            subTitle: AppTexts.goToDiscoverToFollowParties,
                          ))
                      : ListView.builder(
                          controller:
                              partyController.followingPartiesScrollController,
                          itemCount:
                              partyController.followingParties?.length ?? 0,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          itemBuilder: (context, index) {
                            return Container(
                              margin: EdgeInsets.only(bottom: 12.h),
                              child: CommonDiscoverCard(
                                  isPolitician: true,
                                  partyName: partyController
                                              .followingParties?[index]
                                              .followablePage
                                              ?.partyAffiliationId !=
                                          null
                                      ? Get.find<AppConfigController>().getPartyNameFromId(partyController
                                          .followingParties?[index]
                                          .followablePage
                                          ?.partyAffiliationId)
                                      : null,
                                  name: partyController.followingParties?[index]
                                          .followablePage?.displayName ??
                                      "",
                                  isFollowed: 1,
                                  followers: partyController
                                          .followingParties?[index]
                                          .followablePage
                                          ?.followersCount
                                          ?.toString() ??
                                      "0",
                                  imageUrl: partyController
                                          .followingParties?[index]
                                          .followablePage
                                          ?.profileImage ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(partyController.followingParties![index].followablePage!.displayName!),
                                  about: partyController.followingParties?[index].followablePage?.about,
                                  onTap: () {
                                    partyController.partyDetail = null;
                                    partyController.isPublic.value = true;
                                    partyController.getPartyDetailRequest(
                                        partyController.followingParties![index]
                                            .followablePage!.pageableId!,
                                        isPrivate: false);
                                    Get.toNamed(routeViewPartyScreen,
                                        arguments: false);
                                  },
                                  followOnTap: () {
                                    partyController.unfollowButtonOnTap(
                                        id: partyController
                                            .followingParties![index]
                                            .followablePage!
                                            .id);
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
