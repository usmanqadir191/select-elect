import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/business/add_business/business_details.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_stepper.dart';
import 'package:select_elect/screens/business/add_business/contact_info.dart';
import 'package:select_elect/screens/business/add_business/upload_vendor_image.dart';
import 'package:select_elect/screens/events/manage_events/add_event/event_basic_info.dart';
import 'package:select_elect/screens/events/manage_events/add_event/event_cover.dart';
import 'package:select_elect/screens/events/manage_events/add_event/event_schedule.dart';

class AddNewEvent extends StatelessWidget {
  const AddNewEvent({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventController>(builder: (eventController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              onLeadingTap: () {
                if (eventController.currentStep.value == 1 ||
                    eventController.currentStep.value == 3 ||
                    eventController.currentStep.value == 4) {
                  // if (eventController.currentStep.value == 3 || eventController.currentStep.value == 4) {
                  //   Get.back();
                  //   Get.back();
                  // } else {
                  //   Get.back();
                  // }
                  eventController.updateStep(1);
                } else {
                  eventController.updateStep(eventController.currentStep.value - 1);
                }
              },
              showBackButton: true,
              centerTitle: false,
              actions: [
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: MainButton(
                        onTap: () async {
                          if (eventController.checkForAddNewEvent() == AppTexts.next) {
                            if (eventController.currentStep.value == 1 ||
                                eventController.currentStep.value == 2) {
                              if (eventController.currentStep.value == 1) {
                                if (eventController.validateEventDetailsForm()) {
                                  eventController
                                      .updateStep(eventController.currentStep.value + 1);
                                }
                              } else {
                                log("here");
                                eventController
                                    .updateStep(eventController.currentStep.value + 1);
                                // if (eventController.validateVendorContactInfoForm()) {
                                //   if (eventController.validateVendorContactInfoForm()) {
                                //     eventController.createVendorRequest(
                                //         eventController.localAddVendor.value);
                                //   }
                                // }
                              }
                            } else if (eventController.currentStep.value == 3) {
                              log("here1");
                              eventController
                                  .updateStep(eventController.currentStep.value + 1);
                              // if (
                              //     vendorController.localAddVendor.value.coverPhoto !=
                              //         null) {
                              //   GeneralResponseModel? generalResponseModel =
                              //       await vendorController
                              //           .uploadProfileAndBannerImagesRequest(
                              //               vendorController.localAddVendor.value,
                              //               type: PageTypeEnums.Business.name);
                              //   if (generalResponseModel?.status?.success == true) {
                              //     vendorController
                              //         .updateStep(vendorController.currentStep.value + 1);
                              //   }
                              // } else {
                              //   vendorController
                              //       .updateStep(vendorController.currentStep.value + 1);
                              // }
                            }
                          } else {
                            log("submit");
                            Get.toNamed(routeEventAddedSuccess);

                            // vendorController.localVerificationModel.value.pageId =
                            //     vendorController.currentPageId!.value;
                            // vendorController.addUpdateVerificationDocumentsRequest(
                            //     vendorController.localVerificationModel.value);
                          }
                        },
                        padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
                        textColor: AppColors.white,
                        isActive: true,
                        titleStyle:
                            AppTextStyle.bodySmallBold.copyWith(color: AppColors.white),
                        title: eventController.checkForAddNewEvent() ?? AppTexts.next),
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
                    totalSteps: 3, currentStep: eventController.currentStep.value),
                if (eventController.currentStep.value == 1)
                  Expanded(
                      child: EventBasicInfo(
                    showAppBar: false,
                  ))
                else if (eventController.currentStep.value == 2)
                  Expanded(
                      child: EventSchedule(
                    showAppBar: false,
                  ))
                else if (eventController.currentStep.value == 3)
                  Expanded(
                      child: EventCoverPhoto(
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
