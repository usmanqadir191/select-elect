import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/user_profile/components/profile_guest_user.dart';
import 'package:select_elect/screens/user_profile/components/profile_icon_text.dart';
import 'package:select_elect/utils/util.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            children: [
              const ProfileGuestUser(),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<UserController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(AppTexts.loginOrCreateAccountToProceed);
                            } else if (Get.find<UserController>().isLogin.isTrue) {
                              if (Get.find<DiscoverSearchController>()
                                      .suggestedPoliticiansListing
                                      ?.isEmpty ??
                                  true) {
                                Get.find<DiscoverSearchController>().getSuggestedSeeAllListing(
                                    pageType: PageTypeEnums.Politician.name);
                              }
                              Get.toNamed(routePoliticiansScreen);
                            }
                          },
                          svg: AppAssets.candidateSvg,
                          heading: AppTexts.politicians)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            Get.find<HomeController>().compareList.clear();
                            if (Get.find<HomeController>().comparePoliticiansListing?.isEmpty ??
                                true) {
                              Get.find<HomeController>().getPoliticiansToCompare(
                                  Get.find<HomeController>().localCompareFilters,
                                  updatePage: false);
                            }
                            Get.toNamed(routeProfileCompare);
                          },
                          svg: AppAssets.compareSvg,
                          heading: AppTexts.compare)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<UserController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(AppTexts.loginOrCreateAccountToProceed);
                            } else if (Get.find<UserController>().isLogin.isTrue) {
                              if (Get.find<DiscoverSearchController>()
                                      .suggestedOrganizationsListing
                                      ?.isEmpty ??
                                  true) {
                                Get.find<DiscoverSearchController>().getSuggestedSeeAllListing(
                                    pageType: PageTypeEnums.Organization.name);
                              }
                              Get.toNamed(
                                routeOrganizations,
                                arguments: false,
                              )?.then((value) {});
                            }
                          },
                          svg: AppAssets.organizationSvg,
                          heading: AppTexts.organizations)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<UserController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(AppTexts.loginOrCreateAccountToProceed);
                            } else if (Get.find<UserController>().isLogin.isTrue) {
                              if (Get.find<DiscoverSearchController>()
                                      .suggestedPartiesListing
                                      ?.isEmpty ??
                                  true) {
                                Get.find<DiscoverSearchController>().getSuggestedSeeAllListing(
                                    pageType:
                                        PageTypeEnums.Political_Party.name.replaceAll("_", " "));
                              }
                              Get.toNamed(routeParties, arguments: true);
                            }
                          },
                          svg: AppAssets.partiesSvg,
                          heading: AppTexts.parties)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<UserController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(AppTexts.loginOrCreateAccountToProceed);
                            } else if (Get.find<UserController>().isLogin.isTrue) {
                              if (Get.find<DiscoverSearchController>()
                                      .suggestedVendorsListing
                                      ?.isEmpty ??
                                  true) {
                                Get.find<DiscoverSearchController>().getSuggestedSeeAllListing(
                                    pageType: PageTypeEnums.Business.name);
                              }
                              Get.toNamed(routeBusinessScreen);
                            }
                          },
                          svg: AppAssets.vendorSvg,
                          heading: AppTexts.vendors)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<UserController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(AppTexts.loginOrCreateAccountToProceed);
                            } else if (Get.find<UserController>().isLogin.isTrue) {
                              Get.find<IssuesController>().getIssuesListing();
                              Get.toNamed(routeIssuesScreen);
                            }
                          },
                          svg: AppAssets.issuesSvg,
                          heading: AppTexts.issues)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            Get.toNamed(routeGeneralMeeting);
                          },
                          svg: AppAssets.meetingSvg,
                          heading: AppTexts.meetings)),

                  // Expanded(
                  //     child: ProfileIconText(
                  //         onTap: () {
                  //           if (Get.find<UserController>().isGuest.isTrue) {
                  //             Util.showErrorSnackBar(AppTexts.loginOrCreateAccountToProceed);
                  //           } else if (Get.find<UserController>().isLogin.isTrue) {
                  //             // Get.find<UserController>()
                  //             //     .updateIsFromProfileJobBoard(true);
                  //             Get.toNamed(routeProfileJobBoard);
                  //           }
                  //         },
                  //         svg: AppAssets.jobBoardSvg,
                  //         heading: AppTexts.jobBoard)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<UserController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(AppTexts.loginOrCreateAccountToProceed);
                            } else if (Get.find<UserController>().isLogin.isTrue) {
                              Get.find<AppConfigController>().getAllCategoryApi();
                              Get.put(EventController());
                              Get.find<EventController>().userId =
                                  Get.find<UserController>().userModel.value.id!;
                              Get.find<EventController>().getEventsListingRequest(
                                  Get.find<EventController>().userId!,
                                  updatePage: false,
                                  isPublic: 0);
                              Get.find<EventController>()
                                  .goToEvents(Get.find<EventController>().userId!);
                            }
                          },
                          svg: AppAssets.eventSvg,
                          heading: AppTexts.event)),

                  // Expanded(
                  //     child: ProfileIconText(
                  //         onTap: () {
                  //           if (Get.find<UserController>().isGuest.isTrue) {
                  //             Util.showErrorSnackBar(AppTexts.loginOrCreateAccountToProceed);
                  //           } else if (Get.find<UserController>().isLogin.isTrue) {
                  //             Get.toNamed(
                  //               routeOrderListing,
                  //               arguments: false,
                  //             );
                  //           }
                  //         },
                  //         svg: AppAssets.orderSvg,
                  //         heading: AppTexts.orders)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<UserController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(AppTexts.loginOrCreateAccountToProceed);
                            } else if (Get.find<UserController>().isLogin.isTrue) {
                              Get.toNamed(
                                routeOrderListing,
                                arguments: false,
                              );
                            }
                          },
                          svg: AppAssets.orderSvg,
                          heading: AppTexts.orders)),
                  // Expanded(
                  //     child: ProfileIconText(
                  //         onTap: () {
                  //           if (Get.find<UserController>().isGuest.isTrue) {
                  //             Util.showErrorSnackBar(AppTexts.loginOrCreateAccountToProceed);
                  //           } else if (Get.find<UserController>().isLogin.isTrue) {
                  //             Get.find<AppConfigController>().getAllCategoryApi();
                  //             Get.put(EventController());
                  //             Get.find<EventController>().userId =
                  //                 Get.find<UserController>().userModel.value.id!;
                  //             Get.find<EventController>().getEventsListingRequest(
                  //                 Get.find<EventController>().userId!,
                  //                 updatePage: false,
                  //                 isPublic: 0);
                  //             Get.find<EventController>()
                  //                 .goToEvents(Get.find<EventController>().userId!);
                  //           }
                  //         },
                  //         svg: AppAssets.eventSvg,
                  //         heading: AppTexts.event)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            Get.toNamed(routeSettingScreen);
                          },
                          svg: AppAssets.settingsSvg,
                          heading: AppTexts.setting)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              // Row(
              //   children: [
              //     Expanded(
              //         child: Get.find<UserController>().isGuest.isFalse
              //             ? ProfileIconText(
              //                 onTap: () async {
              //                   Util.showLoading(AppTexts.pleaseWait);
              //                   Get.find<UserController>().logoutFromServerRequest();
              //                   // await Get.find<UserController>()
              //                   //     .updateIsGuest(false);
              //                   // await Get.find<UserController>()
              //                   //     .logoutLocally();
              //                   // Get.offAllNamed(routeSplash);
              //                 },
              //                 svg: AppAssets.logoutSvg,
              //                 heading: AppTexts.logout)
              //             : const SizedBox()),
              //     WidgetSpacer(
              //       width: 16.w,
              //     ),
              //     const Expanded(child: SizedBox())
              //   ],
              // ),
              WidgetSpacer(
                height: 28.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
