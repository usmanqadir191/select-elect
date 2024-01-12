import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_issue_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class DiscoverMore extends StatelessWidget {
  final String? type;
  final bool? hideAppBar;

  const DiscoverMore({super.key, this.type, this.hideAppBar = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(builder: (discoverSearchController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: hideAppBar!
            ? null
            : customAppBar(
                centerTitle: false,
                title:
                    "Discover ${(type?.toLowerCase().contains("vendor") ?? false) ? AppTexts.vendors : type}",
                elevation: 4,
                actions: [
                    GestureDetector(
                      onTap: () {
                        discoverSearchController.getSearchQueriesFromHive();
                        Get.find<DiscoverSearchController>().isGeneralSearch.value = false;
                        Get.find<DiscoverSearchController>().searchController.clear();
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
                                            discoverSearchController
                                                    .suggestedPoliticiansListing?[index]
                                                    .page
                                                    ?.displayName ??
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
                : (type?.replaceAll("_", " ") ==
                        PageTypeEnums.Political_Party.name.replaceAll("_", " "))
                    ? Expanded(
                        child: discoverSearchController.suggestedPartiesListing == null
                            ? const ListViewShimmer(
                                totalItems: 5,
                              )
                            : (discoverSearchController.suggestedPartiesListing?.isEmpty ?? true)
                                ? const Center(
                                    child: NoDataFound(
                                        title: AppTexts.noDataFound,
                                        subTitle: AppTexts.noSuggestedPartiesFound),
                                  )
                                : Padding(
                                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                                    child: RefreshIndicator(
                                      color: AppColors.primary,
                                      onRefresh: () async {
                                        await discoverSearchController.getSuggestedSeeAllListing(
                                            updatePage: false,
                                            pageType: PageTypeEnums.Political_Party.name
                                                .replaceAll("_", " "));
                                      },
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
                                                  '${discoverSearchController.suggestedPartiesListing?[index].page?.user?.followersCount ?? 0}',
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
                                              isFollowed: discoverSearchController
                                                          .suggestedPartiesListing![index]
                                                          .page
                                                          ?.user
                                                          ?.isFollowed ==
                                                      true
                                                  ? 1
                                                  : 0,
                                              onTap: () {
                                                discoverSearchController.goToPartyDetailsScreen(
                                                    discoverSearchController
                                                        .suggestedPartiesListing![index]
                                                        .details!
                                                        .id!,
                                                    discoverSearchController
                                                        .suggestedPartiesListing![index].page!.id!,
                                                    isPrivate: false);
                                              },
                                              followOnTap: () {
                                                UserGlobal user = discoverSearchController
                                                    .suggestedPartiesListing![index].page!.user!;
                                                user.page = discoverSearchController
                                                    .suggestedPartiesListing![index].page;
                                                followUnFollowDataController.followUnFollowOnTap(
                                                    user, FollowablePlaces.discoverSeeAll,
                                                    pageType: PageTypeEnums.Political_Party,
                                                    isGeneralSearch: false);
                                              },
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                      )
                    : (type == PageTypeEnums.Organization.name)
                        ? Expanded(
                            child: discoverSearchController.suggestedOrganizationsListing == null
                                ? const ListViewShimmer(
                                    totalItems: 5,
                                  )
                                : (discoverSearchController
                                            .suggestedOrganizationsListing?.isEmpty ??
                                        true)
                                    ? const Center(
                                        child: NoDataFound(
                                            title: AppTexts.noDataFound,
                                            subTitle: AppTexts.noSuggestedOrganizationsFound),
                                      )
                                    : Padding(
                                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                                        child: RefreshIndicator(
                                          color: AppColors.primary,
                                          onRefresh: () async {
                                            await discoverSearchController
                                                .getSuggestedSeeAllListing(
                                                    updatePage: false,
                                                    pageType: PageTypeEnums.Organization.name);
                                          },
                                          child: ListView.builder(
                                            controller: discoverSearchController
                                                .suggestedOrganizationsScrollController,
                                            itemCount: discoverSearchController
                                                    .suggestedOrganizationsListing?.length ??
                                                0,
                                            // shrinkWrap: true,
                                            physics: const BouncingScrollPhysics(),
                                            itemBuilder: (context, index) {
                                              return Container(
                                                margin: EdgeInsets.only(bottom: 12.h),
                                                child: CommonDiscoverCard(
                                                    isPolitician: false,
                                                    name: discoverSearchController
                                                            .suggestedOrganizationsListing?[index]
                                                            .page
                                                            ?.displayName ??
                                                        "",
                                                    followers:
                                                        '${discoverSearchController.suggestedOrganizationsListing?[index].page?.user?.followersCount ?? 0}',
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
                                                            .suggestedOrganizationsListing?[index]
                                                            .page
                                                            ?.about ??
                                                        "",
                                                    isFollowed: discoverSearchController
                                                                .suggestedOrganizationsListing?[
                                                                    index]
                                                                .page
                                                                ?.user
                                                                ?.isFollowed ==
                                                            true
                                                        ? 1
                                                        : 0,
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
                                                                  .id!,
                                                              isPrivate: false);
                                                    },
                                                    followOnTap: () {
                                                      UserGlobal user = discoverSearchController
                                                          .suggestedOrganizationsListing![index]
                                                          .page!
                                                          .user!;
                                                      user.page = discoverSearchController
                                                          .suggestedOrganizationsListing![index]
                                                          .page;
                                                      followUnFollowDataController
                                                          .followUnFollowOnTap(
                                                              user, FollowablePlaces.discoverSeeAll,
                                                              pageType: PageTypeEnums.Organization,
                                                              isGeneralSearch: false);
                                                    }),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                          )
                        : (type == PageTypeEnums.Business.name)
                            ? Expanded(
                                child: discoverSearchController.suggestedVendorsListing == null
                                    ? const ListViewShimmer(
                                        totalItems: 5,
                                      )
                                    : (discoverSearchController.suggestedVendorsListing?.isEmpty ??
                                            true)
                                        ? const Center(
                                            child: NoDataFound(
                                                title: AppTexts.noDataFound,
                                                subTitle: AppTexts.noSuggestedVendorsFound),
                                          )
                                        : Padding(
                                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                                            child: RefreshIndicator(
                                              color: AppColors.primary,
                                              onRefresh: () async {
                                                await discoverSearchController
                                                    .getSuggestedSeeAllListing(
                                                        updatePage: false,
                                                        pageType: PageTypeEnums.Business.name);
                                              },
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
                                                              .suggestedVendorsListing?[index]
                                                              .page
                                                              ?.displayName ??
                                                          "",
                                                      followers:
                                                          '${discoverSearchController.suggestedVendorsListing?[index].page?.user?.followersCount}',
                                                      imageUrl:
                                                          "${discoverSearchController.suggestedVendorsListing?[index].page?.profileImage}",
                                                      errorImage: 'AC',
                                                      about: discoverSearchController
                                                              .suggestedVendorsListing?[index]
                                                              .page
                                                              ?.about ??
                                                          "",
                                                      onTap: () {
                                                        discoverSearchController
                                                            .goToVendorDetailsScreen(
                                                                discoverSearchController
                                                                    .suggestedVendorsListing![index]
                                                                    .details!
                                                                    .id!,
                                                                discoverSearchController
                                                                    .suggestedVendorsListing![index]
                                                                    .page!
                                                                    .id!,
                                                                isPrivate: false);
                                                      },
                                                      isFollowed: discoverSearchController
                                                                  .suggestedVendorsListing?[index]
                                                                  .page
                                                                  ?.user
                                                                  ?.isFollowed ==
                                                              true
                                                          ? 1
                                                          : 0,
                                                      followOnTap: () {
                                                        UserGlobal user = discoverSearchController
                                                            .suggestedVendorsListing![index]
                                                            .page!
                                                            .user!;
                                                        user.page = discoverSearchController
                                                            .suggestedVendorsListing![index].page;
                                                        followUnFollowDataController
                                                            .followUnFollowOnTap(user,
                                                                FollowablePlaces.discoverSeeAll,
                                                                pageType: PageTypeEnums.Business,
                                                                isGeneralSearch: false);
                                                      },
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),
                              )
                            : (type == PageTypeEnums.Issue.name)
                                ? GetBuilder<IssuesController>(builder: (issueController) {
                                    return Expanded(
                                      child: issueController.issuesListing == null
                                          ? const ListViewShimmer(
                                              totalItems: 5,
                                            )
                                          : (issueController.issuesListing?.isEmpty ?? true)
                                              ? const Center(
                                                  child: NoDataFound(
                                                      title: AppTexts.noDataFound,
                                                      subTitle:
                                                          AppTexts.noIssueFoundAgainstYourSearch),
                                                )
                                              : Padding(
                                                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                                                  child: RefreshIndicator(
                                                    color: AppColors.primary,
                                                    onRefresh: () async {
                                                      await discoverSearchController
                                                          .getSuggestedSeeAllListing(
                                                              updatePage: false,
                                                              pageType: PageTypeEnums.Issue.name);
                                                    },
                                                    child: ListView.builder(
                                                      itemCount:
                                                          issueController.issuesListing?.length ??
                                                              0,
                                                      physics: const BouncingScrollPhysics(),
                                                      itemBuilder: (context, index) {
                                                        return Container(
                                                          margin: EdgeInsets.only(bottom: 12.h),
                                                          child: CommonDiscoverCard(
                                                            isPolitician: false,
                                                            name: issueController
                                                                    .issuesListing?[index].title ??
                                                                "",
                                                            followers: issueController
                                                                    .issuesListing?[index]
                                                                    .page
                                                                    ?.user
                                                                    ?.followersCount
                                                                    ?.toString() ??
                                                                "0",
                                                            imageUrl: issueController
                                                                    .issuesListing![index]
                                                                    .page
                                                                    ?.profileImage ??
                                                                "",
                                                            errorImage:
                                                                splitFullNameToFirstAndLastName(
                                                              issueController.issuesListing![index]
                                                                      .page!.displayName ??
                                                                  "",
                                                            ),
                                                            about: issueController
                                                                    .issuesListing![index]
                                                                    .issueDescription
                                                                    ?.description ??
                                                                "",
                                                            onTap: () {
                                                              GlobalIssueModel issueModel =
                                                                  GlobalIssueModel(
                                                                      page: issueController
                                                                          .issuesListing![index]
                                                                          .page,
                                                                      title: issueController
                                                                          .issuesListing![index]
                                                                          .title,
                                                                      id: issueController
                                                                          .issuesListing![index].id,
                                                                      isGeneral: 1,
                                                                      pageId: issueController
                                                                          .issuesListing![index]
                                                                          .pageId);
                                                              Get.find<IssuesController>()
                                                                  .goToIssueDetailScreen(
                                                                      issueModel);
                                                              issueController.goToIssueDetailScreen(
                                                                  issueModel);
                                                            },
                                                            isFollowed: issueController
                                                                        .issuesListing?[index]
                                                                        .page
                                                                        ?.user
                                                                        ?.isFollowed ==
                                                                    true
                                                                ? 1
                                                                : 0,
                                                            followOnTap: () {
                                                              UserGlobal user = issueController
                                                                  .issuesListing![index]
                                                                  .page!
                                                                  .user!;
                                                              user.page = issueController
                                                                  .issuesListing![index].page!;
                                                              followUnFollowDataController
                                                                  .followUnFollowOnTap(user,
                                                                      FollowablePlaces.discoverMain,
                                                                      pageType: PageTypeEnums.Issue,
                                                                      isGeneralSearch: false);
                                                            },
                                                          ),
                                                        );
                                                      },
                                                    ),
                                                  ),
                                                ),
                                    );
                                  })
                                : discoverSearchController.suggestedUsersListing == null
                                    ? const Expanded(
                                        child: ListViewShimmer(
                                        totalItems: 8,
                                      ))
                                    : (discoverSearchController.suggestedUsersListing?.isEmpty ??
                                            true)
                                        ? const Expanded(
                                            child: Center(
                                                child: NoDataFound(
                                                    title: AppTexts.noDataFound,
                                                    subTitle:
                                                        AppTexts.noUserFoundPleaseCompleteProfile)))
                                        : Expanded(
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                                              child: RefreshIndicator(
                                                color: AppColors.primary,
                                                onRefresh: () async {
                                                  await discoverSearchController
                                                      .getSuggestedSeeAllListing(
                                                          updatePage: false,
                                                          pageType: PageTypeEnums.User.name);
                                                },
                                                child: ListView.builder(
                                                  controller: discoverSearchController
                                                      .suggestedUsersScrollController,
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
                                                        followers: discoverSearchController
                                                                .suggestedUsersListing?[index]
                                                                .followersCount
                                                                ?.toString() ??
                                                            '0',
                                                        imageUrl:
                                                            "${discoverSearchController.suggestedUsersListing?[index].profileImage}",
                                                        errorImage: 'AC',
                                                        about: discoverSearchController
                                                                .suggestedUsersListing?[index]
                                                                .about ??
                                                            "",
                                                        isFollowed: discoverSearchController
                                                                    .suggestedUsersListing?[index]
                                                                    .isFollowed ==
                                                                true
                                                            ? 1
                                                            : 0,
                                                        onTap: () {
                                                          Get.put(ProfileViewController());
                                                          Get.find<ProfileViewController>()
                                                              .goToUserDetailsScreen(
                                                                  discoverSearchController
                                                                      .suggestedUsersListing![index]
                                                                      .id!,
                                                                  isPublicView: true);
                                                        },
                                                        followOnTap: () {
                                                          followUnFollowDataController
                                                              .followUnFollowOnTap(
                                                                  discoverSearchController
                                                                          .suggestedUsersListing![
                                                                      index],
                                                                  FollowablePlaces.discoverSeeAll,
                                                                  pageType: PageTypeEnums.User,
                                                                  isGeneralSearch: false);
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
