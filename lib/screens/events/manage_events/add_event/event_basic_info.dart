import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class EventBasicInfo extends StatelessWidget {
  final bool? showAppBar;
  const EventBasicInfo({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventController>(builder: (eventController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(showBackButton: true, title: "name", centerTitle: false)
            : null,
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: eventController.eventDetailFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.createAnEvent,
                  style: AppTextStyle.headingsH5,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.eventName,
                    isRequired: true,
                    hintText: "Name",
                    // initialText:
                    //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                    enabled: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.name);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.name);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.category,
                    isRequired: true,
                    hintText: "Category",
                    // initialText:
                    //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                    enabled: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.category);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.category);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                    label: AppTexts.partyAffiliation,
                    // value:
                    // partyController.localAddParty.value.partyDetails.partyAffiliation,
                    isRequired: false,
                    hintText: Text(
                      AppTexts.partyAffiliation,
                      style: AppTextStyle.bodyNormalRegular
                          .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    items: Get.find<AppConfigController>()
                        .partyAffiliations
                        .map((GlobalPartyLevelModel item) =>
                            DropdownMenuItem<GlobalPartyLevelModel>(
                              value: item,
                              child: Text(
                                item.name ?? "",
                                style: AppTextStyle.bodyNormalRegular,
                                // overflow: TextOverflow.ellipsis,
                              ),
                            ))
                        .toList(),
                    onChanged: (dynamic value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.partyAffiliation);
                      return null;
                    },
                    onSaved: (dynamic value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.partyAffiliation);
                      return null;
                    }),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.mapLocation,
                    isRequired: true,
                    hintText: "Location",
                    // initialText:
                    //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                    enabled: true,
                    suffixSvg: AppAssets.marker,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.location);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.location);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  label: AppTexts.politicalLevel,
                  // value: partyController.localAddParty.value.partyDetails.partyLevel,
                  isRequired: false,
                  hintText: Text(
                    AppTexts.politicalLevel,
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: Get.find<AppConfigController>()
                      .levels
                      .map((GlobalPartyLevelModel item) =>
                          DropdownMenuItem<GlobalPartyLevelModel>(
                            value: item,
                            child: Text(
                              item.name!,
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  validator: (value) {
                    return null;
                  },
                  onSaved: (value) {
                    eventController.addUpEventDetailToLocalModel(
                        value, AddEventDetailEnum.politicalLevel);
                    return null;
                  },
                  onChanged: (dynamic value) {
                    eventController.addUpEventDetailToLocalModel(
                        value, AddEventDetailEnum.politicalLevel);
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.eventDescription,
                    isRequired: true,
                    hintText: "Description",
                    // initialText:
                    //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                    enabled: true,
                    minLines: 6,
                    maxLines: 8,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.description);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.description);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 42.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
