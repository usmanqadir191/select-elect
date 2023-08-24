import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Report ${Get.arguments['reportFrom']}",
              style: AppTextStyle.headingsH4.copyWith(fontSize: 32.sp),
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            RichText(
              text: TextSpan(
                text: 'Tell us why you are reporting ',
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(color: AppColors.generalSecondary),
                children: <TextSpan>[
                  TextSpan(
                      text: 'Joseph Biden',
                      style: AppTextStyle.bodyNormalBold
                          .copyWith(color: AppColors.generalSecondary)),
                ],
              ),
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            CommonDropdownFormField(
              label: AppTexts.natureOfIssue,
              hintText: Text(
                AppTexts.select,
                style: AppTextStyle.bodyNormalRegular,
              ),
              items: natureOfIssue
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {
                // homeController.filterState.value = value;
                // homeController.update();
                return null;
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: '',
                showLabel: false,
                hintText: AppTexts.writeYourComplainHere,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  ///TODO of email on saved
                },
                validator: (value) {
                  return simpleValidator(value, null);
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
