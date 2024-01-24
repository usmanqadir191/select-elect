import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class AssociatedPoliticiansListing extends StatelessWidget {
  const AssociatedPoliticiansListing({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(builder: (discoverSearchController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          centerTitle: false,
          title: AppTexts.associatedPolitician,
          elevation: 4,
        ),
        body: Column(
          children: [
            WidgetSpacer(
              height: 16.h,
            ),
            discoverSearchController.suggestedPoliticiansListing == null
                ? const Expanded(
                    child: ListViewShimmer(
                    totalItems: 8,
                  ))
                : (discoverSearchController.suggestedPoliticiansListing?.isEmpty ?? true)
                    ? const Expanded(
                        child: Center(
                            child: NoDataFound(
                                title: AppTexts.noDataFound,
                                subTitle: AppTexts.noPoliticianFoundPleaseCompleteProfile)))
                    : Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: RefreshIndicator(
                            color: AppColors.primary,
                            onRefresh: () async {
                              await discoverSearchController.getSuggestedSeeAllListing(
                                  updatePage: false, pageType: PageTypeEnums.Politician.name);
                            },
                            child: ListView.builder(
                              controller:
                                  discoverSearchController.suggestedPoliticiansScrollController,
                              itemCount:
                                  discoverSearchController.suggestedPoliticiansListing?.length ?? 0,
                              // shrinkWrap: true,
                              physics: const BouncingScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: EdgeInsets.only(bottom: 12.h),
                                  child: CommonDiscoverCard(
                                    isPolitician: true,
                                    partyName: discoverSearchController
                                                    .suggestedPoliticiansListing?[index]
                                                    .page
                                                    ?.partyAffiliationId !=
                                                null &&
                                            discoverSearchController
                                                    .suggestedPoliticiansListing?[index]
                                                    .page
                                                    ?.partyAffiliationId !=
                                                "0"
                                        ? Get.find<AppConfigController>().getPartyNameFromId(
                                            discoverSearchController
                                                .suggestedPoliticiansListing![index]
                                                .page!
                                                .partyAffiliationId)
                                        : "",
                                    isFollowed: discoverSearchController
                                                .suggestedPoliticiansListing?[index]
                                                .page
                                                ?.user
                                                ?.isFollowed ==
                                            true
                                        ? 1
                                        : 0,
                                    name: discoverSearchController
                                            .suggestedPoliticiansListing?[index]
                                            .page
                                            ?.displayName ??
                                        "",
                                    followers:
                                        '${discoverSearchController.suggestedPoliticiansListing?[index].page?.user?.followersCount ?? 0}',
                                    imageUrl: discoverSearchController
                                            .suggestedPoliticiansListing?[index]
                                            .page
                                            ?.profileImage ??
                                        "",
                                    errorImage: splitFullNameToFirstAndLastName(
                                        discoverSearchController.suggestedPoliticiansListing?[index]
                                                .page?.displayName ??
                                            ""),
                                    about: discoverSearchController
                                        .suggestedPoliticiansListing?[index].page?.about,
                                    followOnTap: () {
                                      UserGlobal user = discoverSearchController
                                          .suggestedPoliticiansListing![index].page!.user!;
                                      user.page = discoverSearchController
                                          .suggestedPoliticiansListing![index].page;
                                      followUnFollowDataController.followUnFollowOnTap(
                                          user, FollowablePlaces.discoverSeeAll,
                                          pageType: PageTypeEnums.Politician,
                                          isGeneralSearch: false);
                                    },
                                    onTap: () {
                                      Get.put(PoliticianController(isPrivateView: false.obs));

                                      ///Todo :-- Page id is not available- navigation is not working
                                      if (Get.isRegistered<PoliticianController>()) {
                                        Get.find<PoliticianController>()
                                            .goToMyPoliticianDetailScreen(
                                                true,
                                                discoverSearchController
                                                    .suggestedPoliticiansListing![index]
                                                    .politicianDetails!
                                                    .id!);
                                      }
                                      // discoverSearchController
                                      //     .addListenerToSuggestedPoliticiansScrollController();
                                      // discoverSearchController.goToPoliticiansDetailsScreen(
                                      //     discoverSearchController
                                      //         .suggestedPoliticiansListing![index]
                                      //         .politicianDetails!
                                      //         .id!,
                                      //     discoverSearchController
                                      //         .suggestedPoliticiansListing![index].page!.id!,
                                      //     removeController: hideAppBar == true ? false : true);
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      )
          ],
        ),
      );
    });
  }
}
