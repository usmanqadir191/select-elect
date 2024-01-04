import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_vendor/add_vendor_model.dart';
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
              WidgetSpacer(
                height: 24.h,
              ),
              SizedBox(
                width: double.infinity,
                child: MainButton(
                  onTap: () {
                    vendorController.localAddVendor.value = AddVendorModel();
                    vendorController.update();
                    Get.toNamed(routeAddAnVendor);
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
