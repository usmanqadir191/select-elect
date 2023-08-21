import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class AddedVolunteerExperienceItem extends StatelessWidget {
  final bool? showActions;
  final Function()? removeOnTap;
  final Function()? editOnTap;
  final VolunteerWorkExpModel? volunteerWorkExpModel;

  const AddedVolunteerExperienceItem(
      {super.key,
      this.showActions,
      this.removeOnTap,
      this.editOnTap,
      this.volunteerWorkExpModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(kBorderRadius8),
          border: Border.all(color: AppColors.generalTertiary)),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      volunteerWorkExpModel?.organization ?? "",
                      style: AppTextStyle.captionBold.copyWith(
                          fontSize: 12.sp, color: AppColors.generalSecondary),
                    ),
                    WidgetSpacer(
                      height: 2.h,
                    ),
                    Text(
                      volunteerWorkExpModel?.volunteerTitle ?? '',
                      style: AppTextStyle.bodyNormalMedium
                          .copyWith(fontSize: 16.sp),
                    ),
                    WidgetSpacer(
                      height: 2.h,
                    ),
                    Text(
                      "${Get.find<AppConfigController>().getStateNameFromId(int.parse(volunteerWorkExpModel!.stateId.toString()))} · ${volunteerWorkExpModel?.startYear} – ${volunteerWorkExpModel?.endYear}",
                      style: AppTextStyle.captionRegular.copyWith(
                          fontSize: 12.sp, color: AppColors.generalSecondary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (showActions == true)
            Container(
              margin: EdgeInsets.only(top: 16.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  TextButtonWidget(
                    onTap: removeOnTap,
                    label: AppTexts.remove,
                    color: AppColors.statesError500,
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  TextButtonWidget(
                    onTap: editOnTap,
                    label: AppTexts.edit,
                    color: AppColors.primary,
                  )
                ],
              ),
            )
        ],
      ),
    );
  }
}
