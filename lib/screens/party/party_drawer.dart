import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/volunteers_data_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/common_drawer_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PartyDrawer extends StatelessWidget {
  final bool? isPrivate;
  const PartyDrawer({
    super.key,
    this.isPrivate,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
        color: AppColors.white,
        padding: EdgeInsets.zero,
        position: PopupMenuPosition.under,
        constraints: BoxConstraints.expand(width: Get.width, height: 260),
        offset: Offset.zero,
        elevation: 10,
        icon: SvgPicture.asset(AppAssets.gridSvg),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadius8)),
        itemBuilder: (context) {
          return [
            PopupMenuItem<int>(
                value: 1,
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // CommonDrawerWidget(
                          //     heading: AppTexts.jobBoard,
                          //     iconSvg: AppAssets.jobBoardSvg,
                          //     onTap: () {
                          //       Get.toNamed(routeMangeJobBoard)!
                          //           .then((value) => Navigator.pop(context));
                          //     }),
                          // SizedBox(
                          //   width: 30.w,
                          // ),
                          CommonDrawerWidget(
                              heading: AppTexts.event,
                              iconSvg: AppAssets.eventSvg,
                              onTap: () {
                                Get.back();
                                Get.find<AppConfigController>().getAllCategoryApi();
                                Get.put(EventController());
                                Get.find<EventController>().userId =
                                    Get.find<PartyController>().partyDetail!.page!.user!.id!;
                                Get.find<EventController>().getEventsListingRequest(
                                    Get.find<EventController>().userId!,
                                    updatePage: false,
                                    isPublic: 0);
                                Get.find<EventController>().goToEvents(
                                    Get.find<EventController>().userId!,
                                    isPage: true,
                                    isPublic:
                                        Get.find<PartyController>().partyDetail?.page?.createdBy !=
                                                Get.find<UserController>().userModel.value.id
                                            ? 1
                                            : 0);
                              }),
                          SizedBox(
                            width: 30.w,
                          ),
                          CommonDrawerWidget(
                              heading: AppTexts.volunteers,
                              iconSvg: AppAssets.volunteerSvg,
                              onTap: () {
                                Get.back();
                                Get.find<VolunteersDataController>()
                                    .partyOrganizationVolunteersCountOnTap(
                                  Get.find<PartyController>().partyDetail!.page!,
                                  isPrivateView: true,
                                  isFromDrawer: true,
                                );
                              }),
                          SizedBox(
                            width: 30.w,
                          ),
                          CommonDrawerWidget(
                              heading: AppTexts.members,
                              iconSvg: AppAssets.memberSvg,
                              onTap: () {
                                Navigator.of(context).pop();
                                Get.toNamed(routeMemberListing);
                              }),

                          // CommonDrawerWidget(
                          //     heading: AppTexts.ads, iconSvg: AppAssets.adSvg, onTap: () {}),
                        ],
                      ),
                    ),
                    WidgetSpacer(
                      height: 32.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // CommonDrawerWidget(
                          //     heading: AppTexts.volunteers,
                          //     iconSvg: AppAssets.volunteerSvg,
                          //     onTap: () {
                          //       Get.back();
                          //       Get.find<VolunteersDataController>()
                          //           .partyOrganizationVolunteersCountOnTap(
                          //         Get.find<PartyController>().partyDetail!.page!,
                          //         isPrivateView: true,
                          //         isFromDrawer: true,
                          //       );
                          //     }),
                          // SizedBox(
                          //   width: 30.w,
                          // ),

                          CommonDrawerWidget(
                              heading: AppTexts.meetings,
                              iconSvg: AppAssets.meetingSvg,
                              onTap: () {
                                Navigator.of(context).pop();
                                Get.toNamed(routeMeetingScreen, arguments: isPrivate);
                              }),
                          SizedBox(
                            width: 30.w,
                          ),
                          CommonDrawerWidget(
                              heading: AppTexts.editProfile,
                              iconSvg: AppAssets.editProfileSvg,
                              onTap: () {
                                if (Get.find<PartyController>().isParty.isTrue) {
                                  Get.toNamed(routeEditPartyProfile)!.then((value) {
                                    Navigator.of(context).pop();
                                  });
                                } else {
                                  Get.find<PartyController>().updateIsParty(false);
                                  Get.toNamed(routeEditPartyProfile)!.then((value) {
                                    Navigator.of(context).pop();
                                  });
                                }
                              }),
                          SizedBox(
                            width: 30.w,
                          ),
                          const Expanded(child: SizedBox())
                        ],
                      ),
                    ),
                    // WidgetSpacer(
                    //   height: 32.h,
                    // ),
                    // Padding(
                    //   padding: EdgeInsets.symmetric(horizontal: 16.w),
                    //   child: Row(
                    //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //     children: [
                    //       CommonDrawerWidget(
                    //           heading: AppTexts.editProfile,
                    //           iconSvg: AppAssets.editProfileSvg,
                    //           onTap: () {
                    //             if (Get.find<PartyController>().isParty.isTrue) {
                    //               Get.toNamed(routeEditPartyProfile)!.then((value) {
                    //                 Navigator.of(context).pop();
                    //               });
                    //             } else {
                    //               Get.find<PartyController>().updateIsParty(false);
                    //               Get.toNamed(routeEditPartyProfile)!.then((value) {
                    //                 Navigator.of(context).pop();
                    //               });
                    //             }
                    //           }),
                    //       SizedBox(
                    //         width: 30.w,
                    //       ),
                    //       const Expanded(child: SizedBox()),
                    //       SizedBox(
                    //         width: 30.w,
                    //       ),
                    //       const Expanded(child: SizedBox())
                    //     ],
                    //   ),
                    // ),
                  ],
                )),
          ];
        },
        onSelected: (value) {});
  }
}
