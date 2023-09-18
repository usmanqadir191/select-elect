import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/common_user_Card/common_discover_card.dart';
import 'package:select_elect/screens/components/common_user_Card/common_user_card.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(
        builder: (discoverSearchController) {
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
                  Get.toNamed(routeSearch);
                },
                svg: AppAssets.search,
              ),
              WidgetSpacer(
                width: 16.w,
              )
            ]),
        body: SingleChildScrollView(
          child: Column(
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
                            AppTexts.candidateYouMightFollow,
                            style: AppTextStyle.headingH6,
                          ),
                          Material(
                            color: Colors.white,
                            child: InkWell(
                              onTap: () {
                                discoverSearchController
                                    .getSuggestedSeeAllListing(
                                        updatePage: false,
                                        pageType:
                                            PageTypeEnums.Politician.name);
                                Get.toNamed(routeDiscoverMore, arguments: {
                                  "see": PageTypeEnums.Politician.name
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
                      height: 325,
                      width: double.infinity,
                      child: ListView.builder(
                        itemCount: discoverSearchController.discoverMainModel
                                ?.suggestedPoliticians?.length ??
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
                                ? Get.find<AppConfigController>()
                                    .getPartyNameFromId(discoverSearchController
                                        .discoverMainModel
                                        ?.suggestedPoliticians![index]
                                        .page!
                                        .partyAffiliationId!)
                                : null,
                            name: discoverSearchController
                                    .discoverMainModel
                                    ?.suggestedPoliticians?[index]
                                    .page
                                    ?.displayName ??
                                "",
                            followers: discoverSearchController
                                    .discoverMainModel
                                    ?.suggestedPoliticians?[index]
                                    .page
                                    ?.followersCount
                                    ?.toString() ??
                                "0",
                            imageUrl: discoverSearchController
                                    .discoverMainModel
                                    ?.suggestedPoliticians?[index]
                                    .page
                                    ?.profileImage ??
                                "",
                            onTap: () {
                              discoverSearchController
                                  .addListenerToSuggestedPoliticiansScrollController();
                              discoverSearchController
                                  .goToPoliticiansDetailsScreen(index);
                            },
                          );
                        },
                      ),
                    ),
                    WidgetSpacer(
                      height: 28.h,
                    ),
                  ],
                ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppTexts.peopleYouMightFollow,
                      style: AppTextStyle.headingH6,
                    ),
                    Material(
                      color: Colors.white,
                      child: InkWell(
                        onTap: () {
                          Get.toNamed(routeDiscoverMore,
                              arguments: {"see": "people"});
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
                height: 310,
                width: double.infinity,
                child: ListView.builder(
                  itemCount: 6,
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.only(right: 16.w),
                  itemBuilder: (context, index) {
                    return const CommonUserCard(
                      isPolitician: false,
                      partyName: "",
                      name: 'Lara Croft',
                      followers: '1.9k',
                      imageUrl:
                          'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8Mnx8cGVyc29ufGVufDB8fDB8fHww&w=1000&q=80',
                    );
                  },
                ),
              ),
              WidgetSpacer(
                height: 28.h,
              ),
              if (discoverSearchController
                      .discoverMainModel?.suggestedParties?.isNotEmpty ??
                  false)
                Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            AppTexts.party,
                            style: AppTextStyle.headingH6,
                          ),
                          Material(
                            color: Colors.white,
                            child: InkWell(
                              onTap: () {
                                discoverSearchController
                                    .getSuggestedSeeAllListing(
                                        updatePage: false,
                                        pageType: PageTypeEnums
                                            .Political_Party.name
                                            .replaceAll("_", " "));
                                Get.toNamed(routeDiscoverMore, arguments: {
                                  "see": PageTypeEnums.Political_Party.name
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
                              partyName: discoverSearchController
                                      .discoverMainModel
                                      ?.suggestedParties?[index]
                                      .details
                                      ?.name ??
                                  "",
                              name: discoverSearchController
                                      .discoverMainModel
                                      ?.suggestedParties?[index]
                                      .details
                                      ?.name ??
                                  "",
                              followers: discoverSearchController
                                      .discoverMainModel
                                      ?.suggestedParties?[index]
                                      .page
                                      ?.followersCount
                                      ?.toString() ??
                                  "0",
                              imageUrl: '',
                              errorImage: splitFullNameToFirstAndLastName(
                                discoverSearchController
                                        .discoverMainModel
                                        ?.suggestedParties?[index]
                                        .details
                                        ?.name ??
                                    "",
                              ),
                              about: discoverSearchController.discoverMainModel
                                      ?.suggestedParties?[index].page?.about ??
                                  "",
                              onTap: () {
                                discoverSearchController
                                    .goToPartyDetailsScreen(index);
                              },
                            ),
                          );
                        },
                      ),
                    ),
                    WidgetSpacer(
                      height: 28.h,
                    ),
                  ],
                ),
              if (discoverSearchController
                      .discoverMainModel?.suggestedOrganizations?.isNotEmpty ??
                  false)
                Column(
                  children: [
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
                                discoverSearchController
                                    .getSuggestedSeeAllListing(
                                        updatePage: false,
                                        pageType:
                                            PageTypeEnums.Organization.name);
                                Get.toNamed(routeDiscoverMore, arguments: {
                                  "see": PageTypeEnums.Organization.name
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
                              partyName: discoverSearchController
                                      .discoverMainModel
                                      ?.suggestedOrganizations?[index]
                                      .details
                                      ?.name ??
                                  "",
                              name: discoverSearchController
                                      .discoverMainModel
                                      ?.suggestedOrganizations?[index]
                                      .details
                                      ?.name ??
                                  "",
                              followers: discoverSearchController
                                      .discoverMainModel
                                      ?.suggestedOrganizations?[index]
                                      .page
                                      ?.followersCount
                                      ?.toString() ??
                                  "0",
                              imageUrl: '',
                              errorImage: splitFullNameToFirstAndLastName(
                                discoverSearchController
                                        .discoverMainModel
                                        ?.suggestedOrganizations?[index]
                                        .details
                                        ?.name ??
                                    "",
                              ),
                              about: discoverSearchController
                                      .discoverMainModel
                                      ?.suggestedOrganizations![index]
                                      .page!
                                      .about ??
                                  "",
                              onTap: () {
                                discoverSearchController
                                    .goToOrganizationDetailsScreen(index);
                              },
                            ),
                          );
                        },
                      ),
                    ),
                    WidgetSpacer(
                      height: 28.h,
                    ),
                  ],
                ),
              if (discoverSearchController
                      .discoverMainModel?.suggestedVendors?.isNotEmpty ??
                  false)
                Column(
                  children: [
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
                                discoverSearchController
                                    .getSuggestedSeeAllListing(
                                        updatePage: false,
                                        pageType: PageTypeEnums.Vendor.name);
                                Get.toNamed(routeDiscoverMore, arguments: {
                                  "see": PageTypeEnums.Vendor.name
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
                              partyName: discoverSearchController
                                      .discoverMainModel
                                      ?.suggestedVendors?[index]
                                      .details
                                      ?.name ??
                                  "",
                              name: discoverSearchController
                                      .discoverMainModel
                                      ?.suggestedVendors?[index]
                                      .details
                                      ?.name ??
                                  "",
                              followers: discoverSearchController
                                      .discoverMainModel
                                      ?.suggestedVendors?[index]
                                      .page
                                      ?.followersCount
                                      ?.toString() ??
                                  "0",
                              imageUrl: '',
                              errorImage: splitFullNameToFirstAndLastName(
                                discoverSearchController
                                        .discoverMainModel
                                        ?.suggestedVendors?[index]
                                        .details
                                        ?.name ??
                                    "",
                              ),
                              about: discoverSearchController.discoverMainModel
                                      ?.suggestedVendors![index].page!.about ??
                                  "",
                              onTap: () {
                                discoverSearchController
                                    .goToVendorDetailsScreen(index);
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              WidgetSpacer(
                height: 38.h,
              ),
            ],
          ),
        ),
      );
    });
  }
}
