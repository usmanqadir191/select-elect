import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:google_places_flutter/model/prediction.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_category_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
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
                  eventController.localAddEvent.value.isUpdate ?? false
                      ? AppTexts.editEvent
                      : AppTexts.createAnEvent,
                  style: AppTextStyle.headingsH5,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.eventName,
                    isRequired: true,
                    hintText: "Name",
                    initialText: eventController.localAddEvent.value.eventName,
                    enabled: true,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      eventController.addUpEventDetailToLocalModel(value, AddEventDetailEnum.name);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      eventController.addUpEventDetailToLocalModel(value, AddEventDetailEnum.name);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                    label: AppTexts.category,
                    value: eventController.localAddEvent.value.category ??
                        (Get.find<AppConfigController>().eventCategoriesList.isNotEmpty
                            ? Get.find<AppConfigController>().eventCategoriesList.first
                            : null),
                    isRequired: true,
                    hintText: Text(
                      AppTexts.category,
                      style: AppTextStyle.bodyNormalRegular
                          .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    items: Get.find<AppConfigController>()
                        .eventCategoriesList
                        .map((GlobalCategoryModel item) => DropdownMenuItem<GlobalCategoryModel>(
                              value: item,
                              child: Text(
                                item.title ?? "",
                                style: AppTextStyle.bodyNormalRegular,
                                // overflow: TextOverflow.ellipsis,
                              ),
                            ))
                        .toList(),
                    onChanged: (dynamic value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.category);
                      return null;
                    },
                    validator: (value) {
                      return simpleValidator(value?.title, null);
                    },
                    onSaved: (dynamic value) {
                      eventController.addUpEventDetailToLocalModel(
                          value, AddEventDetailEnum.category);
                      return null;
                    }),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                    label: AppTexts.affiliation,
                    value: eventController.localAddEvent.value.partyAffiliation,
                    isRequired: false,
                    hintText: Text(
                      AppTexts.affiliation,
                      style: AppTextStyle.bodyNormalRegular
                          .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    items: Get.find<AppConfigController>()
                        .partyAffiliations
                        .map(
                            (GlobalPartyLevelModel item) => DropdownMenuItem<GlobalPartyLevelModel>(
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
                PhoneFieldWidgets.phoneFieldLabel(labelText: AppTexts.location, isRequired: true),
                WidgetSpacer(
                  height: 8.h,
                ),
                SizedBox(
                  height: 50.h,
                  child: GooglePlaceAutoCompleteTextField(
                    textEditingController: eventController.addressSearchController,
                    googleAPIKey: "AIzaSyDVN0xUNB5NGGXqSPXln5f8sJdFYVOeMtQ",
                    textStyle: AppTextStyle.bodyNormalRegular.copyWith(height: 1.6),
                    inputDecoration: InputDecoration(
                        isDense: true,
                        focusedBorder: InputBorder.none,
                        hintStyle: AppTextStyle.bodyNormalRegular
                            .copyWith(color: AppColors.generalPlaceHolder, fontSize: 14.sp),
                        hintText: AppTexts.searchAddress,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                        enabledBorder: InputBorder.none,
                        border: InputBorder.none,
                        errorBorder: InputBorder.none,
                        suffixIcon: GestureDetector(
                          onTap: () async {
                            eventController.addressSearchController.text =
                                await getCurrentPosition() ?? "";
                            eventController.localAddEvent.value.location =
                                eventController.addressSearchController.text;
                            eventController.update();
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: SizedBox(
                                  child: Center(
                                    child: SvgPicture.asset(
                                      AppAssets.marker,
                                      height: 18.w,
                                      width: 18.w,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )),
                    isCrossBtnShown: false,
                    debounceTime: 200,
                    countries: const ["US"],
                    isLatLngRequired: true,
                    getPlaceDetailWithLatLng: (Prediction prediction) {},
                    itemClick: (Prediction prediction) {
                      eventController.addressSearchController.text = prediction.description!;
                      eventController.localAddEvent.value.location = prediction.description!;
                      eventController.addressSearchController.selection =
                          TextSelection.fromPosition(
                              TextPosition(offset: prediction.description?.length ?? 0));

                      eventController.update();
                    },

                    showError: true,
                    itemBuilder: (context, index, Prediction prediction) {
                      return Container(
                        padding: const EdgeInsets.all(10),
                        child: Row(
                          children: [
                            const Icon(Icons.location_on),
                            SizedBox(
                              width: 7.w,
                            ),
                            Expanded(child: Text(prediction.description ?? ""))
                          ],
                        ),
                      );
                    },
                    seperatedBuilder: const Divider(),
                    // want to show close icon
                  ),
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  label: AppTexts.level,
                  value: eventController.localAddEvent.value.politicalLevel,
                  isRequired: false,
                  hintText: Text(
                    AppTexts.level,
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: Get.find<AppConfigController>()
                      .levels
                      .map((GlobalPartyLevelModel item) => DropdownMenuItem<GlobalPartyLevelModel>(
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
                    initialText: eventController.localAddEvent.value.description,
                    enabled: true,
                    minLines: 6,
                    maxLines: 8,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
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
