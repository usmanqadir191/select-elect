import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class LocationBottomSheetData extends StatelessWidget {
  LocationBottomSheetData({
    super.key,
  });

  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 8.h),
                child: Row(
                  children: [
                    SvgPicture.asset(AppAssets.cross),
                    WidgetSpacer(
                      width: 20.w,
                    ),
                    Text(
                      AppTexts.location,
                      style: AppTextStyle.headingH6,
                    )
                  ],
                ),
              ),
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            // CommonTextFieldNewWithLabel(
            //     outerLabelText: AppTexts.state,
            //     isRequired: false,
            //     hintText: "e.g. Kansas",
            //     contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            //     onSaved: (value) {
            //       //jobController.jobSearchModel.value.state = value ?? null;
            //       jobController.update();
            //     },
            //     validator: (value) {
            //       return null;
            //     },
            //     onChanged: (value) {
            //       // jobController.jobSearchModel.value.state = value ?? "";
            //       jobController.update();
            //     },
            //     filled: false),
            // WidgetSpacer(
            //   height: 16.h,
            // ),
            // CommonTextFieldNewWithLabel(
            //     outerLabelText: AppTexts.city,
            //     isRequired: false,
            //     hintText: "e.g. Lawrence",
            //     contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            //     onSaved: (value) {
            //       // jobController.jobSearchModel.value.city = value ?? null;
            //       jobController.update();
            //     },
            //     validator: (value) {
            //       return null;
            //     },
            //     onChanged: (value) {
            //       //jobController.jobSearchModel.value.city = value ?? "";
            //       jobController.update();
            //     },
            //     filled: false),
            CommonDropdownFormField(
              dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
              label: AppTexts.state,
              hintText: Text(
                AppTexts.egArizona,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              validator: (value) {
                ///TODO of validator
                return null;
              },
              isRequired: false,
              items: Get.find<AppConfigController>()
                  .states
                  .map((GlobalStateModel item) =>
                      DropdownMenuItem<GlobalStateModel>(
                        value: item,
                        child: Text(
                          item.state!,
                          style: AppTextStyle.bodyNormalRegular,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {
                for (int i = 0;
                    i < Get.find<AppConfigController>().states.length;
                    i++) {
                  if (Get.find<AppConfigController>().states[i].state ==
                      value.state.toString()) {
                    jobController.cityList =
                        Get.find<AppConfigController>().states[i].stateCities ??
                            [];
                    jobController.update();
                  }
                  return;
                }
                jobController.jobSearchModel.value.state = value.id;
                jobController.jobSearchModel.value.stateName =
                    value.state.toString();
                jobController.update();
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
              label: AppTexts.city,
              hintText: Text(
                AppTexts.egArizona,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              validator: (value) {
                ///TODO of validator
                return;
              },
              isRequired: false,
              items: jobController.cityList
                  .map((GlobalCityModel i) => DropdownMenuItem<GlobalCityModel>(
                        value: i,
                        child: Text(
                          i.name!,
                          style: AppTextStyle.bodyNormalRegular,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {
                jobController.jobSearchModel.value.city = value.id;
                jobController.jobSearchModel.value.cityName =
                    value.name.toString();
                jobController.update();
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                title: AppTexts.apply,
                isActive: jobController.jobSearchModel.value.city != null ||
                        jobController.jobSearchModel.value.state != null
                    ? true
                    : false,
                textColor: jobController.jobSearchModel.value.city != null ||
                        jobController.jobSearchModel.value.state != null
                    ? AppColors.white
                    : AppColors.generalOnDisabled,
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    jobController.searchFromJobs();
                    Get.back();
                  }
                },
              ),
            ),
          ],
        ),
      );
    });
  }
}
