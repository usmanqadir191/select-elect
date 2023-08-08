import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_switch.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../../../constants/constants.dart';
import '../../../../helpers/app_colors.dart';

class AddPoliticalExperienceForm extends StatelessWidget {
  const AddPoliticalExperienceForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
      return Container(
        padding: EdgeInsets.all(16.h),
        decoration: BoxDecoration(
          color: AppColors.primary100,
          borderRadius: BorderRadius.circular(kBorderRadius8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  AppTexts.wasElected,
                  style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: politicianController
                              .localPoliticalExperience.value.wasElected!
                          ? AppColors.primary
                          : AppColors.white,
                      border: Border.all(color: AppColors.generalTertiary),
                      borderRadius: BorderRadius.circular(100.r)),
                  child: CustomSwitch(
                      value: politicianController
                          .localPoliticalExperience.value.wasElected!,
                      onChanged: (v) {
                        politicianController
                            .localPoliticalExperience.value.wasElected = v;
                        politicianController.update();
                      }),
                )
              ],
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Row(
              children: [
                Expanded(
                  child: CommonDropdownFormField(
                    label: AppTexts.yearOfElection,
                    isRequired: true,
                    hintText: Text(
                      AppTexts.year,
                      style: AppTextStyle.bodyNormalRegular.copyWith(
                          fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    items: years
                        .map((String item) => DropdownMenuItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: AppTextStyle.bodyNormalRegular,
                                // overflow: TextOverflow.ellipsis,
                              ),
                            ))
                        .toList(),
                    onChanged: (dynamic value) {
                      ///TODO
                    },
                  ),
                ),
                WidgetSpacer(
                  width: 16.w,
                ),
                Expanded(
                  child: CommonDropdownFormField(
                    label: AppTexts.termExpiration,
                    isRequired: true,
                    hintText: Text(
                      AppTexts.year,
                      style: AppTextStyle.bodyNormalRegular.copyWith(
                          fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    items: years
                        .map((String item) => DropdownMenuItem<String>(
                              value: item,
                              child: Text(
                                item,
                                style: AppTextStyle.bodyNormalRegular,
                                // overflow: TextOverflow.ellipsis,
                              ),
                            ))
                        .toList(),
                    onChanged: (dynamic value) {
                      ///TODO
                    },
                  ),
                ),
              ],
            ),

            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              label: AppTexts.position,
              isRequired: true,
              hintText: Text(
                AppTexts.position,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: positions
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {
                ///TODO
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),

            ///election year dropdown
            CommonDropdownFormField(
              label: AppTexts.state,
              isRequired: true,
              hintText: Text(
                AppTexts.state,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: stats
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {
                ///TODO of state change
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),

            ///state dropdown
            CommonDropdownFormField(
              label: AppTexts.partyAffiliation,
              isRequired: true,
              hintText: Text(
                AppTexts.partyAffiliation,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: party
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {
                ///TODO
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),

            ///position dropdown
            CommonDropdownFormField(
              label: AppTexts.typeOfElections,
              isRequired: true,
              hintText: Text(
                AppTexts.typeOfElections,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: positions
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {
                ///TODO
              },
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            Row(
              children: [
                Expanded(
                    child: MainButton(
                        onTap: () {
                          politicianController.localPoliticianModel.value
                              .politicalExperiences ??= [];
                          politicianController
                              .localPoliticianModel.value.politicalExperiences!
                              .add(politicianController
                                  .localPoliticalExperience.value);
                          politicianController.localPoliticalExperience.value =
                              PoliticalExperienceModel();
                          politicianController.localPoliticianModel.value
                              .isAddingPoliticalExperience = false;
                          politicianController.update();
                        },
                        isActive: true,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 8.5.h),
                        title: AppTexts.addExperience)),
                WidgetSpacer(
                  width: 8.w,
                ),
                CommonIconButton(
                  onTap: () {
                    politicianController.localPoliticianModel.value
                        .isAddingPoliticalExperience = false;
                    politicianController.update();
                  },
                  iconColor: AppColors.generalPrimary,
                  fillColor: AppColors.background,
                  svg: AppAssets.delete,
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                )
              ],
            )
          ],
        ),
      );
    });
  }
}
