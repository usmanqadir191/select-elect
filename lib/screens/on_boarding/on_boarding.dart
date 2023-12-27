import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class OnBoarding extends StatelessWidget {
  const OnBoarding({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(builder: (authController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        resizeToAvoidBottomInset: false,
        body: GestureDetector(
          onTap: () {
            authController.updateBaseUrlShiftingCounter();
          },
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          RichText(
                            text: TextSpan(
                                text: "${AppTexts.welcomeTo}\n",
                                style: AppTextStyle.headingsH4.copyWith(
                                  fontSize: 32.sp,
                                ),
                                children: [
                                  TextSpan(
                                    text: AppTexts.select,
                                    style: AppTextStyle.headingsH4.copyWith(
                                        fontSize: 32.sp,
                                        color: AppColors.primary),
                                  ),
                                  TextSpan(
                                    text: AppTexts.n,
                                    style: AppTextStyle.headingsH4.copyWith(
                                        fontSize: 32.sp,
                                        color: AppColors.accent),
                                  ),
                                  TextSpan(
                                    text: AppTexts.elect,
                                    style: AppTextStyle.headingsH4.copyWith(
                                        fontSize: 32.sp,
                                        color: AppColors.secondary500),
                                  ),
                                ]),
                          ),
                          WidgetSpacer(
                            height: 12.h,
                          ),
                          Text(
                            AppTexts.purpose,
                            style: TextStyle(fontSize: 16.sp),
                            // AppTextStyle.bodyNormalRegular.copyWith(
                            //     color: AppColors.generalSecondary, fontSize: 16.sp),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      // height: Get.height * .56,
                      padding: EdgeInsets.symmetric(
                        horizontal: 20.w,
                      ),
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                                AppAssets.whiteHouseLogo,
                              ),
                              fit: BoxFit.cover)),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          ///continue with email button widget
                          ///
                          MainButtonWithIcon(
                            onTap: () {
                              authController.isSocialSignup.value = false;
                              authController.update();
                              authController.isEmailSelected.value = true;
                              Get.toNamed(routeSignUp);
                            },
                            isActive: true,
                            title: AppTexts.signUpWithEmail,
                            color: AppColors.primary,
                            isOutlined: false,
                            isBefore: true,
                            textColor: AppColors.background,
                            iconPath: AppAssets.email,
                            iconColor: AppColors.background,
                          ),

                          //spacer
                          WidgetSpacer(
                            height: 8.h,
                          ),

                          ///continue with phone button widget
                          ///
                          MainButtonWithIcon(
                            onTap: () {
                              authController.isSocialSignup.value = false;
                              authController.update();
                              authController.isEmailSelected.value = false;
                              Get.toNamed(routeSignUp);
                            },
                            isActive: true,
                            title: AppTexts.continueWithPhone,
                            isBefore: true,
                            isOutlined: true,
                            textColor: AppColors.generalPrimary,
                            iconPath: AppAssets.phone,
                            iconColor: AppColors.generalPrimary,
                          ),

                          //       //spacer
                          //       WidgetSpacer(
                          //         height: 8.h,
                          //       ),
                          //
                          //       ///continue as guest button widget
                          //       MainButtonWithIcon(
                          //         onTap: () async {
                          //           bool navCheck = await Get.find<SplashController>()
                          //               .guestIsLogin();
                          //           if (navCheck) {
                          //             Get.offAllNamed(routeDashboard);
                          //             if (Get.context != null) {
                          //               // await checkVersion(Get.context!);
                          //             }
                          //             authController.isSocialSignup.value = false;
                          //             authController.update();
                          //             Get.find<UserController>().updateIsGuest(true);
                          //             Get.toNamed(routeDashboard);
                          //           }
                          //         },
                          //         title: AppTexts.continueAsGuest,
                          //         isActive: true,
                          //         isBefore: true,
                          //         isOutlined: true,
                          //         textColor: AppColors.generalPrimary,
                          //         iconPath: AppAssets.person,
                          //         iconColor: AppColors.generalPrimary,
                          //       ),
                        ],
                      ),
                    ),
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),

                  ///social login and already have an account widget
                  ///
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          //         Row(
                          //           mainAxisAlignment: MainAxisAlignment.center,
                          //           crossAxisAlignment: CrossAxisAlignment.center,
                          //           children: [
                          //             ///sign in with google button
                          //             GestureDetector(
                          //               onTap: () async {
                          //                 Util.showLoading(AppTexts.pleaseWait);
                          //                 UserLocalModel? userModel =
                          //                     await authController.googleAuthSignIn();
                          //                 if (userModel?.email != null) {
                          //                   GeneralResponseModel? generalResponseModel =
                          //                       await Get.find<AuthApiController>()
                          //                           .loginWithGoogle(userModel!);
                          //                   if (generalResponseModel?.status?.success ==
                          //                           false &&
                          //                       (generalResponseModel?.status?.message
                          //                               ?.contains(
                          //                                   "User does not exists") ??
                          //                           false)) {
                          //                     Get.toNamed(routeSignUp);
                          //                   }
                          //                 } else {
                          //                   Util.dismiss();
                          //                 }
                          //               },
                          //               child: CircleBorderedBox(
                          //                   child: ImageDisplayComponent(
                          //                 imagePath: AppAssets.googleLogo,
                          //                 height: 24.h,
                          //                 width: 24.w,
                          //               )),
                          //             ),
                          //
                          //             //spacer
                          //             WidgetSpacer(
                          //               width: 16.h,
                          //             ),
                          //
                          //             //sign in with apple button GestureDetector
                          //             GestureDetector(
                          //               onTap: () async {
                          //                 authController.connectedWith.value =
                          //                     AppTexts.connectedWithApple;
                          //                 authController.isSocialSignup.value = true;
                          //                 await authController.appleSignIn();
                          //                 authController.update();
                          //                 // Get.toNamed(routeSignUp);
                          //               },
                          //               child: CircleBorderedBox(
                          //                   child: Center(
                          //                 child: ImageDisplayComponent(
                          //                   imagePath: AppAssets.appleLogo,
                          //                   height: 24.h,
                          //                   width: 24.w,
                          //                 ),
                          //               )),
                          //             )
                          //           ],
                          //         ),
                          //         //spacer
                          //         WidgetSpacer(
                          //           height: 16.h,
                          //         ),

                          ///already have an account widget
                          ///
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                AppTexts.alreadyHaveAnAccount,
                                style: AppTextStyle.bodyNormalRegular,
                              ),
                              WidgetSpacer(
                                width: 2.w,
                              ),
                              InkWell(
                                onTap: () {
                                  authController.isSocialSignup.value = false;
                                  authController.update();
                                  Get.toNamed(routeLogin);
                                },
                                child: Text(
                                  AppTexts.login,
                                  style: AppTextStyle.headingsH4
                                      .copyWith(color: AppColors.secondary),
                                ),
                              )
                            ],
                          ),
                          WidgetSpacer(
                            height: 16.h,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
