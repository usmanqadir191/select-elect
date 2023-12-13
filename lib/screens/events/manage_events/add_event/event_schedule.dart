import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class EventSchedule extends StatelessWidget {
  final bool? showAppBar;

  const EventSchedule({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventController>(builder: (eventController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true, title: "name", centerTitle: false)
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
                          controller: eventController.eventStartDate,
                          isRequired: true,
                          hintText: "19 Oct, 2023",
                          enabled: true,
                          readOnly: true,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 12.h),
                          onTap: () async {
                            DateTime? datetime =
                                await openCalenderToSelectDate(context, null);
                            if (datetime != null) {
                              eventController.localAddEvent.value.startDate =
                                  datetime.toString();
                              eventController.localAddEvent.value.endDate =
                                  null;
                              eventController.eventEndDate.text = "";
                              eventController.eventStartDate.text = formatDate(
                                  datetime, [dd, " ", M, ", ", yyyy]);
                              eventController.update();
                            }
                          },
                          validator: (value) {
                            return simpleValidator(
                                eventController.eventStartDate.text, null);
                          },
                          filled: false),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          outerLabelText: AppTexts.endDate,
                          controller: eventController.eventEndDate,
                          isRequired: true,
                          hintText: "20 Oct, 2023",
                          enabled: true,
                          readOnly: true,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 12.h),
                          onTap: () async {
                            DateTime? datetime = await openCalenderToSelectDate(
                                context,
                                DateTime.parse(eventController
                                        .localAddEvent.value.startDate ??
                                    DateTime.now().toString()));
                            if (datetime != null) {
                              eventController.localAddEvent.value.endDate =
                                  datetime.toString();
                              eventController.eventEndDate.text = formatDate(
                                  datetime, [dd, " ", M, ", ", yyyy]);
                              eventController.update();
                            }
                          },
                          validator: (value) {
                            return simpleValidator(
                                eventController.eventEndDate.text, null);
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
                          controller: eventController.startTime,
                          isRequired: true,
                          hintText: "12:00 PM",
                          enabled: true,
                          readOnly: true,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 12.h),
                          onTap: () async {
                            TimeOfDay? startTime = await openTimePicker(
                                context,
                                true,
                                eventController.localAddEvent.value.startTime);
                            if (startTime != null) {
                              eventController.startTime.text =
                                  // ignore: use_build_context_synchronously
                                  functionToFormatTheTime(
                                      startTime, context, false);
                              eventController.localAddEvent.value.startTime =
                                  startTime;
                            }
                          },
                          validator: (value) {
                            return simpleValidator(
                                eventController.startTime.text, null);
                          },
                          filled: false),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          outerLabelText: AppTexts.endTime,
                          controller: eventController.endTime,
                          isRequired: true,
                          hintText: "20 Oct, 2023",
                          enabled: true,
                          readOnly: true,
                          contentPadding: EdgeInsets.symmetric(
                              horizontal: 12.w, vertical: 12.h),
                          onTap: () async {
                            TimeOfDay? endTime = await openTimePicker(
                                context,
                                false,
                                eventController.localAddEvent.value.startTime);
                            if (endTime != null) {
                              eventController.endTime.text =
                                  // ignore: use_build_context_synchronously
                                  functionToFormatTheTime(
                                      endTime, context, false);
                              eventController.localAddEvent.value.endTime =
                                  endTime;
                            }
                            eventController.update();
                          },
                          validator: (value) {
                            return simpleValidator(
                                eventController.endTime.text, null);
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
