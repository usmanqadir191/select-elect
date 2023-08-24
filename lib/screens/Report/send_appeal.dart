import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class NotificationSendAppeal extends StatelessWidget {
  const NotificationSendAppeal({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppTexts.sendAppeal,
              style: AppTextStyle.headingsH4.copyWith(fontSize: 32.sp),
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: '',
                showLabel: false,
                hintText: AppTexts.writeYourAppealHere,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  ///TODO of email on saved
                },
                validator: (value) {
                  ///TODO of write appeal validator
                  // return simpleValidator(value, null);
                  return null;
                },
                maxLines: 4,
                minLines: 4,
                filled: false),
            WidgetSpacer(
              height: 24.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                title: AppTexts.submit,
                isActive: true,
                textColor: AppColors.white,
                onTap: () {
                  Get.toNamed(routeReportSuccess);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
