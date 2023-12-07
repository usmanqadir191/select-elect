import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/screens/business/add_business/business_details.dart';
import 'package:select_elect/screens/business/add_business/contact_info.dart';
import 'package:select_elect/screens/business/add_business/upload_vendor_image.dart';
import 'package:select_elect/screens/business/add_business/vendor_verify_document.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_stepper.dart';

class AddNewVendor extends StatelessWidget {
  const AddNewVendor({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              onLeadingTap: () {
                if (vendorController.currentStep.value == 1 ||
                    vendorController.currentStep.value == 3 ||
                    vendorController.currentStep.value == 4) {
                  if (vendorController.currentStep.value == 3 ||
                      vendorController.currentStep.value == 4) {
                    Get.back();
                    Get.back();
                  } else {
                    Get.back();
                  }
                  vendorController.updateStep(1);
                } else {
                  vendorController
                      .updateStep(vendorController.currentStep.value - 1);
                }
              },
              showBackButton: true,
              centerTitle: false,
              actions: [
                Center(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: MainButton(
                        onTap: () async {
                          if (vendorController.checkForAddVendorState() ==
                                  AppTexts.next ||
                              vendorController.checkForAddVendorState() ==
                                  AppTexts.skip) {
                            if (vendorController.currentStep.value == 1 ||
                                vendorController.currentStep.value == 2) {
                              if (vendorController.currentStep.value == 1) {
                                if (vendorController
                                    .validateVendorDetailsForm()) {
                                  vendorController
                                      .vendorDetailsFormKey.currentState!
                                      .save();
                                  log("tags => ${vendorController.localAddVendor.value.vendorDetailModel?.servicesTag.toString()}");
                                  vendorController.updateStep(
                                      vendorController.currentStep.value + 1);
                                }
                              } else {
                                if (vendorController
                                    .validateVendorContactInfoForm()) {
                                  log("tags => ${vendorController.localAddVendor.value.vendorDetailModel?.servicesTag.toString()}");
                                  vendorController
                                      .vendorContactInfoFormKey.currentState!
                                      .save();
                                  vendorController.createVendorRequest(
                                      vendorController.localAddVendor.value);
                                }
                              }
                            } else if (vendorController.currentStep.value ==
                                3) {
                              if (vendorController
                                          .localAddVendor.value.profilePhoto !=
                                      null ||
                                  vendorController
                                          .localAddVendor.value.coverPhoto !=
                                      null) {
                                GeneralResponseModel? generalResponseModel =
                                    await vendorController
                                        .uploadProfileAndBannerImagesRequest(
                                            vendorController
                                                .localAddVendor.value,
                                            type: PageTypeEnums.Business.name);
                                if (generalResponseModel?.status?.success ==
                                    true) {
                                  Get.toNamed(routeVendorSuccess);
                                }
                              } else {
                                // vendorController.updateStep(
                                //     vendorController.currentStep.value + 1);
                                Get.toNamed(routeVendorSuccess);
                              }
                            } else {
                              vendorController.updateStep(
                                  vendorController.currentStep.value + 1);
                            }
                          } else {
                            vendorController.localVerificationModel.value
                                .pageId = vendorController.currentPageId!.value;
                            vendorController
                                .addUpdateVerificationDocumentsRequest(
                                    vendorController
                                        .localVerificationModel.value);
                          }
                        },
                        padding: EdgeInsets.symmetric(
                            vertical: 6.h, horizontal: 12.w),
                        textColor: AppColors.white,
                        isActive: true,
                        titleStyle: AppTextStyle.bodySmallBold
                            .copyWith(color: AppColors.white),
                        title: vendorController.checkForAddVendorState() ??
                            AppTexts.next),
                  ),
                )
              ]),
          body: SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: 10.h,
                ),
                CustomStepper(
                    totalSteps: 4,
                    currentStep: vendorController.currentStep.value),
                if (vendorController.currentStep.value == 1)
                  const Expanded(
                      child: BusinessDetails(
                    showAppBar: false,
                  ))
                else if (vendorController.currentStep.value == 2)
                  const Expanded(
                      child: AddVendorContactInfoScreen(
                    showAppBar: false,
                  ))
                else if (vendorController.currentStep.value == 3)
                  const Expanded(
                      child: UploadVendorImages(
                    showAppBar: false,
                  ))
                else if (vendorController.currentStep.value == 4)
                  const Expanded(
                      child: VendorVerifyDocument(
                    showAppBar: false,
                  ))
                else
                  const SizedBox()
              ],
            ),
          ));
    });
  }
}
