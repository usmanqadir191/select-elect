import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/utils/extra_function.dart';

///politicians listing
///
class FollowingPoliticiansListing extends StatelessWidget {
  const FollowingPoliticiansListing({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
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
              child: politicianController.followingPoliticians == null
                  ? const ListViewShimmer(
                      totalItems: 8,
                    )
                  : politicianController.followingPoliticians!.isEmpty
                      ?

                      ///no politician
                      ///found widget
                      const Align(
                          alignment: Alignment.center,
                          child: NoPoliticianExist(
                            title: "No data found",
                            subTitle:
                                "You are not following to any politicians yet, Please go to discover section and follow the politicians you like",
                          ))
                      : ListView.builder(
                          controller: politicianController
                              .followingPoliticiansScrollController,
                          itemCount: politicianController
                                  .followingPoliticians?.length ??
                              0,
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          itemBuilder: (context, index) {
                            return Container(
                              margin: EdgeInsets.only(bottom: 12.h),
                              child: CommonDiscoverCard(
                                  isPolitician: true,
                                  partyName: politicianController
                                                  .followingPoliticians?[index]
                                                  .page
                                                  ?.partyAffiliationId !=
                                              null &&
                                          politicianController
                                                  .followingPoliticians?[index]
                                                  .page
                                                  ?.partyAffiliationId
                                                  ?.toString() !=
                                              "0"
                                      ? Get.find<AppConfigController>()
                                          .getPartyNameFromId(
                                              politicianController
                                                  .followingPoliticians?[index]
                                                  .page
                                                  ?.partyAffiliationId)
                                      : null,
                                  name: politicianController
                                          .followingPoliticians?[index]
                                          .page
                                          ?.displayName ??
                                      "",
                                  isFollowed: 1,
                                  followers:
                                      politicianController.followingPoliticians?[index].followersCount?.toString() ?? "0",
                                  imageUrl: politicianController.followingPoliticians?[index].profileImage ?? "",
                                  errorImage: splitFullNameToFirstAndLastName(politicianController.followingPoliticians![index].page!.displayName!),
                                  about: politicianController.followingPoliticians?[index].page?.about,
                                  onTap: () {
                                    politicianController.politicianDetail =
                                        null;
                                    politicianController
                                        .clearLocaleExperiencesFormsAndListing();
                                    politicianController
                                        .getPoliticianDetailRequest(
                                            politicianController
                                                .followingPoliticians![index]
                                                .page!
                                                .pageableId!,
                                            isPrivate: false);
                                    Get.toNamed(routeHomePoliticianProfile,
                                        arguments: false);
                                  },
                                  followOnTap: () {
                                    UserGlobal user = politicianController
                                        .followingPoliticians![index]
                                        .page!
                                        .user!;
                                    user.page = politicianController
                                        .followingPoliticians![index].page!;
                                    followUnFollowDataController
                                        .followUnFollowOnTap(user,
                                            FollowablePlaces.politicianDetail,
                                            pageType: PageTypeEnums.Politician,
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
