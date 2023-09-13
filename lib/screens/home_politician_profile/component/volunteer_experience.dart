import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class VolunteerExperienceAccordion extends StatelessWidget {
  final VolunteerWorkExpModel? volunteerWorkExpModel;

  const VolunteerExperienceAccordion({super.key, this.volunteerWorkExpModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(kBorderRadius8),
          border: Border.all(color: AppColors.generalTertiary)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (volunteerWorkExpModel?.organization?.isNotEmpty ?? false)
                  Text(
                    volunteerWorkExpModel?.organization ?? "",
                    style: AppTextStyle.captionBold.copyWith(
                        fontSize: 12.sp, color: AppColors.partyRepublican),
                  ),
                WidgetSpacer(
                  height: 4.h,
                ),
                Text(
                  volunteerWorkExpModel?.volunteerTitle ?? "",
                  style:
                      AppTextStyle.bodyNormalMedium.copyWith(fontSize: 16.sp),
                ),
                WidgetSpacer(
                  height: 4.h,
                ),
                Text(
                  "${Get.find<AppConfigController>().getStateNameFromId(int.parse(volunteerWorkExpModel!.stateId!.toString()))} · ${volunteerWorkExpModel?.startYear} – ${checkForIsContinue(volunteerWorkExpModel!.endYear!)}",
                  style: AppTextStyle.captionRegular.copyWith(
                      fontSize: 12.sp, color: AppColors.generalSecondary),
                ),
                if (volunteerWorkExpModel?.roleDescription?.isNotEmpty ?? false)
                  Text(
                    volunteerWorkExpModel!.roleDescription!,
                    style: AppTextStyle.bodySmallRegular
                        .copyWith(fontSize: 14.sp, height: 1.45),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
