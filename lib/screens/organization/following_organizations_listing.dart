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
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: const ListViewShimmer(
                        totalItems: 8,
                      ),
                    )
                  : (partyController.followingOrganizations?.isEmpty ?? true)
                      ?

                      ///no politician
                      ///found widget
                      const Align(
                          alignment: Alignment.center,
                          child: NoDataFound(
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
                                      .checkForPartyAffiliationName(partyController
                                          .followingOrganizations![index]),
                                  name: partyController
                                          .followingOrganizations?[index]
                                          .page
                                          ?.displayName ??
                                      "",
                                  isFollowed:
                                      partyController.followingOrganizations?[index].isFollowed == true
                                          ? 1
                                          : 0,
                                  followers: partyController
                                          .followingOrganizations?[index]
                                          .followersCount
                                          ?.toString() ??
                                      "0",
                                  imageUrl: partyController
                                          .followingOrganizations?[index]
                                          .page
                                          ?.profileImage ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(partyController.followingOrganizations![index].page!.displayName!),
                                  about: partyController.followingOrganizations?[index].page?.about,
                                  onTap: () {
                                    partyController.partyDetail = null;
                                    partyController
                                        .getOrganizationDetailRequest(
                                            partyController
                                                .followingOrganizations![index]
                                                .page!
                                                .pageableId!,
                                            isPrivate: false);
                                    partyController.isPublic.value = true;
                                    partyController.update();
                                    Get.toNamed(routeViewPartyScreen,
                                        arguments: false);
                                  },
                                  followOnTap: () {
                                    UserGlobal user = partyController
                                        .followingOrganizations![index];
                                    user.page = partyController
                                        .followingOrganizations![index].page!;
                                    followUnFollowDataController
                                        .followUnFollowOnTap(
                                            user,
                                            FollowablePlaces
                                                .organizationDetails,
                                            pageType:
                                                PageTypeEnums.Organization,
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
