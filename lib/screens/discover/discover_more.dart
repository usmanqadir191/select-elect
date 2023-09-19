import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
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
                title:
                    "Discover ${Get.arguments != null ? Get.arguments['see'] : "${type}s"} ",
                elevation: 4,
                actions: [
                    SvgPicture.asset(
                      AppAssets.search,
                    ),
                    WidgetSpacer(
                      width: 16.w,
                    )
                  ]),
        body: Column(
          children: [
            WidgetSpacer(
              height: 16.h,
            ),
            (hideAppBar == false &&
                        Get.arguments != null &&
                        Get.arguments['see'] == "Politician") ||
                    (type == PageTypeEnums.Politician.name)
                ? Expanded(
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
                                      .suggestedPoliticiansListing?[index]
                                      .page
                                      ?.displayName ??
                                  "",
                              followers:
                                  '${discoverSearchController.suggestedPoliticiansListing?[index].page?.followersCount ?? 0}',
                              imageUrl: discoverSearchController
                                      .suggestedPoliticiansListing?[index]
                                      .page
                                      ?.profileImage ??
                                  "",
                              errorImage: splitFullNameToFirstAndLastName(
                                  discoverSearchController
                                          .suggestedPoliticiansListing?[index]
                                          .page
                                          ?.displayName ??
                                      ""),
                              about: discoverSearchController
                                  .suggestedPoliticiansListing?[index]
                                  .page
                                  ?.about,
                            ),
                          );
                        },
                      ),
                    ),
                  )
                : (hideAppBar == false &&
                            Get.arguments != null &&
                            Get.arguments['see'] == "Political_Party") ||
                        (type?.replaceAll("_", " ") ==
                            PageTypeEnums.Political_Party.name
                                .replaceAll("_", " "))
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
                    : (hideAppBar == false &&
                                Get.arguments != null &&
                                Get.arguments['see'] == "Organization") ||
                            (type == PageTypeEnums.Organization.name)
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
                        : (hideAppBar == false &&
                                    Get.arguments != null &&
                                    Get.arguments['see'] == "Vendor") ||
                                (type == PageTypeEnums.Vendor.name)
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
                            : Expanded(
                                child: Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 16.w),
                                  child: ListView.builder(
                                    controller: discoverSearchController
                                        .suggestedVendorsScrollController,
                                    itemCount: discoverSearchController
                                            .suggestedUsersListing?.length ??
                                        0,
                                    // shrinkWrap: true,
                                    physics: const BouncingScrollPhysics(),
                                    itemBuilder: (context, index) {
                                      return Container(
                                        margin: EdgeInsets.only(bottom: 12.h),
                                        child: CommonDiscoverCard(
                                          isPolitician: false,
                                          name:
                                              "${discoverSearchController.suggestedUsersListing?[index].firstName ?? ""} ${discoverSearchController.suggestedUsersListing?[index].lastName ?? ""}",
                                          followers: '0',
                                          imageUrl:
                                              "${discoverSearchController.suggestedUsersListing?[index].profileImage}",
                                          errorImage: 'AC',
                                          about: discoverSearchController
                                                  .suggestedUsersListing?[index]
                                                  .about ??
                                              "",
                                          onTap: () {
                                            discoverSearchController
                                                .goToUserDetailsScreen(
                                                    discoverSearchController
                                                            .suggestedUsersListing![
                                                        index]);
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
