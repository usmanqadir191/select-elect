import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/common_user_Card/common_user_card.dart';
import 'package:select_elect/screens/components/divider/common_divider_light_color.dart';
import 'package:select_elect/screens/components/event_widgets/common_event_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:date_format/date_format.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(builder: (discoverSearchController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            title: AppTexts.discover,
            centerTitle: false,
            showBackButton: false,
            titleSpacing: 16.w,
            scrollUnderElevation: 4.0,
            // elevation: 4,
            actions: [
              AppBarActionButton(
                onTap: () {
                  discoverSearchController.getSearchQueriesFromHive();
                  Get.find<DiscoverSearchController>().isGeneralSearch.value = false;
                  Get.find<DiscoverSearchController>().searchController.clear();
                  Get.find<DiscoverSearchController>().update();
                  Get.toNamed(routeSearch, arguments: false);
                },
                svg: AppAssets.search,
              ),
              WidgetSpacer(
                width: 16.w,
              )
            ]),
        // body: DefaultTabController(
        //   length: 6,
        //   child: Column(
        //     children: [
        //       SizedBox(
        //         height: 70.h,
        //         child: commonTabBar(discoverTabs,
        //             isScrollable: true,
        //             padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h)),
        //       ),
        //       Expanded(
        //         child: Container(
        //           color: AppColors.background,
        //           height: MediaQuery.of(context).size.height,
        //           child: TabBarView(
        //             children: [
        //               GridView.builder(
        //                   itemCount: discoverSearchController
        //                           .discoverMainModel?.suggestedPoliticians?.length ??
        //                       0,
        //                   shrinkWrap: true,
        //                   padding: EdgeInsets.only(right: 16.w),
        //                   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        //                       crossAxisCount: 2,
        //                       childAspectRatio: 0.80,
        //                       crossAxisSpacing: 0,
        //                       mainAxisSpacing: 10),
        //                   itemBuilder: (context, index) {
        //                     return CommonUCard(
        //                       isPolitician: true,
        //                       partyName: discoverSearchController
        //                                   .discoverMainModel
        //                                   ?.suggestedPoliticians?[index]
        //                                   .page
        //                                   ?.partyAffiliationId !=
        //                               null
        //                           ? Get.find<AppConfigController>().getPartyNameFromId(
        //                               discoverSearchController
        //                                   .discoverMainModel
        //                                   ?.suggestedPoliticians![index]
        //                                   .page!
        //                                   .partyAffiliationId!)
        //                           : null,
        //                       name: discoverSearchController.discoverMainModel
        //                               ?.suggestedPoliticians?[index].page?.displayName ??
        //                           "",
        //                       followers: discoverSearchController.discoverMainModel
        //                               ?.suggestedPoliticians?[index].page?.followersCount
        //                               ?.toString() ??
        //                           "0",
        //                       imageUrl: discoverSearchController.discoverMainModel
        //                               ?.suggestedPoliticians?[index].page?.profileImage ??
        //                           "",
        //                       isFollowed: discoverSearchController
        //                                   .discoverMainModel
        //                                   ?.suggestedPoliticians?[index]
        //                                   .page
        //                                   ?.isFollowed ==
        //                               true
        //                           ? 1
        //                           : 0,
        //                       followOnTap: () {
        //                         discoverSearchController.followUnFollowOnTap(
        //                             discoverSearchController
        //                                         .discoverMainModel
        //                                         ?.suggestedPoliticians?[index]
        //                                         .page
        //                                         ?.isFollowed ==
        //                                     true
        //                                 ? 1
        //                                 : 0,
        //                             PageTypeEnums.Page.name,
        //                             discoverSearchController.discoverMainModel!
        //                                 .suggestedPoliticians![index].page!.id!,
        //                             Get.find<UserController>().userModel.value.id!,
        //                             PageTypeEnums.User.name,
        //                             from: "discover main",
        //                             pageType: PageTypeEnums.Politician.name);
        //                       },
        //                       onTap: () {
        //                         discoverSearchController
        //                             .addListenerToSuggestedPoliticiansScrollController();
        //
        //                         discoverSearchController.goToPoliticiansDetailsScreen(
        //                             discoverSearchController
        //                                 .discoverMainModel!
        //                                 .suggestedPoliticians![index]
        //                                 .politicianDetails!
        //                                 .id!,
        //                             discoverSearchController.discoverMainModel!
        //                                 .suggestedPoliticians![index].page!.id!);
        //                       },
        //                     );
        //                   }),
        //               Container(),
        //               Container(
        //                 margin: EdgeInsets.only(top: 16.h),
        //                 width: double.infinity,
        //                 child: ListView.builder(
        //                   itemCount: discoverSearchController
        //                       .discoverMainModel?.suggestedParties!.length,
        //                   shrinkWrap: true,
        //                   scrollDirection: Axis.vertical,
        //                   padding: EdgeInsets.only(right: 16.w),
        //                   itemBuilder: (context, index) {
        //                     return Container(
        //                       margin:
        //                           EdgeInsets.only(bottom: 16.h, left: 16.w, right: 0.w),
        //                       child: CommonDiscoverCard(
        //                         isPolitician: true,
        //                         partyName: discoverSearchController.discoverMainModel
        //                                 ?.suggestedParties?[index].details?.name ??
        //                             "",
        //                         name: discoverSearchController.discoverMainModel
        //                                 ?.suggestedParties?[index].details?.name ??
        //                             "",
        //                         followers: discoverSearchController.discoverMainModel
        //                                 ?.suggestedParties?[index].page?.followersCount
        //                                 ?.toString() ??
        //                             "0",
        //                         imageUrl: discoverSearchController.discoverMainModel
        //                                 ?.suggestedParties?[index].page?.profileImage ??
        //                             "",
        //                         isFollowed: discoverSearchController.discoverMainModel
        //                                     ?.suggestedParties?[index].page?.isFollowed ==
        //                                 true
        //                             ? 1
        //                             : 0,
        //                         followOnTap: () {
        //                           discoverSearchController.followUnFollowOnTap(
        //                               discoverSearchController
        //                                           .discoverMainModel
        //                                           ?.suggestedParties?[index]
        //                                           .page
        //                                           ?.isFollowed ==
        //                                       true
        //                                   ? 1
        //                                   : 0,
        //                               PageTypeEnums.Page.name,
        //                               discoverSearchController.discoverMainModel!
        //                                   .suggestedParties![index].page!.id!,
        //                               Get.find<UserController>().userModel.value.id!,
        //                               PageTypeEnums.User.name,
        //                               pageType: PageTypeEnums.Political_Party.name
        //                                   .replaceAll("_", " "));
        //                         },
        //                         errorImage: splitFullNameToFirstAndLastName(
        //                           discoverSearchController.discoverMainModel
        //                                   ?.suggestedParties?[index].details?.name ??
        //                               "",
        //                         ),
        //                         about: discoverSearchController.discoverMainModel
        //                                 ?.suggestedParties?[index].page?.about ??
        //                             "",
        //                         onTap: () {
        //                           discoverSearchController.goToPartyDetailsScreen(
        //                               discoverSearchController.discoverMainModel!
        //                                   .suggestedParties![index].details!.id!,
        //                               discoverSearchController.discoverMainModel!
        //                                   .suggestedParties![index].page!.id!,
        //                               isPrivate: false);
        //                         },
        //                       ),
        //                     );
        //                   },
        //                 ),
        //               ),
        //               Container(
        //                 margin: EdgeInsets.only(top: 16.h),
        //                 width: double.infinity,
        //                 child: ListView.builder(
        //                   itemCount: discoverSearchController
        //                       .discoverMainModel?.suggestedOrganizations!.length,
        //                   shrinkWrap: true,
        //                   scrollDirection: Axis.vertical,
        //                   padding: EdgeInsets.only(right: 16.w),
        //                   itemBuilder: (context, index) {
        //                     return Container(
        //                       margin: EdgeInsets.only(bottom: 16.h, left: 16.w),
        //                       child: CommonDiscoverCard(
        //                         isPolitician: false,
        //                         partyName: discoverSearchController.discoverMainModel
        //                                 ?.suggestedOrganizations?[index].details?.name ??
        //                             "",
        //                         name: discoverSearchController.discoverMainModel
        //                                 ?.suggestedOrganizations?[index].details?.name ??
        //                             "",
        //                         followers: discoverSearchController
        //                                 .discoverMainModel
        //                                 ?.suggestedOrganizations?[index]
        //                                 .page
        //                                 ?.followersCount
        //                                 ?.toString() ??
        //                             "0",
        //                         imageUrl: discoverSearchController
        //                                 .discoverMainModel
        //                                 ?.suggestedOrganizations![index]
        //                                 .page
        //                                 ?.profileImage ??
        //                             "",
        //                         errorImage: splitFullNameToFirstAndLastName(
        //                           discoverSearchController
        //                                   .discoverMainModel
        //                                   ?.suggestedOrganizations?[index]
        //                                   .details
        //                                   ?.name ??
        //                               "",
        //                         ),
        //                         isFollowed: discoverSearchController
        //                                     .discoverMainModel
        //                                     ?.suggestedOrganizations?[index]
        //                                     .page
        //                                     ?.isFollowed ==
        //                                 true
        //                             ? 1
        //                             : 0,
        //                         followOnTap: () {
        //                           discoverSearchController.followUnFollowOnTap(
        //                               discoverSearchController
        //                                           .discoverMainModel
        //                                           ?.suggestedOrganizations?[index]
        //                                           .page
        //                                           ?.isFollowed ==
        //                                       true
        //                                   ? 1
        //                                   : 0,
        //                               PageTypeEnums.Page.name,
        //                               discoverSearchController.discoverMainModel!
        //                                   .suggestedOrganizations![index].page!.id!,
        //                               Get.find<UserController>().userModel.value.id!,
        //                               PageTypeEnums.User.name,
        //                               pageType: PageTypeEnums.Organization.name);
        //                         },
        //                         about: discoverSearchController.discoverMainModel
        //                                 ?.suggestedOrganizations![index].page!.about ??
        //                             "",
        //                         onTap: () {
        //                           discoverSearchController.goToOrganizationDetailsScreen(
        //                               discoverSearchController.discoverMainModel!
        //                                   .suggestedOrganizations![index].details!.id!,
        //                               discoverSearchController.discoverMainModel!
        //                                   .suggestedOrganizations![index].page!.id!,
        //                               isPrivate: false);
        //                         },
        //                       ),
        //                     );
        //                   },
        //                 ),
        //               ),
        //               Container(),
        //               Container(),
        //             ],
        //           ),
        //         ),
        //       )
        //     ],
        //   ),
        // ),
        body: SizedBox(
          height: Get.height,
          child: RefreshIndicator(
            color: AppColors.primary,
            onRefresh: () async {
              Future.delayed(const Duration(milliseconds: 100), () {
                discoverSearchController.getDiscoverMainData();
              });
              return;
            },
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  WidgetSpacer(
                    height: 20.h,
                  ),
                  if (discoverSearchController
                          .discoverMainModel?.suggestedPoliticians?.isNotEmpty ??
                      false)
                    Column(
                      children: [
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppTexts.candidates,
                                style: AppTextStyle.headingH6,
                              ),
                              Material(
                                color: Colors.white,
                                child: InkWell(
                                  onTap: () {
                                    if (discoverSearchController
                                            .suggestedPoliticiansListing?.isEmpty ??
                                        true) {
                                      discoverSearchController.getSuggestedSeeAllListing(
                                        updatePage: false,
                                        pageType: PageTypeEnums.Politician.name,
                                      );
                                    }
                                    Get.toNamed(routeDiscoverMore, arguments: {
                                      "pageType": PageTypeEnums.Politician.name,
                                      "hideAppBar": false,
                                    });
                                  },
                                  child: Text(
                                    AppTexts.seeAll,
                                    style: AppTextStyle.bodySmallBold
                                        .copyWith(color: AppColors.secondary500),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        SizedBox(
                          height: 345.h,
                          width: double.infinity,
                          child: ListView.builder(
                            itemCount: discoverSearchController
                                    .discoverMainModel?.suggestedPoliticians?.length ??
                                0,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.only(right: 16.w),
                            itemBuilder: (context, index) {
                              return CommonUserCard(
                                isPolitician: true,
                                partyName: discoverSearchController
                                            .discoverMainModel
                                            ?.suggestedPoliticians?[index]
                                            .page
                                            ?.partyAffiliationId !=
                                        null
                                    ? Get.find<AppConfigController>().getPartyNameFromId(
                                        discoverSearchController
                                            .discoverMainModel
                                            ?.suggestedPoliticians![index]
                                            .page!
                                            .partyAffiliationId!)
                                    : null,
                                name: discoverSearchController.discoverMainModel
                                        ?.suggestedPoliticians?[index].page?.displayName ??
                                    "",
                                followers: discoverSearchController.discoverMainModel
                                        ?.suggestedPoliticians?[index].page?.user?.followersCount
                                        ?.toString() ??
                                    "0",
                                imageUrl: discoverSearchController.discoverMainModel
                                        ?.suggestedPoliticians?[index].page?.profileImage ??
                                    "",
                                isFollowed: discoverSearchController.discoverMainModel
                                            ?.suggestedPoliticians?[index].page?.user?.isFollowed ==
                                        true
                                    ? 1
                                    : 0,
                                followOnTap: () {
                                  UserGlobal user = discoverSearchController
                                      .discoverMainModel!.suggestedPoliticians![index].page!.user!;
                                  user.page = discoverSearchController
                                      .discoverMainModel!.suggestedPoliticians![index].page!;
                                  followUnFollowDataController.followUnFollowOnTap(
                                      user, FollowablePlaces.discoverMain,
                                      pageType: PageTypeEnums.Politician, isGeneralSearch: false);
                                },
                                onTap: () {
                                  discoverSearchController
                                      .addListenerToSuggestedPoliticiansScrollController();

                                  discoverSearchController.goToPoliticiansDetailsScreen(
                                      discoverSearchController.discoverMainModel!
                                          .suggestedPoliticians![index].politicianDetails!.id!,
                                      discoverSearchController.discoverMainModel!
                                          .suggestedPoliticians![index].page!.id!);
                                },
                              );
                            },
                          ),
                        ),
                        WidgetSpacer(
                          height: 8.h,
                        ),
                      ],
                    ),
                  if (discoverSearchController.discoverMainModel?.suggestedUsers?.isNotEmpty ??
                      false)
                    Column(
                      children: [
                        CommonDividerLightColor(
                          padding: 16.w,
                          height: 20.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppTexts.people,
                                style: AppTextStyle.headingH6,
                              ),
                              Material(
                                color: Colors.white,
                                child: InkWell(
                                  onTap: () {
                                    if (discoverSearchController.suggestedUsersListing?.isEmpty ??
                                        true) {
                                      discoverSearchController.getSuggestedSeeAllListing(
                                          updatePage: false, pageType: PageTypeEnums.User.name);
                                    }
                                    Get.toNamed(routeDiscoverMore, arguments: {
                                      "pageType": "People",
                                      "hideAppBar": false,
                                    });
                                  },
                                  child: Text(
                                    AppTexts.seeAll,
                                    style: AppTextStyle.bodySmallBold
                                        .copyWith(color: AppColors.secondary500),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        SizedBox(
                          height: 325.h,
                          width: double.infinity,
                          child: ListView.builder(
                            itemCount: discoverSearchController
                                    .discoverMainModel?.suggestedUsers?.length ??
                                0,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.only(right: 16.w),
                            itemBuilder: (context, index) {
                              return CommonUserCard(
                                isPolitician: false,
                                partyName: "",
                                name:
                                    "${discoverSearchController.discoverMainModel?.suggestedUsers?[index].firstName} ${discoverSearchController.discoverMainModel?.suggestedUsers?[index].lastName}",
                                followers: discoverSearchController
                                        .discoverMainModel?.suggestedUsers?[index].followersCount
                                        ?.toString() ??
                                    "0",
                                imageUrl: discoverSearchController
                                        .discoverMainModel?.suggestedUsers?[index].profileImage ??
                                    "",
                                isFollowed: discoverSearchController
                                            .discoverMainModel?.suggestedUsers?[index].isFollowed ==
                                        true
                                    ? 1
                                    : 0,
                                followOnTap: () {
                                  UserGlobal user = discoverSearchController
                                      .discoverMainModel!.suggestedUsers![index];
                                  followUnFollowDataController.followUnFollowOnTap(
                                      user, FollowablePlaces.discoverMain,
                                      pageType: PageTypeEnums.User, isGeneralSearch: false);
                                },
                                onTap: () {
                                  Get.put(ProfileViewController());
                                  Get.find<ProfileViewController>().goToUserDetailsScreen(
                                      discoverSearchController
                                          .discoverMainModel!.suggestedUsers![index],
                                      isPublicView: true);
                                },
                              );
                            },
                          ),
                        ),
                        WidgetSpacer(
                          height: 8.h,
                        ),
                      ],
                    ),
                  if (discoverSearchController.discoverMainModel?.suggestedParties?.isNotEmpty ??
                      false)
                    Column(
                      children: [
                        CommonDividerLightColor(
                          padding: 16.w,
                          height: 20.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppTexts.parties,
                                style: AppTextStyle.headingH6,
                              ),
                              Material(
                                color: Colors.white,
                                child: InkWell(
                                  onTap: () {
                                    if (discoverSearchController.suggestedPartiesListing?.isEmpty ??
                                        true) {
                                      discoverSearchController.getSuggestedSeeAllListing(
                                          updatePage: false,
                                          pageType: PageTypeEnums.Political_Party.name
                                              .replaceAll("_", " "));
                                    }

                                    Get.toNamed(routeDiscoverMore, arguments: {
                                      "pageType":
                                          PageTypeEnums.Political_Party.name.replaceAll("_", " "),
                                      "hideAppBar": false,
                                    });
                                  },
                                  child: Text(
                                    AppTexts.seeAll,
                                    style: AppTextStyle.bodySmallBold
                                        .copyWith(color: AppColors.secondary500),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        SizedBox(
                          height: 170.h,
                          width: double.infinity,
                          child: ListView.builder(
                            itemCount: discoverSearchController
                                .discoverMainModel?.suggestedParties!.length,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.only(right: 16.w),
                            itemBuilder: (context, index) {
                              return Container(
                                margin: EdgeInsets.only(left: 16.w),
                                child: CommonDiscoverCard(
                                  isPolitician: true,
                                  partyName: discoverSearchController.discoverMainModel
                                          ?.suggestedParties?[index].details?.name ??
                                      "",
                                  name: discoverSearchController.discoverMainModel
                                          ?.suggestedParties?[index].details?.name ??
                                      "",
                                  followers: discoverSearchController.discoverMainModel
                                          ?.suggestedParties?[index].page?.user?.followersCount
                                          ?.toString() ??
                                      "0",
                                  imageUrl: discoverSearchController.discoverMainModel
                                          ?.suggestedParties?[index].page?.profileImage ??
                                      "",
                                  isFollowed: discoverSearchController.discoverMainModel
                                              ?.suggestedParties?[index].page?.user?.isFollowed ==
                                          true
                                      ? 1
                                      : 0,
                                  followOnTap: () {
                                    UserGlobal user = discoverSearchController
                                        .discoverMainModel!.suggestedParties![index].page!.user!;
                                    user.page = discoverSearchController
                                        .discoverMainModel!.suggestedParties![index].page!;
                                    followUnFollowDataController.followUnFollowOnTap(
                                        user, FollowablePlaces.discoverMain,
                                        pageType: PageTypeEnums.Political_Party,
                                        isGeneralSearch: false);
                                  },
                                  errorImage: splitFullNameToFirstAndLastName(
                                    discoverSearchController.discoverMainModel
                                            ?.suggestedParties?[index].details?.name ??
                                        "",
                                  ),
                                  about: discoverSearchController.discoverMainModel
                                          ?.suggestedParties?[index].page?.about ??
                                      "",
                                  onTap: () {
                                    discoverSearchController.goToPartyDetailsScreen(
                                        discoverSearchController.discoverMainModel!
                                            .suggestedParties![index].details!.id!,
                                        discoverSearchController
                                            .discoverMainModel!.suggestedParties![index].page!.id!,
                                        isPrivate: false);
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                        WidgetSpacer(
                          height: 8.h,
                        ),
                      ],
                    ),
                  if (discoverSearchController
                          .discoverMainModel?.suggestedOrganizations?.isNotEmpty ??
                      false)
                    Column(
                      children: [
                        CommonDividerLightColor(
                          padding: 16.w,
                          height: 20.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppTexts.organizations,
                                style: AppTextStyle.headingH6,
                              ),
                              Material(
                                color: Colors.white,
                                child: InkWell(
                                  onTap: () {
                                    if (discoverSearchController
                                            .suggestedOrganizationsListing?.isEmpty ??
                                        true) {
                                      discoverSearchController.getSuggestedSeeAllListing(
                                          updatePage: false,
                                          pageType: PageTypeEnums.Organization.name);
                                    }
                                    Get.toNamed(routeDiscoverMore, arguments: {
                                      "pageType": PageTypeEnums.Organization.name,
                                      "hideAppBar": false,
                                    });
                                  },
                                  child: Text(
                                    AppTexts.seeAll,
                                    style: AppTextStyle.bodySmallBold
                                        .copyWith(color: AppColors.secondary500),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        SizedBox(
                          height: 160.h,
                          width: double.infinity,
                          child: ListView.builder(
                            itemCount: discoverSearchController
                                .discoverMainModel?.suggestedOrganizations!.length,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.only(right: 16.w),
                            itemBuilder: (context, index) {
                              return Container(
                                margin: EdgeInsets.only(left: 16.w),
                                child: CommonDiscoverCard(
                                  isPolitician: false,
                                  partyName: discoverSearchController.discoverMainModel
                                          ?.suggestedOrganizations?[index].details?.name ??
                                      "",
                                  name: discoverSearchController.discoverMainModel
                                          ?.suggestedOrganizations?[index].details?.name ??
                                      "",
                                  followers: discoverSearchController
                                          .discoverMainModel
                                          ?.suggestedOrganizations?[index]
                                          .page
                                          ?.user
                                          ?.followersCount
                                          ?.toString() ??
                                      "0",
                                  imageUrl: discoverSearchController.discoverMainModel
                                          ?.suggestedOrganizations![index].page?.profileImage ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(
                                    discoverSearchController.discoverMainModel
                                            ?.suggestedOrganizations?[index].details?.name ??
                                        "",
                                  ),
                                  isFollowed: discoverSearchController
                                              .discoverMainModel
                                              ?.suggestedOrganizations?[index]
                                              .page
                                              ?.user
                                              ?.isFollowed ==
                                          true
                                      ? 1
                                      : 0,
                                  followOnTap: () {
                                    UserGlobal user = discoverSearchController.discoverMainModel!
                                        .suggestedOrganizations![index].page!.user!;
                                    user.page = discoverSearchController
                                        .discoverMainModel!.suggestedOrganizations![index].page!;
                                    followUnFollowDataController.followUnFollowOnTap(
                                        user, FollowablePlaces.discoverMain,
                                        pageType: PageTypeEnums.Organization,
                                        isGeneralSearch: false);
                                  },
                                  about: discoverSearchController.discoverMainModel
                                          ?.suggestedOrganizations![index].page!.about ??
                                      "",
                                  onTap: () {
                                    discoverSearchController.goToOrganizationDetailsScreen(
                                        discoverSearchController.discoverMainModel!
                                            .suggestedOrganizations![index].details!.id!,
                                        discoverSearchController.discoverMainModel!
                                            .suggestedOrganizations![index].page!.id!,
                                        isPrivate: false);
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                        WidgetSpacer(
                          height: 8.h,
                        ),
                      ],
                    ),
                  if (discoverSearchController.discoverMainModel?.suggestedVendors?.isNotEmpty ??
                      false)
                    Column(
                      children: [
                        CommonDividerLightColor(
                          padding: 16.w,
                          height: 20.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppTexts.vendors,
                                style: AppTextStyle.headingH6,
                              ),
                              Material(
                                color: Colors.white,
                                child: InkWell(
                                  onTap: () {
                                    if (discoverSearchController.suggestedVendorsListing?.isEmpty ??
                                        true) {
                                      discoverSearchController.getSuggestedSeeAllListing(
                                          updatePage: false, pageType: PageTypeEnums.Business.name);
                                    }
                                    Get.toNamed(routeDiscoverMore, arguments: {
                                      "pageType": PageTypeEnums.Business.name,
                                      "hideAppBar": false,
                                    });
                                  },
                                  child: Text(
                                    AppTexts.seeAll,
                                    style: AppTextStyle.bodySmallBold
                                        .copyWith(color: AppColors.secondary500),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        SizedBox(
                          height: 160.h,
                          width: double.infinity,
                          child: ListView.builder(
                            itemCount: discoverSearchController
                                .discoverMainModel?.suggestedVendors!.length,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.only(right: 16.w),
                            itemBuilder: (context, index) {
                              return Container(
                                margin: EdgeInsets.only(left: 16.w),
                                child: CommonDiscoverCard(
                                  isPolitician: false,
                                  partyName: discoverSearchController.discoverMainModel
                                          ?.suggestedVendors?[index].details?.name ??
                                      "",
                                  name: discoverSearchController.discoverMainModel
                                          ?.suggestedVendors?[index].details?.name ??
                                      "",
                                  followers: discoverSearchController.discoverMainModel
                                          ?.suggestedVendors?[index].page?.user?.followersCount
                                          ?.toString() ??
                                      "0",
                                  isFollowed: discoverSearchController.discoverMainModel
                                              ?.suggestedVendors?[index].page?.user?.isFollowed ==
                                          true
                                      ? 1
                                      : 0,
                                  followOnTap: () {
                                    UserGlobal user = discoverSearchController
                                        .discoverMainModel!.suggestedVendors![index].page!.user!;
                                    user.page = discoverSearchController
                                        .discoverMainModel!.suggestedVendors![index].page!;
                                    followUnFollowDataController.followUnFollowOnTap(
                                        user, FollowablePlaces.discoverMain,
                                        pageType: PageTypeEnums.Business, isGeneralSearch: false);
                                  },
                                  imageUrl: discoverSearchController.discoverMainModel
                                          ?.suggestedVendors![index].page?.profileImage ??
                                      "",
                                  errorImage: splitFullNameToFirstAndLastName(
                                    discoverSearchController.discoverMainModel
                                            ?.suggestedVendors?[index].details?.name ??
                                        "",
                                  ),
                                  about: discoverSearchController.discoverMainModel
                                          ?.suggestedVendors![index].page!.about ??
                                      "",
                                  onTap: () {
                                    discoverSearchController.goToVendorDetailsScreen(
                                        discoverSearchController.discoverMainModel!
                                            .suggestedVendors![index].details!.id!,
                                        discoverSearchController
                                            .discoverMainModel!.suggestedVendors![index].page!.id!);
                                  },
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  if (discoverSearchController.discoverMainModel?.suggestedEvent?.isNotEmpty ??
                      false)
                    Column(
                      children: [
                        CommonDividerLightColor(
                          padding: 16.w,
                          height: 20.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                AppTexts.event,
                                style: AppTextStyle.headingH6,
                              ),
                              Material(
                                color: Colors.white,
                                child: InkWell(
                                  onTap: () {
                                    if (discoverSearchController.suggestedEventsListing?.isEmpty ??
                                        true) {
                                      discoverSearchController.getSuggestedSeeAllListing(
                                          updatePage: false, pageType: PageTypeEnums.Event.name);
                                    }
                                    Get.toNamed(routeDiscoverEventMore);
                                  },
                                  child: Text(
                                    AppTexts.seeAll,
                                    style: AppTextStyle.bodySmallBold
                                        .copyWith(color: AppColors.secondary500),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        WidgetSpacer(
                          height: 12.h,
                        ),
                        SizedBox(
                          height: 414.h,
                          width: double.infinity,
                          child: ListView.builder(
                            itemCount:
                                discoverSearchController.discoverMainModel?.suggestedEvent!.length,
                            shrinkWrap: true,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.only(right: 16.w, left: 16.w),
                            itemBuilder: (context, index) {
                              GlobalEventModel event = discoverSearchController
                                  .discoverMainModel!.suggestedEvent![index].eventModel!;
                              List<String> dateSplit = event.startDate!.split("-");
                              List<String> timeSplit = event.startTime!.split(":");
                              DateTime date = DateTime(int.parse(dateSplit[0]),
                                  int.parse(dateSplit[1]), int.parse(dateSplit[2]));
                              DateTime time = DateTime(1, 1, 1, int.parse(timeSplit[0]),
                                  int.parse(timeSplit[1]), int.parse(timeSplit[2]));

                              return GestureDetector(
                                onTap: () {
                                  discoverSearchController.goToEventDetailScreen(
                                    discoverSearchController
                                        .discoverMainModel!.suggestedEvent![index].eventModel!.id!,
                                  );

                                  // Get.toNamed(routeExploreEventDetail);
                                  ///TODO of going events on tap
                                },
                                child: CommonEventWidget(
                                    minusWidth: Get.width - 130.w,
                                    imageUrl:
                                        "${discoverSearchController.discoverMainModel?.suggestedEvent?[index].page?.profileImage}",
                                    eventTitle:
                                        "${discoverSearchController.discoverMainModel?.suggestedEvent?[index].eventModel?.title}",
                                    pageTitle: Get.find<AppConfigController>()
                                        .getPartyNameFromId(event.partyAffiliationId!)
                                        .toString()
                                        .toUpperCase(),
                                    location:
                                        "${discoverSearchController.discoverMainModel?.suggestedEvent?[index].page?.address}",
                                    dateTime:
                                        "Starts at ${functionToFormatTheDate(date.toString(), [
                                          dd,
                                          " ",
                                          M
                                        ])} at ${functionToFormatTheTime(TimeOfDay.fromDateTime(time), context, false)}",
                                    isGoing: 1,
                                    hostName: "Host Name",
                                    hostImageUrl: "",
                                    isPrivate: false,
                                    onGoingTap: () async {
                                      bool? response = await Get.find<EventController>()
                                          .sendEventGoingRequest(
                                              event.id!, event.isGoing == true ? 0 : 1);
                                      if (response == true) {
                                        discoverSearchController
                                            .discoverMainModel
                                            ?.suggestedEvent![index]
                                            .eventModel!
                                            .isGoing = event.isGoing == true ? false : true;
                                        Get.find<EventController>().update();
                                      }
                                    }),
                              );
                              // return Container(
                              //   margin: EdgeInsets.only(left: 16.w),
                              //   child: CommonDiscoverCard(
                              //     isPolitician: false,
                              //     partyName: discoverSearchController.discoverMainModel
                              //             ?.suggestedVendors?[index].details?.name ??
                              //         "",
                              //     name: discoverSearchController.discoverMainModel
                              //             ?.suggestedVendors?[index].details?.name ??
                              //         "",
                              //     followers: discoverSearchController.discoverMainModel
                              //             ?.suggestedVendors?[index].page?.user?.followersCount
                              //             ?.toString() ??
                              //         "0",
                              //     isFollowed: discoverSearchController.discoverMainModel
                              //                 ?.suggestedVendors?[index].page?.user?.isFollowed ==
                              //             true
                              //         ? 1
                              //         : 0,
                              //     followOnTap: () {
                              //       UserGlobal user = discoverSearchController
                              //           .discoverMainModel!.suggestedVendors![index].page!.user!;
                              //       user.page = discoverSearchController
                              //           .discoverMainModel!.suggestedVendors![index].page!;
                              //       followUnFollowDataController.followUnFollowOnTap(
                              //           user, FollowablePlaces.discoverMain,
                              //           pageType: PageTypeEnums.Business, isGeneralSearch: false);
                              //     },
                              //     imageUrl: discoverSearchController.discoverMainModel
                              //             ?.suggestedVendors![index].page?.profileImage ??
                              //         "",
                              //     errorImage: splitFullNameToFirstAndLastName(
                              //       discoverSearchController.discoverMainModel
                              //               ?.suggestedVendors?[index].details?.name ??
                              //           "",
                              //     ),
                              //     about: discoverSearchController.discoverMainModel
                              //             ?.suggestedVendors![index].page!.about ??
                              //         "",
                              //     onTap: () {
                              //       discoverSearchController.goToVendorDetailsScreen(
                              //           discoverSearchController.discoverMainModel!
                              //               .suggestedVendors![index].details!.id!,
                              //           discoverSearchController
                              //               .discoverMainModel!.suggestedVendors![index].page!.id!);
                              //     },
                              //   ),
                              // );
                            },
                          ),
                        ),
                      ],
                    ),
                  if ((discoverSearchController.discoverMainModel?.suggestedPoliticians?.isEmpty ??
                          true) &&
                      (discoverSearchController.discoverMainModel?.suggestedParties?.isEmpty ??
                          true) &&
                      (discoverSearchController.discoverMainModel?.suggestedVendors?.isEmpty ??
                          true) &&
                      (discoverSearchController
                              .discoverMainModel?.suggestedOrganizations?.isEmpty ??
                          true) &&
                      (discoverSearchController.discoverMainModel?.suggestedUsers?.isEmpty ?? true))
                    const Center(
                      child: NoDataFound(
                        title: "No data found",
                        subTitle: "No data found under discover section",
                      ),
                    ),
                  WidgetSpacer(
                    height: 38.h,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
