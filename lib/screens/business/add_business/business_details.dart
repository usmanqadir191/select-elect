import 'dart:developer';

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
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/model/local/add_vendor/add_vendor_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_switch.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:textfield_tags/textfield_tags.dart';

class BusinessDetails extends StatefulWidget {
  final bool? showAppBar;

  const BusinessDetails({super.key, this.showAppBar});

  @override
  State<BusinessDetails> createState() => _BusinessDetailsState();
}

class _BusinessDetailsState extends State<BusinessDetails> {
  double? _distanceToField;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _distanceToField = MediaQuery.of(context).size.width;
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return WillPopScope(
        onWillPop: () async {
          if (widget.showAppBar == true) {
            vendorController.localAddVendor.value = AddVendorModel();
          }
          return true;
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: widget.showAppBar == true
              ? customAppBar(
                  showBackButton: true,
                  title: vendorController.vendorOrBusinessDetail?.name,
                  centerTitle: false,
                  onLeadingTap: () {
                    if (widget.showAppBar == true) {
                      vendorController.localAddVendor.value = AddVendorModel();
                    }
                  })
              : null,
          body: Form(
            key: vendorController.vendorDetailsFormKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
                      hintText: "Name",
                      initialText: vendorController
                          .localAddVendor.value.vendorDetailModel?.vendorName,
                      enabled: true,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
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
                  CommonDropdownFormField(
                    dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                    label: AppTexts.state,
                    value: vendorController
                            .localAddVendor.value.vendorDetailModel?.state ??
                        Get.find<AppConfigController>().states.first,
                    hintText: Text(
                      AppTexts.egArizona,
                      style: AppTextStyle.bodyNormalRegular.copyWith(
                          fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    validator: (value) {
                      return null;
                    },
                    isRequired: true,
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
                        if (Get.find<AppConfigController>().states[i].id ==
                            value.id) {
                          vendorController.cityList =
                              Get.find<AppConfigController>()
                                      .states[i]
                                      .stateCities ??
                                  [];
                          vendorController.update();
                        }
                      }
                      vendorController.addUpVendorDetailToLocal(
                          value, VendorDetailEnums.stateId);
                      return null;
                    },
                    onSaved: (v) {
                      vendorController.addUpVendorDetailToLocal(
                          v, VendorDetailEnums.stateId);
                      return;
                    },
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonDropdownFormField(
                    dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                    label: AppTexts.city,
                    value: vendorController
                        .localAddVendor.value.vendorDetailModel?.city,
                    hintText: Text(
                      AppTexts.egArizona,
                      style: AppTextStyle.bodyNormalRegular.copyWith(
                          fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    validator: (value) {
                      return null;
                    },
                    isRequired: true,
                    items: vendorController.cityList
                        .map((GlobalCityModel i) =>
                            DropdownMenuItem<GlobalCityModel>(
                              value: i,
                              child: Text(
                                i.name!,
                                style: AppTextStyle.bodyNormalRegular,
                              ),
                            ))
                        .toList(),
                    onChanged: (dynamic value) {
                      vendorController.addUpVendorDetailToLocal(
                          value, VendorDetailEnums.cityId);
                      return null;
                    },
                    onSaved: (v) {
                      vendorController.addUpVendorDetailToLocal(
                          v, VendorDetailEnums.cityId);
                      return;
                    },
                  ),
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
                  Text(
                    AppTexts.services,
                    style:
                        AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  TextFieldTags(
                    textfieldTagsController: vendorController.tagController,
                    textSeparators: const [' ', ','],
                    initialTags: vendorController
                        .localAddVendor.value.vendorDetailModel?.servicesTag,
                    letterCase: LetterCase.normal,
                    validator: (String tag) {
                      if (vendorController.tagController!.getTags!
                          .contains(tag)) {
                        return 'you already entered that';
                      }
                      return null;
                    },
                    inputfieldBuilder:
                        (context, tec, fn, error, onChanged, onSubmit) {
                      return ((context, sc, tags, onTagDelete) {
                        return TextField(
                          controller: tec,
                          focusNode: fn,
                          decoration: InputDecoration(
                            isDense: true,
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              borderSide: const BorderSide(
                                color: AppColors.generalTertiary,
                                width: 1,
                              ),
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              borderSide: const BorderSide(
                                color: AppColors.generalTertiary,
                                width: 1,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              borderSide: const BorderSide(
                                color: AppColors.generalTertiary,
                                width: 1,
                              ),
                            ),
                            hintText: vendorController.tagController!.hasTags
                                ? ''
                                : AppTexts.addCommaToSeparate,
                            hintStyle: AppTextStyle.bodyNormalRegular
                                .copyWith(color: AppColors.generalPlaceHolder),
                            prefixIconConstraints: BoxConstraints(
                                maxWidth: _distanceToField! * 0.74,
                                minHeight: 3.w),
                            prefixIcon: tags.isNotEmpty
                                ? SingleChildScrollView(
                                    controller: sc,
                                    scrollDirection: Axis.horizontal,
                                    physics: const BouncingScrollPhysics(),
                                    child: Row(
                                        children: tags.map((String tag) {
                                      return Container(
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.all(
                                            Radius.circular(400.r),
                                          ),
                                          color: AppColors.primary,
                                        ),
                                        margin: EdgeInsets.only(
                                            left: 4.w,
                                            right:
                                                tags.length > 4 ? 30.w : 4.w),
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 8.w, vertical: 4.h),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            InkWell(
                                              child: Text(tag.capitalize ?? "",
                                                  style: AppTextStyle
                                                      .captionMedium
                                                      .copyWith(
                                                    color: AppColors.white,
                                                  )),
                                              onTap: () {},
                                            ),
                                            const SizedBox(width: 4.0),
                                            InkWell(
                                              child: SvgPicture.asset(
                                                AppAssets.cross,
                                                height: 12.w,
                                                width: 12.w,
                                                color: AppColors.white,
                                              ),
                                              onTap: () {
                                                onTagDelete(tag);
                                                vendorController
                                                    .localAddVendor
                                                    .value
                                                    .vendorDetailModel
                                                    ?.servicesTag
                                                    ?.remove(tag);
                                                vendorController.update();
                                              },
                                            )
                                          ],
                                        ),
                                      );
                                    }).toList()),
                                  )
                                : null,
                          ),
                          onChanged: (value) {
                            //
                          },
                          onSubmitted: (v) {
                            onSubmit!(v);
                            log(v.toString());
                            vendorController.addUpVendorDetailToLocal(
                                v, VendorDetailEnums.services);
                          },
                        );
                      });
                    },
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.about,
                      isRequired: false,
                      hintText: AppTexts.writeHere,
                      minLines: 4,
                      maxLines: 4,
                      initialText: vendorController
                          .localAddVendor.value.vendorDetailModel?.about,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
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
                  if (widget.showAppBar == true)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        WidgetSpacer(
                          height: 16.h,
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: MainButton(
                              onTap: () {
                                if (vendorController
                                    .validateVendorDetailsForm()) {
                                  if (widget.showAppBar ?? false) {
                                    if (vendorController
                                        .vendorDetailsFormKey.currentState!
                                        .validate()) {
                                      vendorController
                                          .vendorDetailsFormKey.currentState!
                                          .save();
                                      vendorController.localAddVendor.value
                                              .selectedVendorId =
                                          vendorController
                                              .currentVendorId?.value;
                                      vendorController
                                          .updateVendorPersonalInfoRequest(
                                              vendorController
                                                  .localAddVendor.value);
                                    }
                                  }
                                }
                              },
                              isActive: true,
                              title: AppTexts.update),
                        ),
                      ],
                    ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
