import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:select_elect/utils/extra_function.dart';

class DiscoverMore extends StatelessWidget {
  final String? type;
  final bool? hideAppBar;

  const DiscoverMore({super.key, this.type, this.hideAppBar = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(
        builder: (discoverSearchController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: hideAppBar!
            ? null
            : customAppBar(
                centerTitle: false,
                title: "Discover $type",
                elevation: 4,
                actions: [
                    GestureDetector(
                      onTap: () {
                        discoverSearchController.getSearchQueriesFromHive();
                        Get.find<DiscoverSearchController>()
                            .isGeneralSearch
                            .value = false;
                        Get.find<DiscoverSearchController>()
                            .searchController
                            .clear();
                        Get.find<DiscoverSearchController>().update();
                        Get.toNamed(routeSearch, arguments: false);
                      },
                      child: Padding(
                        padding: EdgeInsets.only(right: 16.w),
                        child: SvgPicture.asset(
                          AppAssets.search,
                        ),
                      ),
                    ),
                  ]),
        body: Column(
          children: [
            WidgetSpacer(
              height: 16.h,
            ),
            (type == PageTypeEnums.Politician.name)
                ? discoverSearchController.suggestedPoliticiansListing == null
                    ? const Expanded(
                        child: ListViewShimmer(
                        totalItems: 8,
                      ))
                    : (discoverSearchController
                                .suggestedPoliticiansListing?.isEmpty ??
                            true)
                        ? const Expanded(
                            child: Center(
                                child: NoPoliticianExist(
                                    title: "No Data Found",
                                    subTitle:
                                        "No politician found, please complete user profile to increase your reach")))
                        : Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: ListView.builder(
                                controller: discoverSearchController
                                    .suggestedPoliticiansScrollController,
                                itemCount: discoverSearchController
                                        .suggestedPoliticiansListing?.length ??
                                    0,
                                // shrinkWrap: true,
                                physics: const BouncingScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return Container(
                                    margin: EdgeInsets.only(bottom: 12.h),
                                    child: CommonDiscoverCard(
                                      isPolitician: true,
                                      partyName: discoverSearchController
                                                      .suggestedPoliticiansListing?[
                                                          index]
                                                      .page
                                                      ?.partyAffiliationId !=
                                                  null &&
                                              discoverSearchController
                                                      .suggestedPoliticiansListing?[
                                                          index]
                                                      .page
                                                      ?.partyAffiliationId !=
                                                  "0"
                                          ? Get.find<AppConfigController>()
                                              .getPartyNameFromId(
                                                  discoverSearchController
                                                      .suggestedPoliticiansListing![
                                                          index]
                                                      .page!
                                                      .partyAffiliationId)
                                          : "",
                                      name: discoverSearchController
                                              .suggestedPoliticiansListing?[
                                                  index]
                                              .page
                                              ?.displayName ??
                                          "",
                                      followers:
                                          '${discoverSearchController.suggestedPoliticiansListing?[index].page?.followersCount ?? 0}',
                                      imageUrl: discoverSearchController
                                              .suggestedPoliticiansListing?[
                                                  index]
                                              .page
                                              ?.profileImage ??
                                          "",
                                      errorImage: splitFullNameToFirstAndLastName(
                                          discoverSearchController
                                                  .suggestedPoliticiansListing?[
                                                      index]
                                                  .page
                                                  ?.displayName ??
                                              ""),
                                      about: discoverSearchController
                                          .suggestedPoliticiansListing?[index]
                                          .page
                                          ?.about,
                                      followOnTap: () {
                                        discoverSearchController.followUnFollowOnTap(
                                            discoverSearchController
                                                        .suggestedPoliticiansListing?[
                                                            index]
                                                        .page
                                                        ?.isFollowed ==
                                                    true
                                                ? 1
                                                : 0,
                                            PageTypeEnums.Page.name,
                                            discoverSearchController
                                                .suggestedPoliticiansListing![
                                                    index]
                                                .page!
                                                .id!,
                                            Get.find<UserController>()
                                                .userModel
                                                .value
                                                .id!,
                                            PageTypeEnums.User.name);
                                      },
                                      onTap: () {
                                        discoverSearchController
                                            .addListenerToSuggestedPoliticiansScrollController();
                                        discoverSearchController
                                            .goToPoliticiansDetailsScreen(
                                                discoverSearchController
                                                    .suggestedPoliticiansListing![
                                                        index]
                                                    .politicianDetails!
                                                    .id!,
                                                discoverSearchController
                                                    .suggestedPoliticiansListing![
                                                        index]
                                                    .page!
                                                    .id!,
                                                removeController:
                                                    hideAppBar == true
                                                        ? false
                                                        : true);
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                          )
                : (type?.replaceAll("_", " ") ==
                        PageTypeEnums.Political_Party.name.replaceAll("_", " "))
                    ? Expanded(
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: ListView.builder(
                            controller: discoverSearchController
                                .suggestedPartiesScrollController,
                            itemCount: discoverSearchController
                                    .suggestedPartiesListing?.length ??
                                0,
                            // shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            itemBuilder: (context, index) {
                              return Container(
                                margin: EdgeInsets.only(bottom: 12.h),
                                child: CommonDiscoverCard(
                                  isPolitician: false,
                                  name: discoverSearchController
                                          .suggestedPartiesListing?[index]
                                          .page
                                          ?.displayName ??
                                      "",
                                  followers:
                                      '${discoverSearchController.suggestedPartiesListing?[index].page?.followersCount ?? 0}',
                                  imageUrl:
                                      "${discoverSearchController.suggestedPartiesListing?[index].page?.profileImage}",
                                  errorImage: splitFullNameToFirstAndLastName(
                                      discoverSearchController
                                              .suggestedPartiesListing?[index]
                                              .page
                                              ?.displayName ??
                                          ""),
                                  about: discoverSearchController
                                          .suggestedPartiesListing?[index]
                                          .page
                                          ?.about ??
                                      "",
                                  onTap: () {
                                    discoverSearchController
                                        .goToPartyDetailsScreen(
                                            discoverSearchController
                                                .suggestedPartiesListing![index]
                                                .details!
                                                .id!,
                                            discoverSearchController
                                                .suggestedPartiesListing![index]
                                                .page!
                                                .id!);
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      )
                    : (type == PageTypeEnums.Organization.name)
                        ? Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: ListView.builder(
                                controller: discoverSearchController
                                    .suggestedOrganizationsScrollController,
                                itemCount: discoverSearchController
                                        .suggestedOrganizationsListing
                                        ?.length ??
                                    0,
                                // shrinkWrap: true,
                                physics: const BouncingScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return Container(
                                    margin: EdgeInsets.only(bottom: 12.h),
                                    child: CommonDiscoverCard(
                                      isPolitician: false,
                                      name: discoverSearchController
                                              .suggestedOrganizationsListing?[
                                                  index]
                                              .page
                                              ?.displayName ??
                                          "",
                                      followers:
                                          '${discoverSearchController.suggestedOrganizationsListing?[index].page?.followersCount ?? 0}',
                                      imageUrl:
                                          "${discoverSearchController.suggestedOrganizationsListing?[index].page?.profileImage}",
                                      errorImage: splitFullNameToFirstAndLastName(
                                          discoverSearchController
                                                  .suggestedOrganizationsListing?[
                                                      index]
                                                  .page
                                                  ?.displayName ??
                                              ""),
                                      about: discoverSearchController
                                              .suggestedOrganizationsListing?[
                                                  index]
                                              .page
                                              ?.about ??
                                          "",
                                      onTap: () {
                                        discoverSearchController
                                            .goToOrganizationDetailsScreen(
                                                discoverSearchController
                                                    .suggestedOrganizationsListing![
                                                        index]
                                                    .details!
                                                    .id!,
                                                discoverSearchController
                                                    .suggestedOrganizationsListing![
                                                        index]
                                                    .page!
                                                    .id!);
                                      },
                                    ),
                                  );
                                },
                              ),
                            ),
                          )
                        : (type == PageTypeEnums.Vendor.name)
                            ? Expanded(
                                child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 16.w),
                                  child: ListView.builder(
                                    controller: discoverSearchController
                                        .suggestedVendorsScrollController,
                                    itemCount: discoverSearchController
                                            .suggestedVendorsListing?.length ??
                                        0,
                                    // shrinkWrap: true,
                                    physics: const BouncingScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      return Container(
                                        margin: EdgeInsets.only(bottom: 12.h),
                                        child: CommonDiscoverCard(
                                          isPolitician: false,
                                          name: discoverSearchController
                                                  .suggestedVendorsListing?[
                                                      index]
                                                  .page
                                                  ?.displayName ??
                                              "",
                                          followers:
                                              '${discoverSearchController.suggestedVendorsListing?[index].page?.followersCount}',
                                          imageUrl:
                                              "${discoverSearchController.suggestedVendorsListing?[index].page?.profileImage}",
                                          errorImage: 'AC',
                                          about: discoverSearchController
                                                  .suggestedVendorsListing?[
                                                      index]
                                                  .page
                                                  ?.about ??
                                              "",
                                          onTap: () {
                                            discoverSearchController
                                                .goToVendorDetailsScreen(
                                                    discoverSearchController
                                                        .suggestedVendorsListing![
                                                            index]
                                                        .details!
                                                        .id!,
                                                    discoverSearchController
                                                        .suggestedVendorsListing![
                                                            index]
                                                        .page!
                                                        .id!);
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              )
                            : discoverSearchController.suggestedUsersListing ==
                                    null
                                ? const Expanded(
                                    child: ListViewShimmer(
                                    totalItems: 8,
                                  ))
                                : (discoverSearchController
                                            .suggestedUsersListing?.isEmpty ??
                                        true)
                                    ? const Expanded(
                                        child: Center(
                                            child: NoPoliticianExist(
                                                title: "No Data Found",
                                                subTitle:
                                                    "No Users found, please complete user profile to increase your reach")))
                                    : Expanded(
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 16.w),
                                          child: ListView.builder(
                                            controller: discoverSearchController
                                                .suggestedUsersScrollController,
                                            itemCount: discoverSearchController
                                                    .suggestedUsersListing
                                                    ?.length ??
                                                0,
                                            // shrinkWrap: true,
                                            physics:
                                                const BouncingScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              return Container(
                                                margin: EdgeInsets.only(
                                                    bottom: 12.h),
                                                child: CommonDiscoverCard(
                                                  isPolitician: false,
                                                  name:
                                                      "${discoverSearchController.suggestedUsersListing?[index].firstName ?? ""} ${discoverSearchController.suggestedUsersListing?[index].lastName ?? ""}",
                                                  followers: '0',
                                                  imageUrl:
                                                      "${discoverSearchController.suggestedUsersListing?[index].profileImage}",
                                                  errorImage: 'AC',
                                                  about: discoverSearchController
                                                          .suggestedUsersListing?[
                                                              index]
                                                          .about ??
                                                      "",
                                                  onTap: () {
                                                    discoverSearchController
                                                        .goToUserDetailsScreen(
                                                            discoverSearchController
                                                                    .suggestedUsersListing![
                                                                index],
                                                            removeController:
                                                                true);
                                                  },
                                                  followOnTap: () {
                                                    discoverSearchController.followUnFollowOnTap(
                                                        discoverSearchController
                                                                    .suggestedUsersListing?[
                                                                        index]
                                                                    .isFollowed ==
                                                                true
                                                            ? 1
                                                            : 0,
                                                        PageTypeEnums.User.name,
                                                        discoverSearchController
                                                            .suggestedUsersListing![
                                                                index]
                                                            .id!,
                                                        Get.find<
                                                                UserController>()
                                                            .userModel
                                                            .value
                                                            .id!,
                                                        PageTypeEnums.User.name,
                                                        pageType: PageTypeEnums
                                                            .User.name);
                                                  },
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      )
          ],
        ),
      );
    });
  }
}
