import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_party/party_detail_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/checkbox_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/util.dart';

class IntroduceParty extends StatelessWidget {
  final bool? isParty;

  const IntroduceParty({super.key, this.isParty});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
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
                isParty == true
                    ? AppTexts.introduceParty
                    : AppTexts.introAnOrganization,
                style: AppTextStyle.headingsH5
                    .copyWith(fontSize: 24.sp, height: 1.6),
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              Text(
                isParty == true
                    ? AppTexts.partyIntroGuideLines
                    : AppTexts.organizationGuideLine,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.generalSecondary,
                    height: 1.5),
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              if (Get.find<UserController>().userModel.value.dob == null ||
                  Get.find<UserController>().userModel.value.dob == "")
                Column(
                  children: [
                    Row(
                      children: [
                        CommonCheckboxButton(
                          onTap: () {
                            partyController.localAddParty.value.is18YearsOld =
                                !partyController
                                    .localAddParty.value.is18YearsOld!;
                            partyController.localAddParty.value.partyDetails =
                                PartyDetailModel();
                            partyController.update();
                          },
                          svg: AppAssets.check,
                          showBorder:
                              partyController.localAddParty.value.is18YearsOld!
                                  ? false
                                  : true,
                          fillColor:
                              partyController.localAddParty.value.is18YearsOld!
                                  ? AppColors.primary
                                  : AppColors.background,
                          boxShape: BoxShape.circle,
                          splashRadius: 20,
                          height: 24.h,
                          width: 24.w,
                        ),
                        WidgetSpacer(
                          width: 8.w,
                        ),
                        GestureDetector(
                          onTap: () {
                            partyController.localAddParty.value.is18YearsOld =
                                !partyController
                                    .localAddParty.value.is18YearsOld!;
                            partyController.update();
                          },
                          child: Text(
                            AppTexts.iAm18Years,
                            style: AppTextStyle.bodyNormalRegular
                                .copyWith(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                  ],
                ),
              Row(
                children: [
                  CommonCheckboxButton(
                    onTap: () {
                      partyController.localAddParty.value.isAmericanCitizen =
                          !partyController
                              .localAddParty.value.isAmericanCitizen!;
                      partyController.update();
                    },
                    svg: AppAssets.check,
                    showBorder:
                        partyController.localAddParty.value.isAmericanCitizen!
                            ? false
                            : true,
                    fillColor:
                        partyController.localAddParty.value.isAmericanCitizen!
                            ? AppColors.primary
                            : AppColors.background,
                    boxShape: BoxShape.circle,
                    splashRadius: 20,
                    height: 24.h,
                    width: 24.w,
                  ),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  GestureDetector(
                    onTap: () {
                      partyController.localAddParty.value.isAmericanCitizen =
                          !partyController
                              .localAddParty.value.isAmericanCitizen!;
                      partyController.update();
                    },
                    child: Text(
                      AppTexts.usaCitizen,
                      style:
                          AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                    ),
                  ),
                ],
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              SizedBox(
                width: double.infinity,
                child: MainButton(
                  onTap: () {
                    if (partyController.localAddParty.value.is18YearsOld! ||
                        (Get.find<UserController>().userModel.value.dob !=
                                null &&
                            Get.find<UserController>().userModel.value.dob !=
                                "")) {
                      if (partyController
                          .localAddParty.value.isAmericanCitizen!) {
                        partyController.localAddParty.value.profilePhoto = null;
                        partyController.localAddParty.value.coverPhoto = null;
                        partyController.localAddParty.value.currentPartyId =
                            null;
                        if (isParty == true) {
                          partyController
                              .prefillPartyDetailFormDropdownFields();
                        } else {
                          partyController
                              .prefillOrganizationDetailFromDropdownFields();
                        }
                        partyController.prefillPartyDetailFormDropdownFields();
                        Get.toNamed(routeAddParty, arguments: isParty);
                        partyController.updateIsParty(isParty ?? true);
                      } else {
                        Util.showToast(AppTexts.citizenCheckMark);
                      }
                    } else {
                      Util.showToast(AppTexts.ageFactorCheckMark);
                    }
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
