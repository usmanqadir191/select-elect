import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/utils/extra_function.dart';

class SearchCandidate extends StatelessWidget {
  final bool? isGeneral;
  final String? pageType;

  const SearchCandidate(
      {super.key, this.pageType = "Politician", this.isGeneral});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(
        builder: (discoverSearchController) {
      if (pageType == PageTypeEnums.Politician.name) {
        return Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: discoverSearchController
                            .discoverSearchModel?.suggestedPoliticians ==
                        null
                    ? const ListViewShimmer(
                        totalItems: 6,
                      )
                    : (discoverSearchController.discoverSearchModel
                                ?.suggestedPoliticians?.isEmpty ??
                            true)
                        ? const Align(
                            alignment: Alignment.center,
                            child: NoPoliticianExist(
                              title: "No data Found",
                              subTitle:
                                  "No politicians found against your search",
                            ))
                        : ListView.builder(
                            itemCount: discoverSearchController
                                    .discoverSearchModel
                                    ?.suggestedPoliticians
                                    ?.length ??
                                0,
                            shrinkWrap: true,
                            physics: const ScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Container(
                                margin: EdgeInsets.only(bottom: 12.h),
                                child: CommonDiscoverCard(
                                    isPolitician: true,
                                    partyName: discoverSearchController
                                                .discoverSearchModel
                                                ?.suggestedPoliticians?[index]
                                                .page
                                                ?.partyAffiliationId !=
                                            null
                                        ? Get.find<AppConfigController>()
                                            .getPartyNameFromId(discoverSearchController
                                                .discoverSearchModel!
                                                .suggestedPoliticians![index]
                                                .page!
                                                .partyAffiliationId!)
                                        : null,
                                    isFollowed:
                                        discoverSearchController.discoverSearchModel?.suggestedPoliticians?[index].page?.user?.isFollowed == true
                                            ? 1
                                            : 0,
                                    name: discoverSearchController
                                            .discoverSearchModel
                                            ?.suggestedPoliticians?[index]
                                            .page
                                            ?.displayName ??
                                        "",
                                    followers: discoverSearchController
                                            .discoverSearchModel
                                            ?.suggestedPoliticians?[index]
                                            .page
                                            ?.user
                                            ?.followersCount
                                            ?.toString() ??
                                        "0",
                                    imageUrl: discoverSearchController.discoverSearchModel?.suggestedPoliticians?[index].page?.profileImage ?? "",
                                    errorImage: splitFullNameToFirstAndLastName(discoverSearchController.discoverSearchModel!.suggestedPoliticians![index].page!.displayName!),
                                    about: discoverSearchController.discoverSearchModel!.suggestedPoliticians![index].page?.about,
                                    onTap: () {
                                      discoverSearchController
                                          .addListenerToSuggestedPoliticiansScrollController();
                                      discoverSearchController
                                          .goToPoliticiansDetailsScreen(
                                              discoverSearchController
                                                  .discoverSearchModel!
                                                  .suggestedPoliticians![index]
                                                  .politicianDetails!
                                                  .id!,
                                              discoverSearchController
                                                  .discoverSearchModel!
                                                  .suggestedPoliticians![index]
                                                  .page!
                                                  .id!,
                                              isPublicView: discoverSearchController
                                                          .discoverSearchModel!
                                                          .suggestedPoliticians![
                                                              index]
                                                          .politicianDetails
                                                          ?.createdBy !=
                                                      Get.find<UserController>()
                                                          .userModel
                                                          .value
                                                          .id
                                                  ? true
                                                  : false);
                                    },
                                    followOnTap: discoverSearchController.discoverSearchModel!.suggestedPoliticians![index].politicianDetails?.createdBy != Get.find<UserController>().userModel.value.id
                                        ? () {
                                            discoverSearchController
                                                .followUnFollowOnTap(
                                                    discoverSearchController
                                                                .discoverSearchModel!
                                                                .suggestedPoliticians![
                                                                    index]
                                                                .page
                                                                ?.user
                                                                ?.isFollowed ==
                                                            true
                                                        ? 1
                                                        : 0,
                                                    discoverSearchController
                                                        .discoverSearchModel!
                                                        .suggestedPoliticians![
                                                            index]
                                                        .page!
                                                        .user!
                                                        .id!,
                                                    Get.find<UserController>()
                                                        .userModel
                                                        .value
                                                        .id!,
                                                    isGeneralSearch: isGeneral);
                                          }
                                        : null),
                              );
                            },
                          ),
              ),
            ),
          ],
        );
      } else if (pageType == PageTypeEnums.Organization.name) {
        return Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: discoverSearchController
                            .discoverSearchModel?.suggestedOrganizations ==
                        null
                    ? const ListViewShimmer(
                        totalItems: 6,
                      )
                    : (discoverSearchController.discoverSearchModel
                                ?.suggestedOrganizations?.isEmpty ??
                            true)
                        ? const Align(
                            alignment: Alignment.center,
                            child: NoPoliticianExist(
                              title: "No Organizations Found",
                              subTitle:
                                  "No organizations found against your search",
                            ))
                        : ListView.builder(
                            itemCount: discoverSearchController
                                    .discoverSearchModel
                                    ?.suggestedOrganizations
                                    ?.length ??
                                0,
                            shrinkWrap: true,
                            physics: const ScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Container(
                                margin: EdgeInsets.only(bottom: 12.h),
                                child: CommonDiscoverCard(
                                  isPolitician: true,
                                  partyName: discoverSearchController
                                              .discoverSearchModel
                                              ?.suggestedOrganizations?[index]
                                              .page
                                              ?.partyAffiliationId !=
                                          null
                                      ? Get.find<AppConfigController>()
                                          .getPartyNameFromId(
                                              discoverSearchController
                                                  .discoverSearchModel!
                                                  .suggestedOrganizations![
                                                      index]
                                                  .page!
                                                  .partyAffiliationId!)
                                      : null,
                                  name: discoverSearchController
                                          .discoverSearchModel
                                          ?.suggestedOrganizations?[index]
                                          .page
                                          ?.displayName ??
                                      "",
                                  followers: discoverSearchController
                                          .discoverSearchModel
                                          ?.suggestedOrganizations?[index]
                                          .page
                                          ?.user
                                          ?.followersCount
                                          ?.toString() ??
                                      "0",
                                  imageUrl: discoverSearchController
                                          .discoverSearchModel
                                          ?.suggestedOrganizations?[index]
                                          .page
                                          ?.profileImage ??
                                      "",
                                  isFollowed: discoverSearchController
                                              .discoverSearchModel
                                              ?.suggestedOrganizations?[index]
                                              .page
                                              ?.user
                                              ?.isFollowed ==
                                          true
                                      ? 1
                                      : 0,
                                  errorImage: splitFullNameToFirstAndLastName(
                                      discoverSearchController
                                          .discoverSearchModel!
                                          .suggestedOrganizations![index]
                                          .page!
                                          .displayName!),
                                  about: discoverSearchController
                                      .discoverSearchModel!
                                      .suggestedOrganizations![index]
                                      .page
                                      ?.about,
                                  onTap: () {
                                    discoverSearchController
                                        .addListenerToSuggestedOrganizationsScrollController();
                                    discoverSearchController
                                        .goToPartyOrOrganizationDetailsScreen(
                                            discoverSearchController
                                                .discoverSearchModel!
                                                .suggestedOrganizations![index]
                                                .details!
                                                .id!,
                                            discoverSearchController
                                                .discoverSearchModel!
                                                .suggestedOrganizations![index]
                                                .page!
                                                .id!,
                                            isPublicView: discoverSearchController
                                                        .discoverSearchModel!
                                                        .suggestedOrganizations![
                                                            index]
                                                        .details
                                                        ?.createdBy !=
                                                    Get.find<UserController>()
                                                        .userModel
                                                        .value
                                                        .id
                                                ? true
                                                : false,
                                            isParty: false);
                                  },
                                  followOnTap: discoverSearchController
                                              .discoverSearchModel!
                                              .suggestedOrganizations![index]
                                              .details
                                              ?.createdBy !=
                                          Get.find<UserController>()
                                              .userModel
                                              .value
                                              .id
                                      ? () {
                                          discoverSearchController.followUnFollowOnTap(
                                              discoverSearchController
                                                          .discoverSearchModel!
                                                          .suggestedOrganizations![
                                                              index]
                                                          .page
                                                          ?.user
                                                          ?.isFollowed ==
                                                      true
                                                  ? 1
                                                  : 0,
                                              discoverSearchController
                                                  .discoverSearchModel!
                                                  .suggestedOrganizations![
                                                      index]
                                                  .page!
                                                  .user!
                                                  .id!,
                                              Get.find<UserController>()
                                                  .userModel
                                                  .value
                                                  .id!,
                                              isGeneralSearch: isGeneral,
                                              pageType: PageTypeEnums
                                                  .Organization.name);
                                        }
                                      : null,
                                ),
                              );
                            },
                          ),
              ),
            ),
          ],
        );
      } else if (pageType ==
          PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
        return Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: discoverSearchController
                            .discoverSearchModel?.suggestedParties ==
                        null
                    ? const ListViewShimmer(
                        totalItems: 6,
                      )
                    : (discoverSearchController.discoverSearchModel
                                ?.suggestedParties?.isEmpty ??
                            true)
                        ? const Align(
                            alignment: Alignment.center,
                            child: NoPoliticianExist(
                              title: "No Data Found",
                              subTitle: "No parties found against your search",
                            ))
                        : ListView.builder(
                            itemCount: discoverSearchController
                                    .discoverSearchModel
                                    ?.suggestedParties
                                    ?.length ??
                                0,
                            shrinkWrap: true,
                            physics: const ScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Container(
                                margin: EdgeInsets.only(bottom: 12.h),
                                child: CommonDiscoverCard(
                                  isPolitician: true,
                                  partyName: discoverSearchController
                                              .discoverSearchModel
                                              ?.suggestedParties?[index]
                                              .page
                                              ?.partyAffiliationId !=
                                          null
                                      ? Get.find<AppConfigController>()
                                          .getPartyNameFromId(
                                              discoverSearchController
                                                  .discoverSearchModel!
                                                  .suggestedParties![index]
                                                  .page!
                                                  .partyAffiliationId!)
                                      : null,
                                  name: discoverSearchController
                                          .discoverSearchModel
                                          ?.suggestedParties?[index]
                                          .page
                                          ?.displayName ??
                                      "",
                                  isFollowed: discoverSearchController
                                              .discoverSearchModel
                                              ?.suggestedParties?[index]
                                              .page
                                              ?.user
                                              ?.isFollowed ==
                                          true
                                      ? 1
                                      : 0,
                                  followers: discoverSearchController
                                          .discoverSearchModel
                                          ?.suggestedParties?[index]
                                          .page
                                          ?.user
                                          ?.followersCount
                                          ?.toString() ??
                                      "0",
                                  imageUrl: discoverSearchController
                                          .discoverSearchModel
                                          ?.suggestedParties?[index]
                                          .page
                                          ?.profileImage ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(
                                      discoverSearchController
                                          .discoverSearchModel!
                                          .suggestedParties![index]
                                          .page!
                                          .displayName!),
                                  about: discoverSearchController
                                      .discoverSearchModel!
                                      .suggestedParties![index]
                                      .page
                                      ?.about,
                                  onTap: () {
                                    discoverSearchController
                                        .addListenerToSuggestedPoliticiansScrollController();
                                    discoverSearchController
                                        .goToPartyOrOrganizationDetailsScreen(
                                            discoverSearchController
                                                .discoverSearchModel!
                                                .suggestedParties![index]
                                                .details!
                                                .id!,
                                            discoverSearchController
                                                .discoverSearchModel!
                                                .suggestedParties![index]
                                                .page!
                                                .id!,
                                            isPublicView: discoverSearchController
                                                        .discoverSearchModel!
                                                        .suggestedParties![
                                                            index]
                                                        .details
                                                        ?.createdBy !=
                                                    Get.find<UserController>()
                                                        .userModel
                                                        .value
                                                        .id
                                                ? true
                                                : false);
                                  },
                                  followOnTap: discoverSearchController
                                              .discoverSearchModel!
                                              .suggestedParties![index]
                                              .details
                                              ?.createdBy !=
                                          Get.find<UserController>()
                                              .userModel
                                              .value
                                              .id
                                      ? () {
                                          discoverSearchController
                                              .followUnFollowOnTap(
                                                  discoverSearchController
                                                              .discoverSearchModel!
                                                              .suggestedParties![
                                                                  index]
                                                              .page
                                                              ?.user
                                                              ?.isFollowed ==
                                                          true
                                                      ? 1
                                                      : 0,
                                                  discoverSearchController
                                                      .discoverSearchModel!
                                                      .suggestedParties![index]
                                                      .page!
                                                      .user!
                                                      .id!,
                                                  Get.find<UserController>()
                                                      .userModel
                                                      .value
                                                      .id!,
                                                  isGeneralSearch: isGeneral,
                                                  pageType: PageTypeEnums
                                                      .Political_Party.name
                                                      .replaceAll("_", " "));
                                        }
                                      : null,
                                ),
                              );
                            },
                          ),
              ),
            ),
          ],
        );
      } else if (pageType == PageTypeEnums.Business.name) {
        return Column(
          children: [
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: discoverSearchController
                            .discoverSearchModel?.suggestedVendors ==
                        null
                    ? const ListViewShimmer(
                        totalItems: 6,
                      )
                    : (discoverSearchController.discoverSearchModel
                                ?.suggestedVendors?.isEmpty ??
                            true)
                        ? const Align(
                            alignment: Alignment.center,
                            child: NoPoliticianExist(
                              title: "No Data Found",
                              subTitle:
                                  "No businesses found against your search",
                            ))
                        : ListView.builder(
                            itemCount: discoverSearchController
                                    .discoverSearchModel
                                    ?.suggestedVendors
                                    ?.length ??
                                0,
                            shrinkWrap: true,
                            physics: const ScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Container(
                                margin: EdgeInsets.only(bottom: 12.h),
                                child: CommonDiscoverCard(
                                  isPolitician: true,
                                  partyName: discoverSearchController
                                              .discoverSearchModel
                                              ?.suggestedVendors?[index]
                                              .page
                                              ?.partyAffiliationId !=
                                          null
                                      ? Get.find<AppConfigController>()
                                          .getPartyNameFromId(
                                              discoverSearchController
                                                  .discoverSearchModel!
                                                  .suggestedVendors![index]
                                                  .page!
                                                  .partyAffiliationId!)
                                      : null,
                                  name: discoverSearchController
                                          .discoverSearchModel
                                          ?.suggestedVendors?[index]
                                          .page
                                          ?.displayName ??
                                      "",
                                  followers: discoverSearchController
                                          .discoverSearchModel
                                          ?.suggestedVendors?[index]
                                          .page
                                          ?.user
                                          ?.followersCount
                                          ?.toString() ??
                                      "0",
                                  isFollowed: discoverSearchController
                                              .discoverSearchModel
                                              ?.suggestedVendors?[index]
                                              .page
                                              ?.user
                                              ?.isFollowed ==
                                          true
                                      ? 1
                                      : 0,
                                  imageUrl: discoverSearchController
                                          .discoverSearchModel
                                          ?.suggestedVendors?[index]
                                          .page
                                          ?.profileImage ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(
                                      discoverSearchController
                                          .discoverSearchModel!
                                          .suggestedVendors![index]
                                          .page!
                                          .displayName!),
                                  about: discoverSearchController
                                      .discoverSearchModel!
                                      .suggestedVendors![index]
                                      .page
                                      ?.about,
                                  onTap: () {
                                    discoverSearchController
                                        .addListenerToSuggestedVendorsScrollController();

                                    discoverSearchController
                                        .goToVendorDetailsScreen(
                                            discoverSearchController
                                                .discoverSearchModel!
                                                .suggestedVendors![index]
                                                .details!
                                                .id!,
                                            discoverSearchController
                                                .discoverSearchModel!
                                                .suggestedVendors![index]
                                                .page!
                                                .id!,
                                            isPrivate: discoverSearchController
                                                        .discoverSearchModel!
                                                        .suggestedVendors![
                                                            index]
                                                        .details!
                                                        .createdBy! ==
                                                    Get.find<UserController>()
                                                        .userModel
                                                        .value
                                                        .id!
                                                ? true
                                                : false);
                                  },
                                  followOnTap:
                                      discoverSearchController
                                                  .discoverSearchModel!
                                                  .suggestedVendors![index]
                                                  .details
                                                  ?.createdBy !=
                                              Get.find<UserController>()
                                                  .userModel
                                                  .value
                                                  .id
                                          ? () {
                                              discoverSearchController.followUnFollowOnTap(
                                                  discoverSearchController
                                                              .discoverSearchModel!
                                                              .suggestedVendors![
                                                                  index]
                                                              .page
                                                              ?.user
                                                              ?.isFollowed ==
                                                          true
                                                      ? 1
                                                      : 0,
                                                  discoverSearchController
                                                      .discoverSearchModel!
                                                      .suggestedVendors![index]
                                                      .page!
                                                      .user!
                                                      .id!,
                                                  Get.find<UserController>()
                                                      .userModel
                                                      .value
                                                      .id!,
                                                  isGeneralSearch:
                                                      discoverSearchController
                                                          .isGeneralSearch
                                                          .value,
                                                  pageType: PageTypeEnums
                                                      .Business.name);
                                            }
                                          : null,
                                ),
                              );
                            },
                          ),
              ),
            ),
          ],
        );
      } else {
        return const SizedBox();
      }
    });
  }
}
