import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class IntroduceBusiness extends StatelessWidget {
  const IntroduceBusiness({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
            showBackButton: true,
          ),
          body: ListView(
            scrollDirection: Axis.vertical,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            children: [
              Text(
                AppTexts.introVendor,
                style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp, height: 1.6),
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              Text(
                AppTexts.vendorGuideLine,
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(fontSize: 16.sp, color: AppColors.generalSecondary, height: 1.5),
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              // if (Get.find<UserController>().userModel.value.dob == null ||
              //     Get.find<UserController>().userModel.value.dob == "")
              //   Column(
              //     children: [
              //       Padding(
              //         padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
              //         child: Row(
              //           children: [
              //             CommonCheckboxButton(
              //               onTap: () {
              //                 vendorController.localAddVendor.value.is18YearsOld =
              //                     !vendorController.localAddVendor.value.is18YearsOld!;
              //                 vendorController.update();
              //               },
              //               svg: AppAssets.check,
              //               showBorder:
              //                   vendorController.localAddVendor.value.is18YearsOld!
              //                       ? false
              //                       : true,
              //               fillColor: vendorController.localAddVendor.value.is18YearsOld!
              //                   ? AppColors.primary
              //                   : AppColors.background,
              //               boxShape: BoxShape.circle,
              //               splashRadius: 20,
              //               height: 24.h,
              //               width: 24.w,
              //             ),
              //             WidgetSpacer(
              //               width: 8.w,
              //             ),
              //             GestureDetector(
              //               onTap: () {
              //                 vendorController.localAddVendor.value.is18YearsOld =
              //                     !vendorController.localAddVendor.value.is18YearsOld!;
              //                 vendorController.update();
              //               },
              //               child: Text(
              //                 AppTexts.iAm18Years,
              //                 style:
              //                     AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //       // WidgetSpacer(
              //       //   height: 8.h,
              //       // ),
              //     ],
              //   ),
              // Padding(
              //   padding: EdgeInsets.only(top: 8.h, bottom: 4.h),
              //   child: Row(
              //     children: [
              //       CommonCheckboxButton(
              //         onTap: () {
              //           vendorController.localAddVendor.value.isAmericanCitizen =
              //               !vendorController.localAddVendor.value.isAmericanCitizen!;
              //           vendorController.update();
              //         },
              //         svg: AppAssets.check,
              //         showBorder:
              //             vendorController.localAddVendor.value.isAmericanCitizen! ? false : true,
              //         fillColor: vendorController.localAddVendor.value.isAmericanCitizen!
              //             ? AppColors.primary
              //             : AppColors.background,
              //         boxShape: BoxShape.circle,
              //         splashRadius: 20,
              //         height: 24.h,
              //         width: 24.w,
              //       ),
              //       WidgetSpacer(
              //         width: 8.w,
              //       ),
              //       GestureDetector(
              //         onTap: () {
              //           vendorController.localAddVendor.value.isAmericanCitizen =
              //               !vendorController.localAddVendor.value.isAmericanCitizen!;
              //           vendorController.update();
              //         },
              //         child: Text(
              //           AppTexts.usaCitizen,
              //           style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
              WidgetSpacer(
                height: 24.h,
              ),
              SizedBox(
                width: double.infinity,
                child: MainButton(
                  onTap: () {
                    Get.toNamed(routeAddAnVendor);
                    // if (vendorController.localAddVendor.value.is18YearsOld! ||
                    //     (Get.find<UserController>().userModel.value.dob != null &&
                    //         Get.find<UserController>().userModel.value.dob != "")) {
                    // if (vendorController.localAddVendor.value.isAmericanCitizen!) {
                    //
                    // } else {
                    //   Util.showToast(AppTexts.citizenCheckMark);
                    // }
                    // } else {
                    //   Util.showToast(AppTexts.ageFactorCheckMark);
                    // }
                  },
                  isActive: true,
                  title: AppTexts.getStarted,
                  textColor: AppColors.white,
                ),
              )
            ],
          ));
    });
  }
}
