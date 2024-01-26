import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_category_model.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ProductCategorySearch extends StatelessWidget {
  ProductCategorySearch({super.key});

  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Form(
        key: formKey,
        child: SafeArea(
          child: Column(
            children: [
              WidgetSpacer(
                height: 40.h,
              ),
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
              CommonDropdownFormField(
                dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                label: AppTexts.category,
                hintText: Text(
                  "e.g. Clothing",
                  style: AppTextStyle.bodyNormalRegular
                      .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                ),
                validator: (value) {
                  return null;
                },
                isRequired: false,
                items: vendorController.globalCategoryList
                    .map((GlobalCategoryModel item) => DropdownMenuItem<GlobalCategoryModel>(
                          value: item,
                          child: Text(
                            item.title!,
                            style: AppTextStyle.bodyNormalRegular,
                          ),
                        ))
                    .toList(),
                onChanged: (dynamic value) {
                  log("category id => ${value?.id}");
                  for (int i = 0; i < vendorController.globalCategoryList.length; i++) {
                    if (vendorController.globalCategoryList[i].title == value.title.toString()) {
                      vendorController.subCategoryList =
                          vendorController.globalCategoryList[i].subCategories ?? [];
                      vendorController.update();
                    }
                  }
                  vendorController.localProductSearch.value.categoryId = value.id;
                  vendorController.localProductSearch.value.categoryName = value.title.toString();
                  vendorController.update();
                  return null;
                },
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonDropdownFormField(
                dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                label: AppTexts.subCategory,
                hintText: Text(
                  AppTexts.egTShirt,
                  style: AppTextStyle.bodyNormalRegular
                      .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                ),
                validator: (value) {
                  return null;
                },
                isRequired: false,
                items: vendorController.subCategoryList
                    .map((GlobalCategoryModel item) => DropdownMenuItem<GlobalCategoryModel>(
                          value: item,
                          child: Text(
                            item.title!,
                            style: AppTextStyle.bodyNormalRegular,
                          ),
                        ))
                    .toList(),
                onChanged: (dynamic value) {
                  log("Subcategory id => ${value?.id}");
                  vendorController.localProductSearch.value.subCategoryId = value.id;
                  vendorController.localProductSearch.value.subCategoryName =
                      value.title.toString();
                  vendorController.update();
                  return null;
                },
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              SizedBox(
                width: double.infinity,
                child: MainButton(
                  title: AppTexts.apply,
                  isActive: vendorController.localProductSearch.value.categoryName != null ||
                          vendorController.localProductSearch.value.subCategoryName != null
                      ? true
                      : false,
                  textColor: vendorController.localProductSearch.value.categoryName != null ||
                          vendorController.localProductSearch.value.subCategoryName != null
                      ? AppColors.white
                      : AppColors.generalOnDisabled,
                  onTap: () {
                    if (formKey.currentState!.validate()) {
                      formKey.currentState!.save();
                      vendorController.searchFromProducts();
                      Get.back();
                    }
                  },
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
