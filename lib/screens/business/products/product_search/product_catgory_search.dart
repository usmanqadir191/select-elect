import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class ProductCategorySearch extends StatelessWidget {
  ProductCategorySearch({super.key});
  final GlobalKey<FormState> formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Form(
        key: formKey,
        child: Column(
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
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.categoryName,
                isRequired: true,
                hintText: "e.g T-Shirt",
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  vendorController.localProductSearch.value.categoryName = value ?? "";
                },
                validator: (value) {
                  return null;
                },
                onChanged: (value) {
                  vendorController.localProductSearch.value.categoryName = value ?? "";
                  vendorController.update();
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.subCategoryName,
                isRequired: false,
                hintText: "e.g Half Sleeves",
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  vendorController.localProductSearch.value.subCategoryName = value ?? "";
                  vendorController.update();
                },
                validator: (value) {
                  return null;
                },
                onChanged: (value) {
                  vendorController.localProductSearch.value.subCategoryName = value ?? "";
                  vendorController.update();
                },
                filled: false),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                title: AppTexts.apply,
                isActive: vendorController.localProductSearch.value.categoryName !=
                            null ||
                        vendorController.localProductSearch.value.subCategoryName != null
                    ? true
                    : false,
                textColor: vendorController.localProductSearch.value.categoryName !=
                            null ||
                        vendorController.localProductSearch.value.subCategoryName != null
                    ? AppColors.white
                    : AppColors.generalOnDisabled,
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
      );
    });
  }
}
