import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class AssociatedPoliticiansListing extends StatelessWidget {
  const AssociatedPoliticiansListing({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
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
            partyController.associatedPoliticians == null
                ? const Expanded(
                    child: ListViewShimmer(
                    totalItems: 8,
                  ))
                : (partyController.associatedPoliticians?.isEmpty ?? true)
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
                              await partyController.getAssociatedPoliticiansListingRequest(
                                  partyController.partyDetail!.id!,
                                  updatePage: false);
                            },
                            child: ListView.builder(
                              controller: partyController.associatedPoliticiansScrollController,
                              itemCount: partyController.associatedPoliticians?.length ?? 0,
                              // shrinkWrap: true,
                              physics: const BouncingScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Container(
                                  margin: EdgeInsets.only(bottom: 12.h),
                                  child: CommonDiscoverCard(
                                    isPolitician: true,
                                    partyName: partyController.associatedPoliticians?[index]
                                                    .partyAffiliationId !=
                                                null &&
                                            partyController.associatedPoliticians?[index]
                                                    .partyAffiliationId !=
                                                "0"
                                        ? Get.find<AppConfigController>().getPartyNameFromId(
                                            partyController
                                                .associatedPoliticians![index].partyAffiliationId)
                                        : "",
                                    isFollowed: partyController
                                                .associatedPoliticians?[index].user?.isFollowed ==
                                            true
                                        ? 1
                                        : 0,
                                    name:
                                        partyController.associatedPoliticians?[index].displayName ??
                                            "",
                                    followers:
                                        '${partyController.associatedPoliticians?[index].user?.followersCount ?? 0}',
                                    imageUrl: partyController
                                            .associatedPoliticians?[index].profileImage ??
                                        "",
                                    errorImage: splitFullNameToFirstAndLastName(
                                        partyController.associatedPoliticians?[index].displayName ??
                                            ""),
                                    about: partyController.associatedPoliticians?[index].about,
                                    followOnTap: partyController
                                                .associatedPoliticians![index].createdBy !=
                                            Get.find<UserController>().userModel.value.id
                                        ? () {
                                            followUnFollowDataController.followUnFollowOnTap(
                                                partyController.associatedPoliticians![index].user!,
                                                FollowablePlaces.discoverSeeAll,
                                                pageType: PageTypeEnums.Politician,
                                                isGeneralSearch: false);
                                          }
                                        : null,
                                    onTap: () {
                                      Get.put(PoliticianController(
                                          isPrivateView: partyController
                                                      .associatedPoliticians![index].createdBy !=
                                                  Get.find<UserController>().userModel.value.id
                                              ? false.obs
                                              : true.obs));
                                      if (Get.isRegistered<PoliticianController>()) {
                                        Get.find<PoliticianController>()
                                            .goToMyPoliticianDetailScreen(
                                                partyController.associatedPoliticians![index]
                                                            .createdBy !=
                                                        Get.find<UserController>()
                                                            .userModel
                                                            .value
                                                            .id
                                                    ? true
                                                    : false,
                                                partyController
                                                    .associatedPoliticians![index].pageableId!);
                                      }
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                      ),
            if (partyController.isLoadingData) Util().loadingStateForListing(context),
          ],
        ),
      );
    });
  }
}
