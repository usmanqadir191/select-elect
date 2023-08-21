import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/custom_switch.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class VendorDetails extends StatelessWidget {
  final bool? showAppBar;

  const VendorDetails({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
              )
            : null,
        body: Form(
          key: vendorController.vendorDetailsFormKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Column(
              children: [
                WidgetSpacer(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      AppTexts.vendorDetail,
                      style: AppTextStyle.headingsH5,
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.vendorName,
                    isRequired: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      vendorController.addUpVendorDetailToLocal(
                          value, VendorDetailEnums.name);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      vendorController.addUpVendorDetailToLocal(
                          value, VendorDetailEnums.name);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      AppTexts.isUnionShop,
                      style: AppTextStyle.bodySmallMedium,
                    ),
                    Container(
                      height: 40.h,
                      decoration: BoxDecoration(
                          color: vendorController.localAddVendor.value
                                      .vendorDetailModel?.isUnionShop ==
                                  1
                              ? AppColors.primary
                              : AppColors.white,
                          border: Border.all(
                              color: vendorController.localAddVendor.value
                                          .vendorDetailModel?.isUnionShop ==
                                      1
                                  ? AppColors.primary
                                  : AppColors.generalTertiary,
                              width: 1),
                          borderRadius: BorderRadius.circular(100.r)),
                      child: CustomSwitch(
                          value: vendorController.localAddVendor.value
                                      .vendorDetailModel?.isUnionShop ==
                                  1
                              ? true
                              : false,
                          onChanged: (value) {
                            vendorController.addUpVendorDetailToLocal(
                                value == true ? 1 : 0,
                                VendorDetailEnums.unionShop);
                          }),
                    )
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.address,
                    isRequired: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    suffixSvg: AppAssets.marker,
                    onSaved: (value) {
                      vendorController.addUpVendorDetailToLocal(
                          value, VendorDetailEnums.address);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      vendorController.addUpVendorDetailToLocal(
                          value, VendorDetailEnums.address);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.about,
                    isRequired: false,
                    minLines: 4,
                    maxLines: 4,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      vendorController.addUpVendorDetailToLocal(
                          value, VendorDetailEnums.about);
                    },
                    validator: (value) {
                      ///TODO of politician prefix validator
                      return null;
                    },
                    onChanged: (value) {
                      vendorController.addUpVendorDetailToLocal(
                          value, VendorDetailEnums.about);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
