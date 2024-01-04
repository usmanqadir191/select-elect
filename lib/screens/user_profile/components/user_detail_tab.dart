import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/divider/common_divider_light_color.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/user_profile/components/edit_profile_detail.dart';

class UserDetailTab extends StatelessWidget {
  final int index;
  const UserDetailTab({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: GetBuilder<ProfileViewController>(builder: (profileViewCon) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 12.h,
                ),
                if (profileViewCon.userProfileDetailsList[index].userGlobal?.about != null &&
                    (profileViewCon.userProfileDetailsList[index].userGlobal?.about?.isNotEmpty ??
                        false))
                  Text(
                    AppTexts.about,
                    style: AppTextStyle.headingH6,
                  ),
                if (profileViewCon.userProfileDetailsList[index].userGlobal?.about != null &&
                    (profileViewCon.userProfileDetailsList[index].userGlobal?.about?.isNotEmpty ??
                        false))
                  WidgetSpacer(
                    height: 12.h,
                  ),
                if (profileViewCon.userProfileDetailsList[index].userGlobal?.about != null &&
                    (profileViewCon.userProfileDetailsList[index].userGlobal?.about?.isNotEmpty ??
                        false))
                  GeneralExpandableText(
                    onTap: () {
                      profileViewCon.updateUserAboutSeeMore(index);
                    },
                    lessOnTap: () {
                      profileViewCon.updateUserAboutSeeMore(index);
                    },
                    isExpanded: profileViewCon.userProfileDetailsList[index].isSeeMoreAbout,
                    text: profileViewCon.userProfileDetailsList.last.userGlobal?.about ?? "",
                    lineHeight: 1.5,
                  ),
                if (profileViewCon.userProfileDetailsList[index].userGlobal?.about != null &&
                    (profileViewCon.userProfileDetailsList[index].userGlobal?.about?.isNotEmpty ??
                        false))
                  WidgetSpacer(
                    height: 12.h,
                  ),
                if (profileViewCon.userProfileDetailsList[index].userGlobal?.about != null &&
                    (profileViewCon.userProfileDetailsList[index].userGlobal?.about?.isNotEmpty ??
                        false))
                  const CommonDividerLightColor(),
                WidgetSpacer(
                  height: 12.h,
                ),
                Text(
                  AppTexts.details,
                  style: AppTextStyle.headingH6,
                ),
                if (profileViewCon.userProfileDetailsList[index].userGlobal?.dob?.isNotEmpty ??
                    false)
                  EditProfileDetail(
                    iconUrl: AppAssets.cakeSvg,
                    mainText: profileViewCon.userProfileDetailsList[index].userGlobal?.dob ?? "",
                  ),
                if (profileViewCon.userProfileDetailsList[index].userGlobal?.address?.isNotEmpty ??
                    false)
                  EditProfileDetail(
                    iconUrl: AppAssets.marker,
                    mainText:
                        profileViewCon.userProfileDetailsList[index].userGlobal?.address ?? "",
                  ),
                if (profileViewCon.userProfileDetailsList[index].userGlobal?.gender?.isNotEmpty ??
                    false)
                  EditProfileDetail(
                    iconUrl: AppAssets.personSvg,
                    mainText: profileViewCon.userProfileDetailsList[index].userGlobal?.gender ?? "",
                  ),
                if (Get.find<AppConfigController>().getPartyNameFromId(profileViewCon
                            .userProfileDetailsList[index].userGlobal?.partyAffiliationId ??
                        0) !=
                    "")
                  EditProfileDetail(
                    iconUrl: AppAssets.partyIcon,
                    mainText: Get.find<AppConfigController>().getPartyNameFromId(profileViewCon
                        .userProfileDetailsList[index].userGlobal!.partyAffiliationId!),
                  ),
                if ((profileViewCon.userProfileDetailsList[index].userGlobal?.dob?.isEmpty ??
                        false) &&
                    (profileViewCon.userProfileDetailsList[index].userGlobal?.about?.isEmpty ??
                        false) &&
                    (profileViewCon.userProfileDetailsList[index].userGlobal?.address?.isEmpty ??
                        false) &&
                    (profileViewCon.userProfileDetailsList[index].userGlobal?.gender?.isEmpty ??
                        false))
                  SizedBox(
                    height: 150.h,
                    child: const Center(
                      child: NoDataFound(
                        title: AppTexts.noDataFound,
                        subTitle: "Go to edit profile to add information",
                      ),
                    ),
                  )
              ],
            );
          }),
        ),
      ],
    );
  }
}
