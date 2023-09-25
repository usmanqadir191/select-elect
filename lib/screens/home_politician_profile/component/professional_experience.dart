import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class ProfessionalExperienceAccordion extends StatelessWidget {
  final bool? showActions;
  final ProfessionalExperienceModel? professionalExperience;
  final Function()? removeOnTap;
  final Function()? editOnTap;

  const ProfessionalExperienceAccordion(
      {super.key,
      this.showActions = false,
      this.professionalExperience,
      this.removeOnTap,
      this.editOnTap});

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
                    if (professionalExperience?.jobTitle != null)
                      Text(
                        "${professionalExperience?.jobTitle} – ${professionalExperience?.company}",
                        style: AppTextStyle.bodyNormalMedium
                            .copyWith(fontSize: 16.sp, height: 1.5),
                      ),
                    if (professionalExperience?.stateId != null)
                      Column(
                        children: [
                          WidgetSpacer(
                            height: 4.h,
                          ),
                          Text(
                            "${Get.find<AppConfigController>().getStateNameFromId(int.parse(professionalExperience!.stateId!.toString()))} · ${professionalExperience?.startYear} – ${checkForIsContinue(professionalExperience?.endYear)}",
                            style: AppTextStyle.captionRegular.copyWith(
                                fontSize: 12.sp,
                                color: AppColors.generalSecondary),
                          ),
                        ],
                      ),
                    if (professionalExperience?.roleDescription != null)
                      Column(
                        children: [
                          WidgetSpacer(
                            height: 4.h,
                          ),
                          Text(
                            "${professionalExperience?.roleDescription}",
                            style: AppTextStyle.bodySmallRegular
                                .copyWith(fontSize: 14.sp),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    WidgetSpacer(
                      height: 16.h,
                    )
                  ],
                ),
              ),
            ],
          ),
          if (showActions == true)
            Row(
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
            )
        ],
      ),
    );
  }
}
