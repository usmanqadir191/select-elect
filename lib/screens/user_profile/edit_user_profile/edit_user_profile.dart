import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/user_profile/components/edit_profile_detail.dart';
import 'package:select_elect/screens/user_profile/components/edit_profile_header.dart';
import 'package:select_elect/utils/util.dart';

class EditUserProfile extends StatelessWidget {
  const EditUserProfile({super.key});

  @override
  Widget build(BuildContext context) {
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
                    value: true,
                    onChanged: (val) {
                      //  partyController.updatePartyIsPublic(val);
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
                onTap: () {
                  Util.editProfilePicture(AppTexts.editProfilePicture, () {
                    //TODO of edit profile photo camera on tap
                  }, () {
                    //TODO of edit profile photo gallery on tap
                  });
                }),
            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 12.h),
                child: CommonCacheNetworkLetter(
                    imgUrl:
                        "https://images.unsplash.com/photo-1575936123452-b67c3203c357?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=1470&q=80",
                    height: 100.h,
                    width: 100.h),
              ),
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            EditProfileHeader(
                header: AppTexts.coverPhoto,
                onTap: () {
                  Util.editProfilePicture(AppTexts.editCoverPicture, () {
                    //TODO of edit cover photo camera on tap
                  }, () {
                    //TODO of edit cover photo gallery on tap
                  });
                }),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(8.r),
                child: SizedBox(
                  width: double.infinity,
                  height: 160.h,
                  child: CachedNetworkImage(
                    imageUrl: "",
                    fit: BoxFit.cover,
                    progressIndicatorBuilder:
                        (context, url, downloadProgress) =>
                            const CircularProgressIndicator.adaptive(),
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
            WidgetSpacer(
              height: 16.h,
            ),
            EditProfileHeader(
                header: AppTexts.about,
                onTap: () {
                  Get.toNamed(routeEditUserAbout);
                }),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              child: Text(
                "No information added, o information added, o information added, o information added",
                style: AppTextStyle.bodyNormalRegular,
              ),
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            EditProfileHeader(
                header: AppTexts.details,
                onTap: () {
                  Get.toNamed(routeEditUserDetail);
                }),
            const EditProfileDetail(
              iconUrl: AppAssets.cakeSvg,
              mainText: "Nov 20, 1942",
            ),
            const EditProfileDetail(
              iconUrl: AppAssets.marker,
              mainText:
                  "1600 Pennsylvania Avenue, Northwest, Washington, 20500",
            ),
            const EditProfileDetail(
              iconUrl: AppAssets.personSvg,
              mainText: "Male",
            ),
            const EditProfileDetail(
              iconUrl: AppAssets.partyIcon,
              mainText: "No party affiliation",
            ),
            WidgetSpacer(
              height: 16.h,
            ),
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
              height: 16.h,
            ),
          ],
        ),
      ),
    );
  }
}
