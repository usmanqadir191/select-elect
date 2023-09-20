import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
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
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PoliticianStats extends StatelessWidget {
  final String? partyName, state, county;
  final String politicianName, positionDate;
  final String? position;
  final String followers, endorsements, likes, volunteers;
  final AnnounceCandidacyModel? announceCandidacyModel;
  final bool? isPrivateView, isPosition, isPolitician, isOfficial;
  final int? isFollowed, isLiked;
  final Function() followOnTap,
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
  });

  @override
  Widget build(BuildContext context) {
    log(isLiked.toString());
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              if (partyName != null)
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
              if (position != null)
                Text(
                  position!,
                  style: AppTextStyle.bodyNormalMedium.copyWith(
                      color: isPosition == true
                          ? AppColors.generalSecondary
                          : AppColors.generalPrimary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              isPolitician == true && announceCandidacyModel != null
                  ? Column(
                      children: [
                        Text(
                          "${announceCandidacyModel?.stateId != null ? Get.find<AppConfigController>().getStateNameFromId(announceCandidacyModel!.stateId!) : ""}  General Elections ${announceCandidacyModel?.electionYear}",
                          style: AppTextStyle.captionRegular.copyWith(
                              color: AppColors.generalSecondary,
                              fontSize: 12.sp),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        WidgetSpacer(
                          height: 8.h,
                        ),
                      ],
                    )
                  : state != null || county != null
                      ? Column(
                          children: [
                            RichText(
                              text: TextSpan(
                                text: state ?? "",
                                style: AppTextStyle.captionRegular
                                    .copyWith(color: AppColors.generalPrimary),
                                children: <TextSpan>[
                                  TextSpan(
                                      text: ' · ',
                                      style: AppTextStyle.captionRegular
                                          .copyWith(
                                              color: AppColors.generalPrimary)),
                                  TextSpan(
                                      text: county ?? "",
                                      style: AppTextStyle.captionRegular
                                          .copyWith(
                                              color: AppColors.generalPrimary)),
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
                "Running in ${announceCandidacyModel?.electionYear} Elections",
            description:
                "This candidate is running for ${announceCandidacyModel?.position?.name}",
            trailing: SvgDisplayComponent(
              iconPath: AppAssets.arrowForward,
              height: 11.67.h,
              width: 5.89.w,
            ),
          ),

        //if (!isPrivateView!)

        // ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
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
                        onTap: followerOnTap ??
                            () {
                              Get.find<HomeController>().updateStatInfoTab(0);
                              Get.toNamed(routePoliticianProfileStats,
                                  arguments: isPrivateView!);
                            },
                        child: commonStateCount(AppTexts.followers, followers)),
                  ),

                  ///endorsements count and on tap
                  Expanded(
                    child: GestureDetector(
                        onTap: endorsementOnTap ??
                            () {
                              Get.find<HomeController>().updateStatInfoTab(1);
                              Get.toNamed(routePoliticianProfileStats,
                                  arguments: isPrivateView!);
                            },
                        child: commonStateCount(
                            AppTexts.endorsements, endorsements)),
                  ),

                  ///endorsed count and on tap
                  Expanded(
                    child: GestureDetector(
                        onTap: endorseByOnTap ??
                            () {
                              Get.find<HomeController>().updateStatInfoTab(2);
                              Get.toNamed(routePoliticianProfileStats,
                                  arguments: isPrivateView!);
                            },
                        child: commonStateCount(AppTexts.likes, likes)),
                  ),

                  ///endorsed count and on tap
                  Expanded(
                    child: GestureDetector(
                        onTap: volunteerOnTap ??
                            () {
                              Get.find<HomeController>().updateStatInfoTab(2);
                              Get.toNamed(routePoliticianProfileStats,
                                  arguments: isPrivateView!);
                            },
                        child:
                            commonStateCount(AppTexts.volunteers, volunteers)),
                  ),
                ],
              ),

              ///spacer
              WidgetSpacer(
                height: 16.h,
              ),

              ///likes and volunteers count, and listing
              ///display on tap in private view
              ///
              if (isPrivateView!)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    ///likes count and on tap for listing
                    ///display if there is private view
                    Expanded(
                      child: GestureDetector(
                          onTap: likeOnTap ??
                              () {
                                if (isPrivateView!) {
                                  Get.find<HomeController>()
                                      .updateStatInfoTab(3);
                                  Get.toNamed(routePoliticianProfileStats,
                                      arguments: isPrivateView!);
                                }
                              },
                          child: commonStateCount(AppTexts.likes, likes)),
                    ),

                    ///volunteers count and listing display
                    ///if there is private view
                    Expanded(
                      child: GestureDetector(
                          onTap: volunteerOnTap ??
                              () {
                                if (isPrivateView!) {
                                  Get.find<HomeController>()
                                      .updateStatInfoTab(4);
                                  Get.toNamed(routePoliticianProfileStats,
                                      arguments: isPrivateView!);
                                }
                              },
                          child: commonStateCount(
                              AppTexts.volunteers, volunteers)),
                    ),
                    const Expanded(child: SizedBox(width: double.maxFinite))
                  ],
                )
            ],
          ),
        ),
        // else
        //   Padding(
        //     padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
        //     child: Row(
        //       mainAxisAlignment: MainAxisAlignment.spaceAround,
        //       children: [
        //         ///followers count and on tap
        //         ///in private view
        //         Expanded(
        //           child: GestureDetector(
        //               onTap: followerOnTap,
        //               child: commonStateCount(AppTexts.followers, followers)),
        //         ),
        //
        //         ///endorsements count and on tap
        //         Expanded(
        //           child: GestureDetector(
        //               onTap: endorsementOnTap,
        //               child: commonStateCount(AppTexts.endorsements, endorsements)),
        //         ),
        //
        //         ///endorsed count and on tap
        //         Expanded(
        //           child: GestureDetector(
        //             onTap: likesOnTap,
        //             child: commonStateCount(AppTexts.likes, likes),
        //           ),
        //         ),
        //
        //         ///endorsed count and on tap
        //         Expanded(
        //           child: GestureDetector(
        //             onTap: volunteerOnTap,
        //             child: commonStateCount(AppTexts.volunteers, volunteers),
        //           ),
        //         ),
        //       ],
        //     ),
        //   ),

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
                          title: isFollowed! == 1
                              ? AppTexts.unfollow
                              : AppTexts.follow,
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
                          title: AppTexts.endorse,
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
                        svg: isLiked == 1
                            ? AppAssets.likedSvg
                            : AppAssets.linkSvg,
                        onTap: likeOnTap),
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
                  title: AppTexts.becomeAVolunteer,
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
        if ((isPrivateView ?? false) &&
            isPolitician == true &&
            isOfficial == false)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: SizedBox(
              height: 52.h,
              width: double.infinity,
              child: MainButton(
                  onTap: removeCandidacyOnTap ??
                      () {
                        Get.find<AppConfigController>().positionStates = [];
                        Get.find<PoliticianController>()
                            .localAnnounceCandidacy
                            .value = AnnounceCandidacyModel();
                        Get.find<AppConfigController>()
                            .getCandidacyRelatedData();
                        Get.find<AppConfigController>().positions = [];
                        Get.find<AppConfigController>().update();
                        Get.toNamed(routeAnnounceCandidacy, arguments: true);
                      },
                  isActive: true,
                  color: removeCandidacyOnTap != null
                      ? AppColors.statesError500
                      : AppColors.primary,
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.5.h),
                  title: removeCandidacyOnTap != null
                      ? AppTexts.removeCandidacy
                      : AppTexts.announceCandidacy),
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
