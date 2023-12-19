import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AppConfigController>(builder: (appConfigController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                AppTexts.privacyPolicy,
                style: AppTextStyle.headingsH4.copyWith(fontSize: 28.sp),
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              Html(
                data: appConfigController.privacyPolicy.toString(),
                shrinkWrap: true,
                style: {
                  "b": Style(
                    fontSize: FontSize(16),
                    textAlign: TextAlign.left,
                  ),
                  'p': Style(fontSize: FontSize(16), color: AppColors.generalSecondary),
                  'li': Style(fontSize: FontSize(16), color: AppColors.generalSecondary),
                  '*': Style(margin: Margins.zero),
                },
              ),
            ],
          ),
        ),
      );
    });
  }
}
