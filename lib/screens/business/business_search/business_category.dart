import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class BusinessCategorySearch extends StatelessWidget {
  BusinessCategorySearch({super.key});

  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(top: 50.h),
        child: Form(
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
                        AppTexts.category,
                        style: AppTextStyle.headingH6,
                      )
                    ],
                  ),
                ),
              ),
              WidgetSpacer(
                height: 12.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.category,
                  isRequired: false,
                  hintText: "e.g. Clothing",
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    // jobController.jobSearchModel.value.state = value ?? null;
                    // jobController.update();
                  },
                  validator: (value) {
                    return null;
                  },
                  onChanged: (value) {
                    // jobController.jobSearchModel.value.state = value ?? "";
                    // jobController.update();
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.subCategory,
                  isRequired: false,
                  hintText: "e.g. Shirt",
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    // jobController.jobSearchModel.value.city = value ?? null;
                    // jobController.update();
                  },
                  validator: (value) {
                    return null;
                  },
                  onChanged: (value) {
                    // jobController.jobSearchModel.value.city = value ?? "";
                    // jobController.update();
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              SizedBox(
                width: double.infinity,
                child: MainButton(
                  title: AppTexts.apply,
                  isActive: false,
                  // isActive: jobController.jobSearchModel.value.city != null ||
                  //     jobController.jobSearchModel.value.state != null
                  //     ? true
                  //     : false,
                  // textColor: jobController.jobSearchModel.value.city != null ||
                  //     jobController.jobSearchModel.value.state != null
                  //     ? AppColors.white
                  //     : AppColors.generalOnDisabled,
                  textColor: AppColors.generalOnDisabled,
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      Get.back();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
