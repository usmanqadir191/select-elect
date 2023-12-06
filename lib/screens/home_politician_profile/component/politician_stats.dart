import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/announce_candidacy_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/common_info_note.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PoliticianStats extends StatelessWidget {
  final String? partyName, state, county;
  final String politicianName, positionDate;
  final String? position;
  final String followers, endorsements, likes, volunteers, endorsedCount;
  final AnnounceCandidacyModel? announceCandidacyModel;
  final bool? isPrivateView,
      isPosition,
      isPolitician,
      isOfficial,
      isEndorsed,
      isVolunteered;
  final int? isFollowed, isLiked;
  final Function()? followOnTap,
      endorseOnTap,
      likeOnTap,
      becomeVolunteerOnTap,
      editProfileOnTap;
  final Function()? followerOnTap,
      endorsementOnTap,
      likesOnTap,
      volunteerOnTap,
      endorseByOnTap,
      removeCandidacyOnTap;

  const PoliticianStats({
    super.key,
    this.partyName,
    this.state,
    this.county,
    required this.politicianName,
    required this.position,
    required this.positionDate,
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
    this.isPosition = true,
    this.isPolitician = true,
    this.followerOnTap,
    this.endorsementOnTap,
    this.likesOnTap,
    this.volunteerOnTap,
    this.endorseByOnTap,
    this.isOfficial,
    this.removeCandidacyOnTap,
    this.announceCandidacyModel,
    this.isFollowed = 0,
    this.isLiked = 0,
    this.isEndorsed = false,
    this.isVolunteered = false,
    required this.endorsedCount,
  });

  @override
  Widget build(BuildContext context) {
    log("${!isPrivateView!}");
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              if (partyName != null && partyName != "")
                Text(
                  partyName ?? "",
                  style: AppTextStyle.captionBold
                      .copyWith(color: AppColors.primary, fontSize: 12.sp),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              Text(
                politicianName,
                style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (position != null && position != "")
                Text(
                  position!,
                  style: AppTextStyle.bodyNormalMedium.copyWith(
                      color: isPosition == true
                          ? AppColors.generalSecondary
                          : AppColors.generalPrimary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              state != null || county != null
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: state ?? "",
                            style: AppTextStyle.captionRegular
                                .copyWith(color: AppColors.generalSecondary),
                            children: <TextSpan>[
                              TextSpan(
                                  text: county != null ? " ·  $county" : "",
                                  style: AppTextStyle.captionRegular
                                      .copyWith(color: AppColors.generalSecondary)),
                            ],
                          ),
                        ),
                        WidgetSpacer(
                          height: 8.h,
                        ),
                      ],
                    )
                  : const SizedBox(),
            ],
          ),
        ),

        if (announceCandidacyModel != null)
          CommonInfoNote(
            imagePath: AppAssets.info,
            title:
                "${AppTexts.contesting} ${AppTexts.inText} ${announceCandidacyModel?.electionYear} ${AppTexts.elections}",
            description:
                "${AppTexts.candidateFor} ${AppTexts.contesting} ${AppTexts.forText} ${announceCandidacyModel?.position?.name ?? ""}${announceCandidacyModel?.stateId != null ? " ${Get.find<AppConfigController>().getStateNameFromId(announceCandidacyModel!.stateId!)}" : ""}${announceCandidacyModel?.countyId != null ? ", ${Get.find<AppConfigController>().getCountyObjectFromStateAndCountyId(announceCandidacyModel!.stateId!, announceCandidacyModel!.countyId!)?.countyName ?? " "}" : ""}",
            // trailing:
            // SvgDisplayComponent(
            //   iconPath: AppAssets.arrowForward,
            //   height: 11.67.h,
            //   width: 5.89.w,
            // ),
          ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          child: Column(
            children: [
              ///followers, endorsements and endorsed count and
              ///listing display on taps in private view
              Row(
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
                        onTap: endorsementOnTap,
                        child: commonStateCount(AppTexts.endorsements, endorsements)),
                  ),
                  if (isPrivateView!)

                    ///endorsed count and on tap
                    Expanded(
                      child: GestureDetector(
                          onTap: endorseByOnTap,
                          child: commonStateCount(AppTexts.endorsed, endorsedCount)),
                    ),

                  if (!isPrivateView!)

                    ///public view likes count and on tap
                    Expanded(
                      child: GestureDetector(
                          onTap: isPrivateView! ? likesOnTap : null,
                          child: commonStateCount(AppTexts.likes, likes)),
                    ),

                  if (!isPrivateView!)

                    ///volunteers public view count and on tap
                    Expanded(
                      child: GestureDetector(
                          onTap: isPrivateView! ? volunteerOnTap : null,
                          child: commonStateCount(AppTexts.volunteers, volunteers)),
                    ),
                ],
              ),

              ///likes and volunteers count, and listing
              ///display on tap in private view
              ///
              if (isPrivateView!)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ///likes private view count and on tap
                    Expanded(
                      child: GestureDetector(
                          onTap: isPrivateView! ? likesOnTap : null,
                          child: commonStateCount(AppTexts.likes, likes)),
                    ),

                    ///volunteeres private view count and on tap
                    Expanded(
                      child: GestureDetector(
                          onTap: isPrivateView! ? volunteerOnTap : null,
                          child: commonStateCount(AppTexts.volunteers, volunteers)),
                    ),
                    const Expanded(child: SizedBox())
                  ],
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
                          title: isFollowed! == 1 ? AppTexts.unfollow : AppTexts.follow,
                          isActive: true,
                          titleStyle: AppTextStyle.bodySmallBold
                              .copyWith(color: AppColors.background),
                          onTap: followOnTap),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    Expanded(
                      child: MainButton(
                          title: isEndorsed! ? AppTexts.endorsed : AppTexts.endorse,
                          isActive: true,
                          isOutlined: true,
                          titleStyle: AppTextStyle.bodySmallBold
                              .copyWith(color: AppColors.generalPrimary),
                          onTap: endorseOnTap),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    CommonIconButton(
                        svg: isLiked == 1 ? AppAssets.likedSvg : AppAssets.linkSvg,
                        onTap: likeOnTap ?? () {}),
                  ],
                ),
              ],
            ),
          ),
        // WidgetSpacer(
        //   height: 8.w,
        // ),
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
                  titleStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.white),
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
        if ((isPrivateView ?? false) && isPolitician == true && isOfficial == false)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: SizedBox(
              height: 40.h,
              width: double.infinity,
              child: Row(
                children: [
                  Expanded(
                    child: MainButton(
                        onTap: removeCandidacyOnTap ??
                            () {
                              Get.find<AppConfigController>().positionStates = [];
                              Get.find<PoliticianController>()
                                  .localAnnounceCandidacy
                                  .value = AnnounceCandidacyModel();
                              Get.find<AppConfigController>().getCandidacyRelatedData();
                              Get.find<AppConfigController>().positions = [];
                              Get.find<AppConfigController>().update();
                              Get.toNamed(routeAnnounceCandidacy, arguments: true);
                            },
                        isActive: true,
                        color: removeCandidacyOnTap != null
                            ? AppColors.statesError500
                            : AppColors.primary,
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h),
                        title: removeCandidacyOnTap != null
                            ? AppTexts.removeCandidacy
                            : AppTexts.announceCandidacy),
                  ),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  if (removeCandidacyOnTap != null)
                    Expanded(
                        child: MainButton(
                      onTap: () {
                        // Get.find<AppConfigController>().positionStates = [];
                        // Get.find<PoliticianController>()
                        //     .localAnnounceCandidacy
                        //     .value = AnnounceCandidacyModel();
                        // Get.find<AppConfigController>().getCandidacyRelatedData();
                        // Get.find<AppConfigController>().positions = [];
                        // Get.find<AppConfigController>().update();
                        Get.toNamed(
                          routeIntroduceCampaign,
                        );
                      },
                      isActive: true,
                      color: AppColors.primary,
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h),
                      title: AppTexts.createCampaign,
                    ))
                ],
              ),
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
          style: AppTextStyle.captionRegular.copyWith(color: AppColors.generalSecondary),
          maxLines: 1,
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
