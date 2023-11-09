import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class UserStates extends StatelessWidget {
  final int index;
  final String politicianName, position;
  final String following, followers, endorsed, volunteered;
  final Function() followingOnTap,
      endorsedOnTap,
      volunteeredOnTap,
      editProfileOnTap;
  final Function()? followOnTap, followersOnTap;
  final bool? isPublicView;
  final int? isFollowed;

  const UserStates({
    super.key,
    required this.politicianName,
    required this.position,
    required this.following,
    required this.followers,
    required this.endorsed,
    required this.volunteered,
    required this.followingOnTap,
    required this.endorsedOnTap,
    required this.volunteeredOnTap,
    this.isPublicView = false,
    required this.editProfileOnTap,
    this.followOnTap,
    this.isFollowed = 0,
    this.followersOnTap,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileViewController>(builder: (profileViewCon) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                if (position != "")
                  Text(
                    position,
                    style: AppTextStyle.captionBold
                        .copyWith(fontSize: 12.sp, color: AppColors.primary),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                if (politicianName != "")
                  Text(
                    politicianName,
                    style: AppTextStyle.headingH6.copyWith(
                      fontSize: 20.sp,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          if (isPublicView!)
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text(
                        followers,
                        style: AppTextStyle.bodyNormalBold.copyWith(
                            fontSize: 16.sp, color: AppColors.generalPrimary),
                      ),
                      Text(
                        AppTexts.followers,
                        style: AppTextStyle.bodyNormalRegular.copyWith(
                            fontSize: 13.sp, color: AppColors.generalSecondary),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        endorsed,
                        style: AppTextStyle.bodyNormalBold.copyWith(
                            fontSize: 16.sp, color: AppColors.generalPrimary),
                      ),
                      Text(
                        AppTexts.endorsing,
                        style: AppTextStyle.bodyNormalRegular.copyWith(
                            fontSize: 13.sp, color: AppColors.generalSecondary),
                      ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        volunteered,
                        style: AppTextStyle.bodyNormalBold.copyWith(
                            fontSize: 16.sp, color: AppColors.generalPrimary),
                      ),
                      Text(
                        AppTexts.volunteering,
                        style: AppTextStyle.bodyNormalRegular.copyWith(
                            fontSize: 13.sp, color: AppColors.generalSecondary),
                      ),
                    ],
                  ),
                ],
              ),
            )
          else
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  GestureDetector(
                    onTap: followersOnTap,
                    child: Column(
                      children: [
                        Text(
                          followers,
                          style: AppTextStyle.bodyNormalBold.copyWith(
                              fontSize: 16.sp, color: AppColors.generalPrimary),
                        ),
                        Text(
                          AppTexts.followers,
                          style: AppTextStyle.bodyNormalRegular.copyWith(
                              fontSize: 13.sp,
                              color: AppColors.generalSecondary),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: followingOnTap,
                    child: Column(
                      children: [
                        Text(
                          following,
                          style: AppTextStyle.bodyNormalBold.copyWith(
                              fontSize: 16.sp, color: AppColors.generalPrimary),
                        ),
                        Text(
                          AppTexts.following,
                          style: AppTextStyle.bodyNormalRegular.copyWith(
                              fontSize: 13.sp,
                              color: AppColors.generalSecondary),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: endorsedOnTap,
                    child: Column(
                      children: [
                        Text(
                          endorsed,
                          style: AppTextStyle.bodyNormalBold.copyWith(
                              fontSize: 16.sp, color: AppColors.generalPrimary),
                        ),
                        Text(
                          AppTexts.endorsed,
                          style: AppTextStyle.bodyNormalRegular.copyWith(
                              fontSize: 13.sp,
                              color: AppColors.generalSecondary),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: volunteeredOnTap,
                    child: Column(
                      children: [
                        Text(
                          volunteered,
                          style: AppTextStyle.bodyNormalBold.copyWith(
                              fontSize: 16.sp, color: AppColors.generalPrimary),
                        ),
                        Text(
                          AppTexts.volunteered,
                          style: AppTextStyle.bodyNormalRegular.copyWith(
                              fontSize: 13.sp,
                              color: AppColors.generalSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          if (profileViewCon.userProfileDetailsList[index].isProfileLocked !=
              true)
            Column(
              children: [
                if (isPublicView!)
                  SizedBox(
                    width: double.infinity,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 16.h),
                      child: MainButton(
                        onTap: followOnTap,
                        title: isFollowed == 1
                            ? AppTexts.unfollow
                            : AppTexts.follow,
                        textColor: AppColors.white,
                        isOutlined: false,
                        isActive: true,
                      ),
                    ),
                  )
                else
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                    child: MainButtonWithIcon(
                      onTap: editProfileOnTap,
                      title: AppTexts.editProfile,
                      iconPath: AppAssets.editSvg,
                      isOutlined: true,
                      isActive: true,
                      isBefore: true,
                      iconHeight: 15.94.h,
                      iconWidth: 15.94.w,
                      mainAxisAlignment: MainAxisAlignment.center,
                    ),
                  ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: GetBuilder<ProfileViewController>(
                      builder: (profileViewCon) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (profileViewCon.userProfileDetailsList[index]
                                    .userGlobal?.about !=
                                null &&
                            (profileViewCon.userProfileDetailsList[index]
                                    .userGlobal?.about?.isNotEmpty ??
                                false))
                          GeneralExpandableText(
                            onTap: () {
                              profileViewCon.updateUserAboutSeeMore(index);
                            },
                            max: (profileViewCon.userProfileDetailsList[index]
                                            .userGlobal?.about?.length ??
                                        0) >
                                    150
                                ? 0.4
                                : 1,
                            lessOnTap: () {
                              profileViewCon.updateUserAboutSeeMore(index);
                            },
                            isExpanded: profileViewCon
                                .userProfileDetailsList[index].isSeeMoreAbout,
                            text: profileViewCon.userProfileDetailsList.last
                                    .userGlobal?.about ??
                                "",
                            lineHeight: 1.5,
                          ),
                      ],
                    );
                  }),
                ),
              ],
            )
        ],
      );
    });
  }
}
