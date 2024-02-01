import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/member_controller.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/shimmer/member_invite_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class MemberInvitationFromNotification extends StatelessWidget {
  const MemberInvitationFromNotification({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: partyController.partyDetail == null
              ? const MemberInviteShimmer()
              : Column(
                  children: [
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    Text(
                      partyController.isParty.isTrue
                          ? AppTexts.youAreInvitedToBecomeAMember
                          : AppTexts.youAreInvitedToBecomeAMemberOrg,
                      style: AppTextStyle.headingH6,
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    Container(
                      width: double.infinity,
                      padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                      decoration: BoxDecoration(
                          color: AppColors.primary100, borderRadius: BorderRadius.circular(8.r)),
                      child: Column(
                        children: [
                          ClipOval(
                            child: CommonCacheNetworkLetter(
                              imgUrl: addBaseUrlToImagePath(
                                  "${partyController.partyDetail?.page?.profileImage}"),
                              width: 100.h,
                              height: 100.h,
                              errorImg: splitFullNameToFirstAndLastName(
                                  "${partyController.partyDetail?.page?.name}"),
                              isPending: false,
                              errorImageSize: 32.sp,
                            ),
                          ),
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          if (partyController.partyDetail != null &&
                              partyController.partyDetail!.page!.partyAffiliationId != null)
                            Text(
                              Get.find<AppConfigController>().getPartyNameFromId(
                                  partyController.partyDetail?.page?.partyAffiliationId ?? 0),
                              style: AppTextStyle.captionBold.copyWith(color: AppColors.primary),
                            ),
                          Text(
                            partyController.partyDetail?.page?.name ?? "",
                            style: AppTextStyle.headingsH5,
                          ),
                          if (partyController.partyDetail?.level?.name != null)
                            Text(
                              partyController.partyDetail?.level?.name ?? "",
                              style: AppTextStyle.bodyNormalMedium,
                            ),
                          if (partyController.partyDetail?.state?.state != null ||
                              partyController.partyDetail?.county != null)
                            Text(
                              "${partyController.partyDetail?.state?.state ?? ""} ${(partyController.partyDetail?.county != null && partyController.partyDetail!.county!.countyName!.isNotEmpty) && (partyController.partyDetail?.state != null && partyController.partyDetail!.state!.state!.isNotEmpty) ? " · " : ""} ${partyController.partyDetail?.county?.countyName ?? ""}",
                              style: AppTextStyle.captionRegular
                                  .copyWith(color: AppColors.generalSecondary),
                            ),
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          if (partyController.partyDetail?.page?.memberStatus == "pending")
                            Row(
                              children: [
                                Expanded(
                                  child: MainButton(
                                    title: AppTexts.decline,
                                    isActive: true,
                                    isOutlined: true,
                                    textColor: AppColors.generalPrimary,
                                    onTap: () {
                                      Get.put(MemberController(isPrivate: false.obs));
                                      Get.find<MemberController>().memberStatusUpdateRequest(
                                          partyController.partyDetail?.page?.id.toString() ?? "",
                                          Get.find<NotificationController>()
                                                  .myNotificationModel
                                                  ?.modelId
                                                  .toString() ??
                                              Get.find<UserController>()
                                                  .userModel
                                                  .value
                                                  .id
                                                  .toString(),
                                          "rejected");
                                    },
                                  ),
                                ),
                                WidgetSpacer(
                                  width: 8.w,
                                ),
                                Expanded(
                                  child: MainButton(
                                    title: AppTexts.accept,
                                    isActive: true,
                                    onTap: () {
                                      Get.put(MemberController(isPrivate: false.obs));
                                      Get.find<MemberController>().memberStatusUpdateRequest(
                                          partyController.partyDetail?.page?.id.toString() ?? "",
                                          Get.find<NotificationController>()
                                                  .myNotificationModel
                                                  ?.modelId
                                                  .toString() ??
                                              Get.find<UserController>()
                                                  .userModel
                                                  .value
                                                  .id
                                                  .toString(),
                                          "accepted");
                                    },
                                  ),
                                ),
                              ],
                            )
                          else if (partyController.partyDetail?.page?.memberStatus == "accepted")
                            MainButton(
                                title: AppTexts.memberRequestAccepted,
                                isActive: true,
                                isOutlined: true,
                                width: Get.width,
                                titleStyle: AppTextStyle.bodySmallBold
                                    .copyWith(color: AppColors.generalPrimary),
                                onTap: () {})
                          else if (partyController.partyDetail?.page?.memberStatus == "rejected")
                            MainButton(
                                title: AppTexts.memberRequestRejected,
                                isActive: true,
                                isOutlined: true,
                                width: Get.width,
                                titleStyle: AppTextStyle.bodySmallBold
                                    .copyWith(color: AppColors.generalPrimary),
                                onTap: () {}),
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          MainButton(
                            title: partyController.isParty.isTrue
                                ? AppTexts.viewParty
                                : AppTexts.viewOrganization,
                            isActive: true,
                            width: Get.width,
                            color: AppColors.secondary500,
                            onTap: () {
                              if (Get.previousRoute != routeViewPartyScreen) {
                                if (partyController.isParty.isTrue) {
                                  partyController.isPublic.value = true;
                                  Get.toNamed(routeViewPartyScreen, arguments: false);
                                  Get.find<PartyController>().updateIsParty(true);
                                } else {
                                  partyController.isPublic.value = true;
                                  Get.toNamed(routeViewPartyScreen, arguments: false);
                                  Get.find<PartyController>().updateIsParty(false);
                                }
                              } else {
                                Get.back();
                              }
                            },
                          ),
                        ],
                      ),
                    )
                  ],
                ),
        ),
      );
    });
  }
}
