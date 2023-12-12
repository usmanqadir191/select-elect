import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class SendMeetingMinutes extends StatelessWidget {
  const SendMeetingMinutes({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(actions: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: MainButton(
                onTap: () async {
                  await meetingController.sendMeetingMinutesRequest(
                      meetingController.meetingDetails!.id!,
                      meetingController.meetingMinutes!);
                },
                padding: EdgeInsets.only(bottom: 3.h, left: 12.w, right: 12.w),
                textColor: AppColors.white,
                isActive: meetingController.meetingMinutes?.isNotEmpty,
                title: AppTexts.submit),
          )
        ]),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppTexts.sendMeetingMinutesToInviteesHeading,
                style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp),
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.meetingMinutes,
                  showLabel: true,
                  hintText: AppTexts.typeHere,
                  initialText: meetingController.meetingMinutes,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    meetingController.meetingMinutes = value;
                    meetingController.update();
                  },
                  validator: (value) {
                    return null;
                  },
                  onChanged: (value) {
                    meetingController.meetingMinutes = value;
                    meetingController.update();
                  },
                  maxLines: 6,
                  minLines: 5,
                  filled: false),
              WidgetSpacer(
                height: 24.h,
              )
            ],
          ),
        ),
      );
    });
  }
}
