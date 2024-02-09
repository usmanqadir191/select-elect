import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/common_radio_buttonn.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class InviteesTab extends StatelessWidget {
  const InviteesTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return ListView(
        shrinkWrap: true,
        children: [
          CommonTextFieldNewWithLabel(
            controller: meetingController.searchKeyword,
            outerLabelText: "",
            hintText: "Search person to add",
            autoFocused: false,
            showLabel: false,
            disableBorder: true,
            textInputAction: TextInputAction.next,
            prefixSvg: AppAssets.search,
            prefixPadding: EdgeInsets.only(
              left: 4.w,
            ),
            borderRadius: 0.r,
            capitalization: TextCapitalization.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 90.w, vertical: 12.h),
            onSaved: (value) {
              //authenticationController.updateUserLocaleModel(value, UserDataEnums.email);
            },
            validator: (value) {
              return null;
            },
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
          if (meetingController.listOfInvitedMember != null &&
              meetingController.listOfInvitedMember!.isNotEmpty)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.members,
                    style: AppTextStyle.headingH6,
                  ),
                  ListView.builder(
                    itemCount: meetingController.listOfInvitedMember?.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return meetingController.searchKeyword.text.isEmpty ||
                              (meetingController.listOfInvitedMember![index].firstName != null &&
                                  meetingController.listOfInvitedMember![index].firstName!
                                      .toLowerCase()
                                      .contains(meetingController.searchKeyword.text.toLowerCase()))
                          ? GestureDetector(
                              onTap: () {
                                if (meetingController
                                        .listOfInvitedMember![index].isSelectedForInvites ==
                                    false) {
                                  meetingController
                                      .listOfInvitedMember![index].isSelectedForInvites = true;
                                  meetingController.update();
                                  meetingController.addSelectedMemberToInviteesList(
                                      meetingController.listOfInvitedMember![index]);
                                } else {
                                  meetingController
                                      .listOfInvitedMember![index].isSelectedForInvites = false;
                                  meetingController.update();
                                  meetingController.addSelectedMemberToInviteesList(
                                      meetingController.listOfInvitedMember![index]);
                                }
                              },
                              child: Container(
                                padding: EdgeInsets.symmetric(vertical: 12.h),
                                child: Row(
                                  children: [
                                    CommonRadioButton(
                                        selected: meetingController.listOfInvitedMember![index]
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
                                            "${meetingController.listOfInvitedMember?[index].profileImage}"),
                                        width: 40.h,
                                        height: 40.h,
                                        errorImg: splitFullNameToFirstAndLastName(
                                            "${meetingController.listOfInvitedMember?[index].firstName ?? meetingController.listOfInvitedMember?[index].email}"),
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
                                          "${meetingController.listOfInvitedMember?[index].firstName != null && meetingController.listOfInvitedMember![index].firstName!.isNotEmpty ? ("${meetingController.listOfInvitedMember![index].firstName} ${meetingController.listOfInvitedMember![index].lastName}") : meetingController.listOfInvitedMember?[index].email}",
                                          style: AppTextStyle.bodySmallRegular,
                                        ),
                                        if (meetingController.listOfInvitedMember?[index].address !=
                                            null)
                                          Text(
                                            meetingController.listOfInvitedMember?[index].address ??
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
                ],
              ),
            )
          else
            const NoDataFound(title: "Please Select Persons first", subTitle: "")
        ],
      );
    });
  }
}
