// ignore_for_file: use_build_context_synchronously
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonOTP extends StatefulWidget {
  final String phoneNumber;

  const CommonOTP({
    Key? key,
    required this.phoneNumber,
  }) : super(key: key);

  @override
  State<CommonOTP> createState() => _CommonOTPState();
}

class _CommonOTPState extends State<CommonOTP> {
  final focusNode = FocusNode();
  bool isActive = false;
  Timer? _timer;
  int _start = 60;
  String? otp;

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
      (Timer timer) {
        if (_start == 0) {
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    _timer!.cancel();
    // TODO: implement dispose
    super.dispose();
  }

  bool showError = false;
  final _pinPutController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(
        builder: (authenticationConroller) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              RichText(
                textAlign: TextAlign.start,
                text: TextSpan(
                  text: '${AppTexts.confirmationCodeSent} \n',
                  style: AppTextStyle.bodySmallMedium.copyWith(
                    color: AppColors.generalSecondary,
                  ),
                  children: <TextSpan>[
                    TextSpan(
                        text: '${widget.phoneNumber} ',
                        style: AppTextStyle.bodySmallBold.copyWith(
                          color: AppColors.generalSecondary,
                        )),
                  ],
                ),
              ),
            ],
          ),
          WidgetSpacer(
            height: 20.h,
          ),
          Pinput(
            controller: _pinPutController,
            length: 6,
            obscureText: true,
            obscuringWidget: Container(
              height: 12.h,
              width: 12.h,
              decoration: const BoxDecoration(
                  color: AppColors.generalPrimary, shape: BoxShape.circle),
            ),
            pinContentAlignment: Alignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            focusNode: focusNode,
            defaultPinTheme: defaultPinTheme,
            onCompleted: (pin) async {
              isActive = true;
              otp = pin;
              setState(() {});
            },
            onChanged: (c) {
              isActive = false;
              setState(() {});
            },
            focusedPinTheme: defaultPinTheme.copyWith(
                height: 60.h,
                width: 85.h,
                // padding: EdgeInsets.only(right: 12.w),
                decoration: BoxDecoration(
                    color: AppColors.background,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: AppColors.primary))),
            errorPinTheme: defaultPinTheme.copyWith(
              height: 85.h,
              width: 60.h,
              decoration: BoxDecoration(
                color: AppColors.generalTertiary,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          WidgetSpacer(
            height: 24.h,
          ),
          SizedBox(
            width: double.infinity,
            child: MainButton(
              onTap: () {
                authenticationConroller.verifyPhoneNumber(otp!);
                Get.toNamed(routeDashboard);
              },
              isActive: isActive,
              height: 55.h,
              title: isActive
                  ? AppTexts.didNotGetTheCode
                  : "${AppTexts.didNotGetTheCode}(${_start.toString()})",
              textColor: AppColors.white,
            ),
          ),
        ],
      );
    });
  }

  final defaultPinTheme = PinTheme(
    width: 85.h,
    height: 60.h,
    margin: EdgeInsets.symmetric(horizontal: 1.w),
    textStyle: AppTextStyle.headingsH4,
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.generalTertiary),
    ),
  );
}
