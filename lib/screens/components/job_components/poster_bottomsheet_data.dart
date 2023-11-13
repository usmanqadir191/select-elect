import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class PosterBottomSheetData extends StatelessWidget {
  PosterBottomSheetData({super.key});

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
                      AppTexts.poster,
                      style: AppTextStyle.headingH6,
                    )
                  ],
                ),
              ),
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
              label: AppTexts.posterType,
              hintText: Text(
                AppTexts.select,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: posterType
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {
                jobController.jobSearchModel.value.posterType = value;
                jobController.update();
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.posterName,
                isRequired: false,
                hintText: "e.g. Joe Biden",
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  jobController.jobSearchModel.value.posterName = value;
                },
                validator: (value) {
                  return null;
                },
                onChanged: (value) {
                  jobController.jobSearchModel.value.posterName = value;
                  jobController.update();
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                title: AppTexts.apply,
                isActive: jobController.jobSearchModel.value.posterType !=
                            null ||
                        jobController.jobSearchModel.value.posterName != null
                    ? true
                    : false,
                textColor: jobController.jobSearchModel.value.posterType !=
                            null ||
                        jobController.jobSearchModel.value.posterName != null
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
