import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class BusinessLocationSearch extends StatelessWidget {
  BusinessLocationSearch({super.key});

  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Padding(
        padding: EdgeInsets.symmetric(vertical: 40.h),
        child: SafeArea(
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
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.state,
                  hintText: Text(
                    AppTexts.egArizona,
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  validator: (value) {
                    return null;
                  },
                  isRequired: false,
                  items: Get.find<AppConfigController>()
                      .states
                      .map((GlobalStateModel item) => DropdownMenuItem<GlobalStateModel>(
                            value: item,
                            child: Text(
                              item.state!,
                              style: AppTextStyle.bodyNormalRegular,
                            ),
                          ))
                      .toList(),
                  onChanged: (dynamic value) {
                    for (int i = 0; i < Get.find<AppConfigController>().states.length; i++) {
                      if (Get.find<AppConfigController>().states[i].state ==
                          value.state.toString()) {
                        vendorController.cityList =
                            Get.find<AppConfigController>().states[i].stateCities ?? [];
                        vendorController.update();
                      }
                    }
                    vendorController.businessSearchModel.value.temStateId = value.id;
                    vendorController.businessSearchModel.value.temStateName =
                        value.state.toString();
                    vendorController.update();
                    return null;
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
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  validator: (value) {
                    return null;
                  },
                  isRequired: false,
                  items: vendorController.cityList
                      .map((GlobalCityModel i) => DropdownMenuItem<GlobalCityModel>(
                            value: i,
                            child: Text(
                              i.name!,
                              style: AppTextStyle.bodyNormalRegular,
                            ),
                          ))
                      .toList(),
                  onChanged: (dynamic value) {
                    vendorController.businessSearchModel.value.temCityId = value.id;
                    vendorController.businessSearchModel.value.temCityName = value.name.toString();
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
                    isActive: vendorController.businessSearchModel.value.temStateId != null ||
                            vendorController.businessSearchModel.value.temCityId != null
                        ? true
                        : false,
                    textColor: vendorController.businessSearchModel.value.temStateId != null ||
                            vendorController.businessSearchModel.value.temCityId != null
                        ? AppColors.white
                        : AppColors.generalOnDisabled,
                    onTap: () {
                      vendorController.assignBusinessLocationSearchTempValueToMain();
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        vendorController.myBusinessSearch = null;
                        vendorController.update();
                        vendorController.getBusinessSearchListingRequest();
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
    });
  }
}
