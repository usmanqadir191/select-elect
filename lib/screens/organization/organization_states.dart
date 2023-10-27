import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class OrganizationStats extends StatelessWidget {
  final String politicianName, position;
  final String followers, endorsements, likes, volunteers;
  final bool? isPrivateView,
      showRunningNote,
      isPosition,
      isLiked,
      isFollowed,
      isEndorsed,
      isVolunteered;
  final String? state, county;
  final Function()? followOnTap,
      endorseOnTap,
      likeOnTap,
      becomeVolunteerOnTap,
      editProfileOnTap;
  final Function()? followerOnTap, likesOnTap, volunteerOnTap, endorsedOnTap;

  const OrganizationStats({
    super.key,
    required this.politicianName,
    required this.position,
    required this.followers,
    required this.endorsements,
    required this.likes,
    required this.volunteers,
    required this.followOnTap,
    required this.endorseOnTap,
    required this.likeOnTap,
    required this.becomeVolunteerOnTap,
    this.isPrivateView = true,
    required this.editProfileOnTap,
    this.showRunningNote = true,
    this.isPosition = true,
    this.followerOnTap,
    this.likesOnTap,
    this.volunteerOnTap,
    this.endorsedOnTap,
    this.state,
    this.county,
    this.isLiked = false,
    this.isFollowed = false,
    this.isEndorsed = false,
    this.isVolunteered = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              // Text(
              //   partyName ?? "",
              //   style: AppTextStyle.captionBold
              //       .copyWith(color: AppColors.primary, fontSize: 12.sp),
              //   maxLines: 1,
              //   overflow: TextOverflow.ellipsis,
              // ),
              Text(
                politicianName,
                style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                position,
                style: AppTextStyle.bodyNormalMedium
                    .copyWith(color: AppColors.generalPrimary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (state != null || county != null)
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    text: state ?? "",
                    style: AppTextStyle.captionRegular
                        .copyWith(color: AppColors.generalSecondary),
                    children: <TextSpan>[
                      TextSpan(
                          text: ' · ',
                          style: AppTextStyle.captionRegular
                              .copyWith(color: AppColors.generalSecondary)),
                      TextSpan(
                          text: county ?? "",
                          style: AppTextStyle.captionRegular
                              .copyWith(color: AppColors.generalSecondary)),
                    ],
                  ),
                ),
            ],
          ),
        ),
        WidgetSpacer(
          height: 8.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ///followers count and on tap
              ///in private view
              Expanded(
                child: GestureDetector(
                    onTap: isPrivateView! ? followerOnTap : null,
                    child: commonStateCount(AppTexts.followers, followers)),
              ),

              ///endorsements count and on tap
              Expanded(
                child: GestureDetector(
                    onTap: endorsedOnTap,
                    child: commonStateCount(AppTexts.endorsed, endorsements)),
              ),

              ///endorsed count and on tap
              Expanded(
                child: GestureDetector(
                  onTap: isPrivateView! ? likesOnTap : null,
                  child: commonStateCount(AppTexts.likes, likes),
                ),
              ),

              ///endorsed count and on tap
              Expanded(
                child: GestureDetector(
                  onTap: isPrivateView! ? volunteerOnTap : null,
                  child: commonStateCount(AppTexts.volunteers, volunteers),
                ),
              ),
            ],
          ),
        ),
        if (!isPrivateView!)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
            child: Column(
              children: [
                WidgetSpacer(
                  height: 3.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: MainButton(
                          title:
                              isFollowed! ? AppTexts.unfollow : AppTexts.follow,
                          isActive: true,
                          titleStyle: AppTextStyle.bodySmallBold
                              .copyWith(color: AppColors.background),
                          onTap: followOnTap),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    // Expanded(
                    //   child: MainButton(
                    //       title: isEndorsed!
                    //           ? AppTexts.endorsed
                    //           : AppTexts.endorse,
                    //       isActive: true,
                    //       isOutlined: true,
                    //       titleStyle: AppTextStyle.bodySmallBold
                    //           .copyWith(color: AppColors.generalPrimary),
                    //       onTap: isEndorsed! ? null : endorseOnTap),
                    // ),
                    // WidgetSpacer(
                    //   width: 8.w,
                    // ),
                    CommonIconButton(
                        svg: isLiked! ? AppAssets.likedSvg : AppAssets.linkSvg,
                        onTap: likeOnTap ?? () {}),
                  ],
                ),
              ],
            ),
          ),
        if (!isPrivateView!)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
            child: SizedBox(
              width: double.infinity,
              child: MainButton(
                  title: isVolunteered!
                      ? AppTexts.editVolunteerDetails
                      : AppTexts.becomeAVolunteer,
                  isActive: true,
                  height: 40.h,
                  isOutlined: false,
                  color: AppColors.secondary500,
                  titleStyle: AppTextStyle.bodySmallBold
                      .copyWith(color: AppColors.white),
                  onTap: becomeVolunteerOnTap),
            ),
          )
        else
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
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
      ],
    );
  }

  ///common state count widget
  commonStateCount(String title, String count) {
    return Column(
      children: [
        Text(
          count,
          style: AppTextStyle.bodyNormalBold
              .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
        ),
        Text(
          title,
          style: AppTextStyle.captionRegular
              .copyWith(color: AppColors.generalSecondary),
        ),
      ],
    );
  }

  ///endorsements state button
  ///
  endorsementsStateButton() {
    return Column(
      children: [
        Text(
          endorsements,
          style: AppTextStyle.bodyNormalBold
              .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
        ),
        Text(
          AppTexts.endorsed,
          style: AppTextStyle.captionRegular
              .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
        ),
      ],
    );
  }

  ///likes state button
  ///
  likesCountStateButton() {
    return Column(
      children: [
        Text(
          likes,
          style: AppTextStyle.bodyNormalBold
              .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
        ),
        Text(
          AppTexts.likes,
          style: AppTextStyle.captionRegular
              .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
        ),
      ],
    );
  }

  ///volunteers states button
  ///
  volunteersStateCountButton() {
    return Column(
      children: [
        Text(
          volunteers,
          style: AppTextStyle.bodyNormalBold
              .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
        ),
        Text(
          AppTexts.volunteers,
          style: AppTextStyle.captionRegular
              .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
        ),
      ],
    );
  }
}
