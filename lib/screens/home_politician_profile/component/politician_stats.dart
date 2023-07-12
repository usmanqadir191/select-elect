import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PoliticianStats extends StatelessWidget {
  final String partyName, politicianName, position, positionDate;
  final String followers, endorsements, likes, volunteers;
  final Function() followOnTap, endorseOnTap, likeOnTap, becomeVolunteerOnTap;

  const PoliticianStats({
    super.key,
    required this.partyName,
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
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              Text(
                partyName,
                style: AppTextStyle.bodySmallBold
                    .copyWith(fontSize: 12.sp, color: AppColors.primary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                politicianName,
                style: AppTextStyle.headingH6.copyWith(
                  fontSize: 20.sp,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                position,
                style: AppTextStyle.bodySmallRegular
                    .copyWith(fontSize: 14.sp, color: AppColors.generalSecondary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                positionDate,
                style: AppTextStyle.bodySmallRegular
                    .copyWith(fontSize: 14.sp, color: AppColors.generalSecondary),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        WidgetSpacer(
          height: 16.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              GestureDetector(
                onTap: () {
                  Get.find<HomeController>().updateStatInfoTab(0);
                  Get.toNamed(routePoliticianProfileStats);
                },
                child: Column(
                  children: [
                    Text(
                      followers,
                      style: AppTextStyle.bodyNormalBold
                          .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
                    ),
                    Text(
                      AppTexts.follower,
                      style: AppTextStyle.bodyNormalRegular
                          .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.find<HomeController>().updateStatInfoTab(1);
                  Get.toNamed(routePoliticianProfileStats);
                },
                child: Column(
                  children: [
                    Text(
                      endorsements,
                      style: AppTextStyle.bodyNormalBold
                          .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
                    ),
                    Text(
                      AppTexts.endorsements,
                      style: AppTextStyle.bodyNormalRegular
                          .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.find<HomeController>().updateStatInfoTab(2);
                  Get.toNamed(routePoliticianProfileStats);
                },
                child: Column(
                  children: [
                    Text(
                      likes,
                      style: AppTextStyle.bodyNormalBold
                          .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
                    ),
                    Text(
                      AppTexts.likes,
                      style: AppTextStyle.bodyNormalRegular
                          .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                onTap: () {
                  Get.find<HomeController>().updateStatInfoTab(3);
                  Get.toNamed(routePoliticianProfileStats);
                },
                child: Column(
                  children: [
                    Text(
                      volunteers,
                      style: AppTextStyle.bodyNormalBold
                          .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
                    ),
                    Text(
                      AppTexts.volunteers,
                      style: AppTextStyle.bodyNormalRegular
                          .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        WidgetSpacer(
          height: 16.h,
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0),
          child: Row(
            children: [
              Expanded(
                child: MainButton(
                    title: AppTexts.follow,
                    isActive: true,
                    // height: 40.h,
                    titleStyle: AppTextStyle.bodyNormalBold
                        .copyWith(fontSize: 16.sp, color: AppColors.background),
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
                    titleStyle: AppTextStyle.bodyNormalBold
                        .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
                    onTap: endorseOnTap),
              ),
              WidgetSpacer(
                width: 8.w,
              ),
              CommonIconButton(svg: AppAssets.linkSvg, onTap: likeOnTap),
            ],
          ),
        ),
        WidgetSpacer(
          height: 5.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: SizedBox(
            width: double.infinity,
            child: MainButton(
                title: AppTexts.becomeAVolunteer,
                isActive: true,
                height: 40.h,
                isOutlined: true,
                titleStyle: AppTextStyle.bodyNormalBold
                    .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
                onTap: becomeVolunteerOnTap),
          ),
        ),
      ],
    );
  }
}
