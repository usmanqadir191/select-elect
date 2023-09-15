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
              if (discoverSearchController.suggestedPoliticians?.isNotEmpty ??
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
                                    .getSuggestedPoliticiansRequest();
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
                      height: 347.h,
                      width: double.infinity,
                      child: ListView.builder(
                        itemCount: discoverSearchController
                                .suggestedPoliticians?.length ??
                            0,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(right: 16.w),
                        itemBuilder: (context, index) {
                          return CommonUserCard(
                            isPolitician: true,
                            partyName: discoverSearchController
                                        .suggestedPoliticians?[index]
                                        .page
                                        ?.partyAffiliationId !=
                                    null
                                ? Get.find<AppConfigController>()
                                    .getPartyNameFromId(discoverSearchController
                                        .suggestedPoliticians![index]
                                        .page!
                                        .partyAffiliationId!)
                                : null,
                            name: discoverSearchController
                                    .suggestedPoliticians?[index]
                                    .page
                                    ?.displayName ??
                                "",
                            followers: discoverSearchController
                                    .suggestedPoliticians?[index]
                                    .page
                                    ?.followersCount
                                    ?.toString() ??
                                "0",
                            imageUrl: discoverSearchController
                                    .suggestedPoliticians?[index]
                                    .page
                                    ?.profileImage ??
                                "",
                            onTap: () {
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
                height: 328.h,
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
              if (discoverSearchController.suggestedParties?.isNotEmpty ??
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
                                    .getSuggestedPartiesRequest();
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
                      height: 160.h,
                      width: double.infinity,
                      child: ListView.builder(
                        itemCount:
                            discoverSearchController.suggestedParties!.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(right: 16.w),
                        itemBuilder: (context, index) {
                          return Container(
                            margin: EdgeInsets.only(left: 16.w),
                            child: CommonDiscoverCard(
                              isPolitician: true,
                              partyName: discoverSearchController
                                      .suggestedParties?[index].details?.name ??
                                  "",
                              name: discoverSearchController
                                      .suggestedParties?[index].details?.name ??
                                  "",
                              followers: discoverSearchController
                                      .suggestedParties?[index]
                                      .page
                                      ?.followersCount
                                      ?.toString() ??
                                  "0",
                              imageUrl: '',
                              errorImage: splitFullNameToFirstAndLastName(
                                discoverSearchController
                                        .suggestedParties?[index]
                                        .details
                                        ?.name ??
                                    "",
                              ),
                              about: discoverSearchController
                                      .suggestedParties?[index].page?.about ??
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
              if (discoverSearchController.suggestedOrganizations?.isNotEmpty ??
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
                                    .getSuggestedOrganizationsRequest();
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
                            .suggestedOrganizations!.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(right: 16.w),
                        itemBuilder: (context, index) {
                          return Container(
                            margin: EdgeInsets.only(left: 16.w),
                            child: CommonDiscoverCard(
                              isPolitician: false,
                              partyName: discoverSearchController
                                      .suggestedOrganizations?[index]
                                      .details
                                      ?.name ??
                                  "",
                              name: discoverSearchController
                                      .suggestedOrganizations?[index]
                                      .details
                                      ?.name ??
                                  "",
                              followers: discoverSearchController
                                      .suggestedOrganizations?[index]
                                      .page
                                      ?.followersCount
                                      ?.toString() ??
                                  "0",
                              imageUrl: '',
                              errorImage: splitFullNameToFirstAndLastName(
                                discoverSearchController
                                        .suggestedOrganizations?[index]
                                        .details
                                        ?.name ??
                                    "",
                              ),
                              about: discoverSearchController
                                      .suggestedOrganizations![index]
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
              if (discoverSearchController.suggestedVendors?.isNotEmpty ??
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
                                    .getSuggestedOrganizationsRequest();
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
                        itemCount:
                            discoverSearchController.suggestedVendors!.length,
                        shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        padding: EdgeInsets.only(right: 16.w),
                        itemBuilder: (context, index) {
                          return Container(
                            margin: EdgeInsets.only(left: 16.w),
                            child: CommonDiscoverCard(
                              isPolitician: false,
                              partyName: discoverSearchController
                                      .suggestedVendors?[index].details?.name ??
                                  "",
                              name: discoverSearchController
                                      .suggestedVendors?[index].details?.name ??
                                  "",
                              followers: discoverSearchController
                                      .suggestedVendors?[index]
                                      .page
                                      ?.followersCount
                                      ?.toString() ??
                                  "0",
                              imageUrl: '',
                              errorImage: splitFullNameToFirstAndLastName(
                                discoverSearchController
                                        .suggestedVendors?[index]
                                        .details
                                        ?.name ??
                                    "",
                              ),
                              about: discoverSearchController
                                      .suggestedVendors![index].page!.about ??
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
