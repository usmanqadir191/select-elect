import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/common_volunteer_info.dart';
import 'package:select_elect/utils/extra_function.dart';

class VolunteerInfo extends StatelessWidget {
  final bool? isUser;
  final String? status;

  const VolunteerInfo({super.key, this.isUser = false, this.status});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StatesController>(builder: (statesController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(title: AppTexts.volunteerInfo, centerTitle: false),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
                width: double.infinity,
                decoration: BoxDecoration(
                    color: AppColors.primary100, borderRadius: BorderRadius.circular(8.r)),
                child: Column(
                  children: [
                    ClipOval(
                      child: CommonCacheNetworkLetter(
                        imgUrl: isUser!
                            ? statesController.selectedVolunteered?.page?.profileImage ?? ""
                            : statesController.selectedVolunteer?.userGlobal?.profileImage ?? "",
                        width: 100.h,
                        height: 100.h,
                        errorImg: isUser!
                            ? splitFullNameToFirstAndLastName(
                                statesController.selectedVolunteered?.page?.displayName ?? "")
                            : getFirstLetterOfNames(
                                statesController.selectedVolunteer!.userGlobal!.firstName!,
                                statesController.selectedVolunteer!.userGlobal!.lastName!),
                        errorImageSize: 25.sp,
                        isPending: false,
                      ),
                    ),
                    WidgetSpacer(
                      height: 8.h,
                    ),
                    Text(
                      isUser!
                          ? statesController.selectedVolunteered?.page?.displayName ?? ""
                          : "${statesController.selectedVolunteer!.userGlobal!.firstName!} ${statesController.selectedVolunteer!.userGlobal!.lastName!}",
                      style: AppTextStyle.headingsH5,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    // if (isUser!)
                    //   Row(
                    //     children: [
                    //       Expanded(
                    //         child: MainButton(
                    //             title: AppTexts.alreadyVolunteering,
                    //             isActive: true,
                    //             isOutlined: true,
                    //             titleStyle: AppTextStyle.bodySmallBold
                    //                 .copyWith(color: AppColors.generalPrimary),
                    //             onTap: () {}),
                    //       ),
                    //     ],
                    //   )
                    // else
                    statesController.selectedVolunteer != null
                        ? statesController.selectedVolunteer?.globalVolunteerModel?.status ==
                                "pending"
                            ? Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Expanded(
                                    child: MainButton(
                                        title: AppTexts.decline,
                                        isActive: true,
                                        isOutlined: true,
                                        titleStyle: AppTextStyle.bodySmallBold
                                            .copyWith(color: AppColors.generalPrimary),
                                        onTap: () {
                                          Get.put(CommonApiController());
                                          Get.find<CommonApiController>()
                                              .acceptOrRejectVolunteerRequest(
                                                  statesController.selectedVolunteer
                                                          ?.globalVolunteerModel?.pageId
                                                          .toString() ??
                                                      "",
                                                  "inactive",
                                                  statesController.selectedVolunteer?.userGlobal?.id
                                                          ?.toString() ??
                                                      "");
                                        }),
                                  ),
                                  // if (statesController
                                  //         .selectedVolunteer?.globalVolunteerModel?.status !=
                                  //     "active")
                                  Expanded(
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        WidgetSpacer(
                                          width: 8.w,
                                        ),
                                        Expanded(
                                          child: MainButton(
                                              title: AppTexts.approve,
                                              isActive: true,
                                              width: Get.width,
                                              titleStyle: AppTextStyle.bodySmallBold
                                                  .copyWith(color: AppColors.background),
                                              onTap: () {
                                                Get.put(CommonApiController());
                                                Get.find<CommonApiController>()
                                                    .acceptOrRejectVolunteerRequest(
                                                        statesController.selectedVolunteer
                                                                ?.globalVolunteerModel?.pageId
                                                                .toString() ??
                                                            "",
                                                        "active",
                                                        statesController
                                                                .selectedVolunteer?.userGlobal?.id
                                                                ?.toString() ??
                                                            "");
                                              }),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              )
                            : statesController.selectedVolunteer?.globalVolunteerModel?.status ==
                                    "active"
                                ? MainButton(
                                    title: AppTexts.removeVolunteer,
                                    isActive: true,
                                    isOutlined: true,
                                    width: Get.width,
                                    titleStyle: AppTextStyle.bodySmallBold
                                        .copyWith(color: AppColors.generalPrimary),
                                    onTap: () {
                                      Get.put(CommonApiController());
                                      Get.find<CommonApiController>()
                                          .acceptOrRejectVolunteerRequest(
                                              statesController.selectedVolunteer
                                                      ?.globalVolunteerModel?.pageId
                                                      .toString() ??
                                                  "",
                                              "inactive",
                                              statesController.selectedVolunteer?.userGlobal?.id
                                                      ?.toString() ??
                                                  "");
                                    })
                                : MainButton(
                                    title: AppTexts.activate,
                                    isActive: true,
                                    width: Get.width,
                                    isOutlined: false,
                                    titleStyle:
                                        AppTextStyle.bodySmallBold.copyWith(color: AppColors.white),
                                    onTap: () {
                                      Get.put(CommonApiController());
                                      Get.find<CommonApiController>()
                                          .acceptOrRejectVolunteerRequest(
                                              statesController.selectedVolunteer
                                                      ?.globalVolunteerModel?.pageId
                                                      .toString() ??
                                                  "",
                                              "active",
                                              statesController.selectedVolunteer?.userGlobal?.id
                                                      ?.toString() ??
                                                  "");
                                    })
                        : statesController.selectedVolunteered != null
                            ? statesController.selectedVolunteered?.globalVolunteerModel?.status ==
                                        "pending" ||
                                    statesController
                                            .selectedVolunteered?.globalVolunteerModel?.status ==
                                        "active"
                                ? MainButton(
                                    title: AppTexts.alreadyVolunteering,
                                    isActive: true,
                                    width: Get.width,
                                    isOutlined: true,
                                    titleStyle: AppTextStyle.bodySmallBold
                                        .copyWith(color: AppColors.generalPrimary),
                                    onTap: () {})
                                : statesController
                                            .selectedVolunteered?.globalVolunteerModel?.status ==
                                        "inactive"
                                    ? MainButton(
                                        title: AppTexts.decline,
                                        isActive: true,
                                        width: Get.width,
                                        isOutlined: true,
                                        titleStyle: AppTextStyle.bodySmallBold
                                            .copyWith(color: AppColors.generalPrimary),
                                        onTap: () {})
                                    : const SizedBox()
                            : const SizedBox()
                  ],
                ),
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              CommonVolunteerInfo(
                heading: AppTexts.email,
                value: isUser!
                    ? (Get.find<UserController>().userModel.value.email ?? AppTexts.notAvailable)
                    : (statesController.selectedVolunteer?.userGlobal?.email ??
                        AppTexts.notAvailable),
                isShowArrow: isUser!
                    ? (Get.find<UserController>().userModel.value.email != null ? true : false)
                    : (statesController.selectedVolunteer?.userGlobal?.email != null
                        ? true
                        : false),
                onTap: () async {
                  if (isUser!) {
                    if (Get.find<UserController>().userModel.value.email != null &&
                        Get.find<UserController>().userModel.value.email!.isNotEmpty) {
                      await sendEmail(
                          "${Get.find<UserController>().userModel.value.email}", "", "");
                    }
                  } else {
                    if (statesController.selectedVolunteer?.userGlobal?.email != null &&
                        statesController.selectedVolunteer!.userGlobal!.email!.isNotEmpty) {
                      await sendEmail(
                          "${statesController.selectedVolunteer?.userGlobal?.email}", "", "");
                    }
                  }
                },
              ),
              CommonVolunteerInfo(
                onTap: () async {
                  if (isUser!) {
                    if (Get.find<UserController>().userModel.value.email != null &&
                        Get.find<UserController>().userModel.value.email!.isNotEmpty) {
                      await sendEmail(
                          "${Get.find<UserController>().userModel.value.email}", "Subject", "");
                    }
                  } else {
                    if (statesController.selectedVolunteer?.userGlobal?.phoneNumber != null &&
                        statesController.selectedVolunteer!.userGlobal!.phoneNumber!.isNotEmpty) {
                      await sendEmail("${statesController.selectedVolunteer?.userGlobal?.email}",
                          "Subject", "");
                    }
                  }
                },
                heading: AppTexts.phoneNumber,
                value: isUser!
                    ? Get.find<UserController>().userModel.value.phoneNumber ??
                        AppTexts.notAvailable
                    : (statesController.selectedVolunteer?.userGlobal?.phoneNumber ??
                        AppTexts.notAvailable),
                isShowArrow: isUser!
                    ? (Get.find<UserController>().userModel.value.phoneNumber != null
                        ? true
                        : false)
                    : (statesController.selectedVolunteer?.userGlobal?.phoneNumber != null
                        ? true
                        : false),
              ),
              if (statesController.selectedVolunteer != null)
                if (statesController.selectedVolunteer!.globalVolunteerModel != null)
                  CommonVolunteerInfo(
                      onTap: () {},
                      heading: AppTexts.volunteerType,
                      value: formatVolunteerTypesToSingleString(isUser!
                          ? statesController
                              .selectedVolunteered!.globalVolunteerModel!.volunteerWorkTypes!
                          : statesController
                              .selectedVolunteer!.globalVolunteerModel!.volunteerWorkTypes!),
                      isShowArrow: false),
              if (statesController.selectedVolunteered != null)
                if (statesController.selectedVolunteered!.globalVolunteerModel != null)
                  CommonVolunteerInfo(
                      onTap: () {},
                      heading: AppTexts.volunteerType,
                      value: formatVolunteerTypesToSingleString(isUser!
                          ? statesController
                              .selectedVolunteered!.globalVolunteerModel!.volunteerWorkTypes!
                          : statesController
                              .selectedVolunteer!.globalVolunteerModel!.volunteerWorkTypes!),
                      isShowArrow: false),
              CommonVolunteerInfo(
                  heading: AppTexts.message,
                  value: isUser!
                      ? statesController.selectedVolunteered?.globalVolunteerModel?.message ??
                          "No message available"
                      : statesController.selectedVolunteer!.globalVolunteerModel?.message ??
                          "No message available",
                  isShowArrow: false),
            ],
          ),
        ),
      );
    });
  }
}
