import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class EventSchedule extends StatelessWidget {
  final bool? showAppBar;
  const EventSchedule({super.key, this.showAppBar});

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
            key: eventController.eventScheduleFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.dateTime,
                  style: AppTextStyle.headingsH5,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          outerLabelText: AppTexts.startDate,
                          isRequired: false,
                          hintText: "19 Oct, 2023",
                          // initialText:
                          //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                          enabled: true,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {
                            eventController.addUpEventScheduleToLocalModel(
                                value, AddEventScheduleEnum.startDate);
                          },
                          validator: (value) {
                            return null;
                          },
                          onChanged: (value) {
                            eventController.addUpEventScheduleToLocalModel(
                                value, AddEventScheduleEnum.startDate);
                          },
                          filled: false),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          outerLabelText: AppTexts.endDate,
                          isRequired: false,
                          hintText: "20 Oct, 2023",
                          // initialText:
                          //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                          enabled: true,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {
                            eventController.addUpEventScheduleToLocalModel(
                                value, AddEventScheduleEnum.endDate);
                          },
                          validator: (value) {
                            return null;
                          },
                          onChanged: (value) {
                            eventController.addUpEventScheduleToLocalModel(
                                value, AddEventScheduleEnum.endDate);
                          },
                          filled: false),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          outerLabelText: AppTexts.startTime,
                          isRequired: false,
                          hintText: "12:00 PM",
                          // initialText:
                          //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                          enabled: true,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {
                            eventController.addUpEventScheduleToLocalModel(
                                value, AddEventScheduleEnum.startTime);
                          },
                          validator: (value) {
                            return null;
                          },
                          onChanged: (value) {
                            eventController.addUpEventScheduleToLocalModel(
                                value, AddEventScheduleEnum.startTime);
                          },
                          filled: false),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          outerLabelText: AppTexts.endTime,
                          isRequired: false,
                          hintText: "20 Oct, 2023",
                          // initialText:
                          //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                          enabled: true,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {
                            eventController.addUpEventScheduleToLocalModel(
                                value, AddEventScheduleEnum.endTime);
                          },
                          validator: (value) {
                            return null;
                          },
                          onChanged: (value) {
                            eventController.addUpEventScheduleToLocalModel(
                                value, AddEventScheduleEnum.endTime);
                          },
                          filled: false),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
