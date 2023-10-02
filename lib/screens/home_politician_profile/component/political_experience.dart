import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PoliticalExperienceAccordion extends StatelessWidget {
  final Widget? badge;
  final PoliticalExperienceModel? politicalExperienceModel;
  final bool? showActions;
  final Function()? removeOnTap;
  final Function()? editOnTap;

  const PoliticalExperienceAccordion(
      {super.key,
      this.badge,
      this.showActions = false,
      this.removeOnTap,
      this.editOnTap,
      this.politicalExperienceModel});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(kBorderRadius8),
          border: Border.all(color: AppColors.generalTertiary),
          boxShadow: const [
            BoxShadow(
                offset: Offset(0, 0.5),
                blurRadius: 5,
                spreadRadius: 0.1,
                color: AppColors.generalDisabled,
                blurStyle: BlurStyle.outer)
          ]),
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
                    if (politicalExperienceModel!.partyAffiliationId != null)
                      Column(
                        children: [
                          Text(
                            Get.find<AppConfigController>().getPartyNameFromId(
                                    politicalExperienceModel!
                                        .partyAffiliationId!) ??
                                "",
                            style: AppTextStyle.captionBold.copyWith(
                                color: AppColors.generalSecondary,
                                fontSize: 12.sp),
                          ),
                          WidgetSpacer(
                            height: 4.h,
                          ),
                        ],
                      ),
                    Text(
                      politicalExperienceModel?.position?.positionName
                              ?.toString()
                              .capitalizeFirst ??
                          "",
                      style: AppTextStyle.bodyNormalBold
                          .copyWith(fontSize: 16.sp, height: 1.5),
                    ),
                    WidgetSpacer(
                      height: 2.h,
                    ),
                    Text(
                      "${Get.find<AppConfigController>().getStateNameFromId(int.parse(politicalExperienceModel!.stateId!.toString()))} · ${Get.find<AppConfigController>().getElectionNameFromId(politicalExperienceModel!.electionTypeId!)} ${politicalExperienceModel?.startYear}",
                      style: AppTextStyle.captionRegular.copyWith(
                          fontSize: 12.sp, color: AppColors.generalSecondary),
                    ),
                  ],
                ),
              ),
              if (badge != null) badge!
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
