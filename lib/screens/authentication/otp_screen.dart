import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_otp.dart';

class EnterOTPScreen extends StatelessWidget {
  final bool? isLogin;

  const EnterOTPScreen({Key? key, this.isLogin = false}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(
        builder: (authenticationController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 19.sp),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              WidgetSpacer(
                height: 8.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.confirmPhoneNumber,
                    style: AppTextStyle.headingsH4.copyWith(fontSize: 30.sp),
                  ),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonOTP(
                phoneNumber:
                    authenticationController.userLocaleModel.value.phone ?? "",
                isLogin: isLogin,
              ),
            ],
          ),
        ),
      );
    });
  }
}
