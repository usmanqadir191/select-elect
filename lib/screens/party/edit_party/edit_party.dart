import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/divider/common_divider_light_color.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/admin_list_item.dart';
import 'package:select_elect/screens/politicians/components/edit_profile_of_list_item.dart';
import 'package:select_elect/utils/util.dart';

class EditPartyDetail extends StatelessWidget {
  const EditPartyDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      print(partyController.partyDetail?.page?.displayName);
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                    color: AppColors.primary100,
                    borderRadius: BorderRadius.circular(8.r)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          AppTexts.pagePrivacyPublic,
                          style: AppTextStyle.bodyNormalBold,
                        ),
                        Text(
                          AppTexts.turnOffToMakeYourPagePrivate,
                          style: AppTextStyle.bodySmallRegular
                              .copyWith(color: AppColors.generalSecondary),
                        ),
                      ],
                    ),
                    CupertinoSwitch(
                      value: partyController.partyISPublic.value,
                      onChanged: (val) {
                        partyController.updatePartyIsPublic(val);
                      },
                      activeColor: AppColors.primary,
                      thumbColor: Colors.white,
                      trackColor: AppColors.white,
                    ),
                  ],
                ),
              ),
              WidgetSpacer(
                height: 18.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppTexts.admins,
                    style: AppTextStyle.headingH6,
                  ),
                  MainButtonWithIcon(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    title: AppTexts.addAdmin,
                    textColor: AppColors.primary,
                    iconPath: AppAssets.addPrimary,
                    iconColor: AppColors.primary,
                    isBefore: true,
                    color: Colors.transparent,
                    onTap: () {
                      Util.addNewAdmin();
                    },
                    isActive: true,
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  )
                ],
              ),
              WidgetSpacer(
                height: 12.h,
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: 1,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.zero,
                itemBuilder: (context, index) {
                  return AdminListItem(
                    showIcon: true,
                    showBorder: true,
                    name:
                        "${Get.find<UserController>().userModel.value.firstName!} ${Get.find<UserController>().userModel.value.lastName!} (You)",
                    imageUrl: Get.find<UserController>()
                            .userModel
                            .value
                            .profileImage ??
                        "",
                    onTap: () {
                      Util().deleteAdmin();
                      // if (index == adminName.length - 1) {
                      //   Util().deleteAdmin();
                      // } else if (index == adminName.length - 2) {
                      //   Util().deleteAdmin();
                      // } else {
                      //   Util().deleteOwner();
                      // }
                    },
                    secondText: "Owner",
                  );
                },
              ),
              const CommonDividerLightColor(),
              // WidgetSpacer(
              //   height: 18.h,
              // ),
              // Row(
              //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
              //   children: [
              //     Text(
              //       AppTexts.admins,
              //       style: AppTextStyle.headingH6,
              //     ),
              //     MainButtonWithIcon(
              //       mainAxisAlignment: MainAxisAlignment.spaceAround,
              //       title: AppTexts.addAdmin,
              //       textColor: AppColors.primary,
              //       iconPath: AppAssets.addPrimary,
              //       iconColor: AppColors.primary,
              //       isBefore: true,
              //       color: Colors.transparent,
              //       onTap: () {
              //         // Util.addNewAdmin();
              //       },
              //       isActive: true,
              //       padding:
              //           EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              //     )
              //   ],
              // ),
              // WidgetSpacer(
              //   height: 12.h,
              // ),
              // ListView.builder(
              //   shrinkWrap: true,
              //   itemCount: adminName.length,
              //   physics: const NeverScrollableScrollPhysics(),
              //   padding: EdgeInsets.zero,
              //   itemBuilder: (context, index) {
              //     return AdminListItem(
              //       showIcon: true,
              //       showBorder: true,
              //       name: adminName[index],
              //       imageUrl: "",
              //       onTap: () {
              //         if (index == adminName.length - 1) {
              //           Util().deleteAdmin();
              //         } else if (index == adminName.length - 2) {
              //           Util().deleteAdmin();
              //         } else {
              //           Util().deleteOwner();
              //         }
              //       },
              //       secondText: adminPosition[index],
              //     );
              //   },
              // ),
              WidgetSpacer(
                height: 8.h,
              ),
              Text(
                "${AppTexts.editDetailsOf} ${partyController.partyDetail?.page?.name}",
                style: AppTextStyle.headingH6,
              ),
              EditProfileOfListItem(
                heading: partyController.isParty.isTrue
                    ? AppTexts.partyDetails
                    : AppTexts.organizationDetails,
                items: AppTexts.nameAboutMission,
                onTap: () {
                  if (partyController.isParty.isTrue) {
                    partyController.dataAssignmentToEditUpdatePartyDetail();
                    Get.toNamed(routePartyDetail, arguments: true);
                  } else {
                    partyController.dataAssignmentToEditUpdatePartyDetail();
                    Get.toNamed(routeOrganizationDetail, arguments: true);
                  }
                },
              ),
              EditProfileOfListItem(
                heading: AppTexts.contactInfo,
                items: AppTexts.emailPhoneLink,
                onTap: () {
                  partyController.dataAssignmentToEditUpdateContactInfo();
                  Get.toNamed(routePartyContactInfo, arguments: true);
                },
              ),
              if (partyController.isParty.isTrue)
                EditProfileOfListItem(
                  heading: AppTexts.manifesto,
                  items: AppTexts.uploadManifesto,
                  onTap: () {
                    Get.toNamed(routePartyUploadManifesto, arguments: true);
                  },
                ),
              if (partyController.isParty.isTrue)
                EditProfileOfListItem(
                  heading: AppTexts.positionOnIssues,
                  items: AppTexts.yourStanceOnDifferentPoliticalIssue,
                  onTap: () {
                    Get.find<CommonApiController>().getRelatedIssues(
                        partyController.partyDetail!.page!.id!);
                    Get.find<CommonApiController>().updateIssuesFunction(
                        partyController.partyDetail?.page?.positionOnIssues ??
                            [],
                        PageTypeEnums.Political_Party,
                        partyController.partyDetail!.page!.id!);
                    Get.toNamed(routePoliticianPositionIssues);
                  },
                ),
              if (partyController.partyDetail?.page?.isOfficial != 1)
                EditProfileOfListItem(
                  heading: AppTexts.verifyDocument,
                  items: AppTexts.makeYourPageOfficial,
                  onTap: () {
                    log("page document => ${partyController.partyDetail?.page?.pageDocument?.toJson()}");
                    if (partyController.partyDetail?.page?.pageDocument !=
                        null) {
                      partyController
                          .dataAssignmentToEditUpdateVerificationDocument(
                              partyController.partyDetail!.page!.pageDocument!);
                    }
                    Get.toNamed(routeVerifyPartyDocuments, arguments: true);
                  },
                ),
              WidgetSpacer(
                height: 16.h,
              ),
              Material(
                color: Colors.white,
                child: InkWell(
                  onTap: () {
                    Util.deletePoliticianPage(
                      partyController.isParty.isTrue
                          ? AppTexts.deletePartyPage
                          : AppTexts.deletePoliticianPage,
                      partyController.isParty.isTrue
                          ? AppTexts.deletePageWarning
                          : AppTexts.organizationDeleteWaning,
                      () {
                        Get.back();
                        partyController.deletedPageRequest(
                            partyController.partyDetail!.id!,
                            partyController.isParty.isTrue
                                ? PageTypeEnums.Political_Party.name
                                    .replaceAll("_", " ")
                                : PageTypeEnums.Organization.name,
                            isParty:
                                partyController.isParty.isTrue ? true : false);
                      },
                    );
                  },
                  child: Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.delete,
                        color: AppColors.statesError500,
                      ),
                      WidgetSpacer(
                        width: 8.w,
                      ),
                      Text(
                        partyController.isParty.isTrue
                            ? AppTexts.deletePartyPage
                            : AppTexts.deleteOrganizationPage,
                        style: AppTextStyle.bodySmallBold
                            .copyWith(color: AppColors.statesError500),
                      )
                    ],
                  ),
                ),
              ),
              WidgetSpacer(
                height: 68.h,
              ),
            ],
          ),
        ),
      );
    });
  }
}
