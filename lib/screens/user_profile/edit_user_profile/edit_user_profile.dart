import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/divider/common_divider_light_color.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/user_profile/components/edit_profile_detail.dart';
import 'package:select_elect/screens/user_profile/components/edit_profile_header.dart';
import 'package:select_elect/utils/extra_function.dart';

class EditUserProfile extends StatelessWidget {
  final int index;

  const EditUserProfile({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserController>(builder: (userController) {
      return Scaffold(
        backgroundColor: AppColors.background,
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
                          AppTexts.profilePrivacyPublic,
                          style: AppTextStyle.bodyNormalBold,
                        ),
                        Text(
                          AppTexts.turnOffToMakeYourProfilePrivate,
                          style: AppTextStyle.bodySmallRegular
                              .copyWith(color: AppColors.generalSecondary),
                        ),
                      ],
                    ),
                    CupertinoSwitch(
                      value: userController.isProfilePublic.value,
                      onChanged: (val) {
                        userController.updateProfilePrivacy(val);
                      },
                      activeColor: AppColors.primary,
                      thumbColor: Colors.white,
                      trackColor: AppColors.white,
                    ),
                  ],
                ),
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              EditProfileHeader(
                  header: AppTexts.profilePicture,
                  onTap: Get.find<UserController>().pickProfilePicture),
              Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 12.h),
                  child: CommonCacheNetworkLetter(
                      imgUrl: userController.userModel.value.profileImage ?? "",
                      errorImg: getFirstLetterOfNames(
                          userController.userModel.value.firstName ?? "",
                          userController.userModel.value.lastName ?? ""),
                      errorImageSize: 35.sp,
                      height: 100.h,
                      width: 100.h),
                ),
              ),
              const CommonDividerLightColor(),
              EditProfileHeader(
                header: AppTexts.coverPhoto,
                onTap: Get.find<UserController>().pickCoverPicture,
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: SizedBox(
                    width: double.infinity,
                    height: 160.h,
                    child: CachedNetworkImage(
                      imageUrl: userController.userModel.value.coverImage ?? "",
                      fit: BoxFit.cover,
                      progressIndicatorBuilder:
                          (context, url, downloadProgress) => Container(
                              color: AppColors.generalPlaceHolder,
                              child: const Center(
                                  child: CircularProgressIndicator.adaptive())),
                      errorWidget: (context, url, error) => Image.asset(
                        AppAssets.coverImage,
                        height: 160.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ),
              const CommonDividerLightColor(),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EditProfileHeader(
                      header: AppTexts.about,
                      onTap: () {
                        userController.userProfileUpdateDataAssignment();
                        Get.toNamed(routeEditUserAbout);
                      }),
                  GetBuilder<UserController>(builder: (userController) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (userController.userModel.value.about != null &&
                            (userController.userModel.value.about?.isNotEmpty ??
                                false))
                          GeneralExpandableText(
                            onTap: () {
                              userController.updateUserAboutSeeMore();
                            },
                            max:
                                (userController.userModel.value.about?.length ??
                                            0) >
                                        150
                                    ? 0.4
                                    : 1,
                            lessOnTap: userController.updateUserAboutSeeMore,
                            isExpanded: userController.isSeeMoreAbout.value,
                            text: userController.userModel.value.about ?? "",
                            lineHeight: 1.5,
                          ),
                      ],
                    );
                  }),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                ],
              ),
              const CommonDividerLightColor(),
              EditProfileHeader(
                  header: AppTexts.details,
                  onTap: () {
                    userController.userProfileUpdateDataAssignment();
                    Get.toNamed(routeEditUserDetail);
                  }),
              if (userController.userModel.value.dob?.isNotEmpty ?? false)
                EditProfileDetail(
                  iconUrl: AppAssets.cakeSvg,
                  mainText: userController.userModel.value.dob ?? "",
                ),
              if (userController.userModel.value.address?.isNotEmpty ?? false)
                EditProfileDetail(
                  iconUrl: AppAssets.marker,
                  mainText: userController.userModel.value.address ?? "",
                ),
              if (userController.userModel.value.gender?.isNotEmpty ?? false)
                EditProfileDetail(
                  iconUrl: AppAssets.personSvg,
                  mainText: userController.userModel.value.gender ?? "",
                ),
              if (Get.find<AppConfigController>().getPartyNameFromId(
                      userController.userModel.value.partyAffiliationId ?? 0) !=
                  "")
                EditProfileDetail(
                  iconUrl: AppAssets.partyIcon,
                  mainText: Get.find<AppConfigController>().getPartyNameFromId(
                      userController.userModel.value.partyAffiliationId!),
                ),
              const CommonDividerLightColor(),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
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
                      AppTexts.deleteYourAccount,
                      style: AppTextStyle.bodySmallBold
                          .copyWith(color: AppColors.statesError500),
                    ),
                  ],
                ),
              ),
              WidgetSpacer(
                height: 30.h,
              ),
            ],
          ),
        ),
      );
    });
  }
}
