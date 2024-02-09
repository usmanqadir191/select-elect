import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/controller/member_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/common_radio_buttonn.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class PersonsTabs extends StatelessWidget {
  const PersonsTabs({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return GetBuilder<MemberController>(builder: (memberController) {
        return ListView(
          shrinkWrap: true,
          children: [
            CommonTextFieldNewWithLabel(
              outerLabelText: "",
              hintText: "Search person to add",
              autoFocused: false,
              showLabel: false,
              disableBorder: true,
              textInputAction: TextInputAction.next,
              prefixSvg: AppAssets.search,
              prefixPadding: EdgeInsets.only(
                left: 6.w,
              ),
              borderRadius: 0.r,
              capitalization: TextCapitalization.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
              onChanged: (value) {
                meetingController.searchKeyword.text = value ?? "";
                meetingController.update();
              },
              filled: true,
              fillColor: AppColors.generalBG1,
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  GestureDetector(
                    onTap: () {
                      if ((memberController.globalMemberList?.isNotEmpty ?? false) ||
                          (memberController.volunteersList?.isNotEmpty ?? false)) {
                        meetingController.selectAll.toggle();
                        meetingController.update();
                        if (meetingController.selectAll.isTrue) {
                          meetingController.listOfInvitedMember = [];
                          memberController.globalMemberList
                              ?.every((element) => element.isSelectedForInvites = true);
                          memberController.volunteersList
                              ?.every((element) => element.isSelectedForInvites = true);
                          meetingController.listOfInvitedMember!
                              .addAll(memberController.globalMemberList!);
                          meetingController.listOfInvitedMember!
                              .addAll(memberController.volunteersList!);
                        } else {
                          meetingController.listOfInvitedMember = [];
                          try {
                            memberController.globalMemberList?.every((element) {
                              element.isSelectedForInvites = false;
                              return true;
                            });
                            memberController.volunteersList?.every((element) {
                              element.isSelectedForInvites = false;
                              return true;
                            });
                            memberController.update();
                          } catch (e) {
                            log("Exception ${e.toString()}");
                          }
                        }
                        meetingController.update();
                        memberController.update();
                      }
                    },
                    child: Padding(
                      padding: EdgeInsets.only(top: 8.h, bottom: 4.h),
                      child: Row(
                        children: [
                          CommonRadioButton(selected: meetingController.selectAll.value),
                          WidgetSpacer(
                            width: 8.w,
                          ),
                          Text(
                            AppTexts.selectAll,
                            style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.members,
                    style: AppTextStyle.headingH6,
                  ),
                  if (memberController.globalMemberList == null)
                    const ListViewShimmer(
                      totalItems: 4,
                    )
                  else if (memberController.globalMemberList?.isEmpty ?? true)
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 30.h),
                        child: NoDataFound(
                            title: AppTexts.noMemberFoundTitle,
                            titleSize: 14.sp,
                            subTitle: AppTexts.youDontHaveAnyMember),
                      ),
                    )
                  else
                    ListView.builder(
                      itemCount: memberController.globalMemberList?.length ?? 0,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return meetingController.searchKeyword.text.isEmpty ||
                                (memberController.globalMemberList![index].firstName != null &&
                                    memberController.globalMemberList![index].firstName!
                                        .toLowerCase()
                                        .contains(
                                            meetingController.searchKeyword.text.toLowerCase()))
                            ? GestureDetector(
                                onTap: () {
                                  if (memberController
                                          .globalMemberList![index].isSelectedForInvites ==
                                      false) {
                                    memberController.globalMemberList![index].isSelectedForInvites =
                                        true;
                                    memberController.update();
                                    meetingController.addSelectedMemberToInviteesList(
                                        memberController.globalMemberList![index]);
                                  } else {
                                    memberController.globalMemberList![index].isSelectedForInvites =
                                        false;
                                    memberController.update();
                                    meetingController.addSelectedMemberToInviteesList(
                                        memberController.globalMemberList![index]);
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 12.h),
                                  child: Row(
                                    children: [
                                      CommonRadioButton(
                                          selected: memberController.globalMemberList![index]
                                                      .isSelectedForInvites ==
                                                  true
                                              ? true
                                              : false),
                                      WidgetSpacer(
                                        width: 16.w,
                                      ),
                                      ClipOval(
                                        child: CommonCacheNetworkLetter(
                                          imgUrl: addBaseUrlToImagePath(
                                              "${memberController.globalMemberList?[index].profileImage}"),
                                          width: 40.h,
                                          height: 40.h,
                                          errorImg: splitFullNameToFirstAndLastName(
                                              "${memberController.globalMemberList?[index].firstName ?? memberController.globalMemberList?[index].email}"),
                                          isPending: false,
                                        ),
                                      ),
                                      WidgetSpacer(
                                        width: 16.w,
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "${memberController.globalMemberList?[index].firstName != null && memberController.globalMemberList![index].firstName!.isNotEmpty ? ("${memberController.globalMemberList![index].firstName} ${memberController.globalMemberList![index].lastName}") : memberController.globalMemberList?[index].email}",
                                            style: AppTextStyle.bodySmallRegular,
                                          ),
                                          if (memberController.globalMemberList?[index].address !=
                                              null)
                                            Text(
                                              memberController.globalMemberList?[index].address ??
                                                  "",
                                              style: AppTextStyle.bodySmallRegular
                                                  .copyWith(color: AppColors.generalSecondary),
                                            ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              )
                            : const SizedBox();
                      },
                    ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.volunteers,
                    style: AppTextStyle.headingH6,
                  ),
                  if (memberController.volunteersList == null)
                    const ListViewShimmer(
                      totalItems: 4,
                    )
                  else if (memberController.volunteersList?.isEmpty ?? true)
                    Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 30.h),
                        child: NoDataFound(
                            title: AppTexts.noVolunteerFoundTitle,
                            titleSize: 14.sp,
                            subTitle: AppTexts.youDoNotHaveAnyVolunteer),
                      ),
                    )
                  else
                    ListView.builder(
                      itemCount: memberController.volunteersList?.length ?? 0,
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        return meetingController.searchKeyword.text.isEmpty ||
                                (memberController.volunteersList![index].firstName != null &&
                                    memberController.volunteersList![index].firstName!
                                        .toLowerCase()
                                        .contains(
                                            meetingController.searchKeyword.text.toLowerCase()))
                            ? GestureDetector(
                                onTap: () {
                                  if (memberController
                                          .volunteersList![index].isSelectedForInvites ==
                                      false) {
                                    memberController.volunteersList![index].isSelectedForInvites =
                                        true;
                                    memberController.update();
                                    meetingController.addSelectedMemberToInviteesList(
                                        memberController.volunteersList![index]);
                                  } else {
                                    memberController.volunteersList![index].isSelectedForInvites =
                                        false;
                                    memberController.update();
                                    meetingController.addSelectedMemberToInviteesList(
                                        memberController.volunteersList![index]);
                                  }
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(vertical: 12.h),
                                  child: Row(
                                    children: [
                                      CommonRadioButton(
                                          selected: memberController
                                                  .volunteersList![index].isSelectedForInvites ??
                                              false),
                                      WidgetSpacer(
                                        width: 16.w,
                                      ),
                                      ClipOval(
                                        child: CommonCacheNetworkLetter(
                                          imgUrl: addBaseUrlToImagePath(memberController
                                                  .volunteersList![index].profileImage ??
                                              ""),
                                          width: 40.h,
                                          height: 40.h,
                                          errorImg: splitFullNameToFirstAndLastName(
                                              "${memberController.volunteersList![index].firstName} ${memberController.volunteersList![index].lastName}"),
                                          isPending: false,
                                        ),
                                      ),
                                      WidgetSpacer(
                                        width: 16.w,
                                      ),
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            "${memberController.volunteersList![index].firstName} ${memberController.volunteersList![index].lastName}",
                                            style: AppTextStyle.bodySmallRegular,
                                          ),
                                          if (memberController
                                                  .volunteersList![index].address?.isNotEmpty ??
                                              false)
                                            Text(
                                              memberController.volunteersList![index].address ?? "",
                                              style: AppTextStyle.bodySmallRegular
                                                  .copyWith(color: AppColors.generalSecondary),
                                            ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              )
                            : const SizedBox();
                      },
                    ),
                ],
              ),
            ),
          ],
        );
      });
    });
  }
}
