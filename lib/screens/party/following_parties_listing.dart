import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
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
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: const ListViewShimmer(
                        totalItems: 8,
                      ),
                    )
                  : partyController.followingParties!.isEmpty
                      ?

                      ///no politician
                      ///found widget
                      const Align(
                          alignment: Alignment.center,
                          child: NoDataFound(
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
                                  partyName: partyController.checkForPartyAffiliationName(
                                      partyController.followingParties![index]),
                                  name: partyController.followingParties?[index]
                                          .page?.displayName ??
                                      "",
                                  isFollowed: partyController.followingParties?[index].isFollowed == true
                                      ? 1
                                      : 0,
                                  followers: partyController
                                          .followingParties?[index]
                                          .followersCount
                                          ?.toString() ??
                                      "0",
                                  imageUrl: partyController
                                          .followingParties?[index]
                                          .page
                                          ?.profileImage ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(
                                      partyController.followingParties![index].page!.displayName!),
                                  about: partyController.followingParties?[index].page?.about,
                                  onTap: () {
                                    partyController.partyDetail = null;
                                    partyController.isPublic.value = true;
                                    partyController.getPartyDetailRequest(
                                        partyController.followingParties![index]
                                            .page!.pageableId!,
                                        isPrivate: false);
                                    Get.toNamed(routeViewPartyScreen,
                                        arguments: false);
                                  },
                                  followOnTap: () {
                                    UserGlobal user = partyController
                                        .followingParties![index];
                                    user.page = partyController
                                        .followingParties![index].page!;
                                    followUnFollowDataController
                                        .followUnFollowOnTap(
                                            user, FollowablePlaces.partyDetails,
                                            pageType:
                                                PageTypeEnums.Political_Party,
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
