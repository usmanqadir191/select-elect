import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class AddPartySubmitSuccess extends StatelessWidget {
  final bool? showAppBar;

  const AddPartySubmitSuccess({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgDisplayComponent(
                iconPath: AppAssets.applicationSubmitted,
                height: 300.h,
                width: double.infinity,
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              Text(
                AppTexts.applicationSubmitted,
                style: AppTextStyle.headingsH5
                    .copyWith(fontSize: 24.sp, height: 1.9),
                textAlign: TextAlign.center,
              ),
              Text(
                partyController.isParty.isTrue
                    ? AppTexts.partyCreationApplicationSubmittedDetail
                    : AppTexts.organizationCreationApplicationSubmittedDetail,
                style: AppTextStyle.bodySmallRegular
                    .copyWith(fontSize: 14.sp, height: 1.6),
                textAlign: TextAlign.center,
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              MainButton(
                  onTap: () {
                    partyController.currentStep.value = 1;
                    partyController.update();
                    Get.back();
                    Get.back();
                    Get.back();
                  },
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  isActive: true,
                  title: partyController.isParty.isTrue
                      ? AppTexts.goToParty
                      : AppTexts.goToOrganization)
            ],
          ),
        ),
      );
    });
  }
}
