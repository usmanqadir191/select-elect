import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_stepper.dart';
import 'package:select_elect/screens/organization/organization_detail.dart';
import 'package:select_elect/screens/party/add_party/add_contact_info.dart';
import 'package:select_elect/screens/party/add_party/add_manifesto.dart';
import 'package:select_elect/screens/party/add_party/add_party_details.dart';
import 'package:select_elect/screens/party/add_party/party_verify_document.dart';
import 'package:select_elect/screens/party/add_party/upload_party_image.dart';

class AddNewParty extends StatelessWidget {
  final bool? isParty;

  const AddNewParty({super.key, this.isParty = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              onLeadingTap: () {
                if (partyController.currentStep.value == 1 ||
                    partyController.currentStep.value == 3) {
                  if (partyController.currentStep.value == 1) {
                    Get.back();
                  } else {
                    Get.back();
                    Get.back();
                  }
                  partyController.updateStep(1);
                } else {
                  partyController
                      .updateStep(partyController.currentStep.value - 1);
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
                          if (partyController
                                      .checkForAddPoliticianButtonState() ==
                                  AppTexts.next ||
                              partyController
                                      .checkForAddPoliticianButtonState() ==
                                  AppTexts.skip) {
                            if (partyController.currentStep.value == 1) {
                              if (isParty ?? false) {
                                if (partyController
                                    .validatePartyDetailsForm()) {
                                  partyController.updateStep(
                                      partyController.currentStep.value + 1);
                                }
                              } else {
                                if (partyController
                                    .validatePartyDetailsForm()) {
                                  partyController.updateStep(
                                      partyController.currentStep.value + 1);
                                }
                              }
                            } else if (partyController.currentStep.value == 2) {
                              if (isParty ?? false) {
                                if (partyController
                                    .validatePartyContactInfoForm()) {
                                  if (kDebugMode) {
                                    print(
                                        " emails of party => ${partyController.localAddParty.value.partyContactInfo?.emails}");
                                    print(
                                        "phones of party => ${partyController.localAddParty.value.partyContactInfo?.phone}");
                                  }

                                  partyController.createPartyRequest(
                                      partyController.localAddParty.value);
                                }
                              } else {
                                if (partyController
                                    .validatePartyContactInfoForm()) {
                                  if (kDebugMode) {
                                    print(
                                        " emails of party => ${partyController.localAddParty.value.partyContactInfo?.emails}");
                                  }
                                  if (kDebugMode) {
                                    print(
                                        "phones of party => ${partyController.localAddParty.value.partyContactInfo?.phone}");
                                  }
                                  partyController.createOrganizationRequest(
                                      partyController.localAddParty.value);
                                }
                              }
                            } else if (partyController.currentStep.value == 4) {
                              if (partyController
                                          .localAddParty.value.profilePhoto !=
                                      null ||
                                  partyController
                                          .localAddParty.value.coverPhoto !=
                                      null) {
                                if (isParty ?? false) {
                                  GeneralResponseModel? generalResponseModel =
                                      await partyController
                                          .uploadProfileAndBannerImagesRequest(
                                              partyController
                                                  .localAddParty.value,
                                              type: PageTypeEnums
                                                  .Political_Party.name
                                                  .replaceAll("_", " "));
                                  if (generalResponseModel?.status?.success ==
                                      true) {
                                    partyController.updateStep(
                                        partyController.currentStep.value + 1);
                                  }
                                } else {
                                  ///TODO of documents upload for organization
                                }
                              } else {
                                partyController.updateStep(
                                    partyController.currentStep.value + 1);
                              }
                            } else if (partyController.currentStep.value == 3) {
                              if (isParty ?? false) {
                                partyController.updateStep(
                                    partyController.currentStep.value + 1);
                              } else {
                                if (partyController
                                            .localAddParty.value.profilePhoto !=
                                        null ||
                                    partyController
                                            .localAddParty.value.coverPhoto !=
                                        null) {
                                  GeneralResponseModel? generalResponseModel =
                                      await partyController
                                          .uploadProfileAndBannerImagesRequest(
                                              partyController
                                                  .localAddParty.value,
                                              type: PageTypeEnums
                                                  .Organization.name);
                                  if (generalResponseModel?.status?.success ==
                                      true) {
                                    partyController.updateStep(
                                        partyController.currentStep.value + 1);
                                  }
                                } else {
                                  partyController.updateStep(
                                      partyController.currentStep.value + 1);
                                }
                              }
                            } else {
                              partyController.updateStep(
                                  partyController.currentStep.value + 1);
                            }
                          } else {
                            if (partyController.localVerificationModel.value
                                    .documentValue !=
                                null) {
                              partyController.localVerificationModel.value
                                  .pageId = partyController.currentPageId.value;
                              partyController
                                  .addUpdateVerificationDocumentsRequest(
                                      partyController
                                          .localVerificationModel.value);
                            } else {
                              Get.toNamed(routeAddPartySubmit);
                            }
                          }
                        },
                        padding: EdgeInsets.symmetric(
                            vertical: 6.h, horizontal: 12.w),
                        textColor: AppColors.white,
                        isActive: true,
                        titleStyle: AppTextStyle.bodySmallBold
                            .copyWith(color: AppColors.white),
                        title: partyController
                                .checkForAddPoliticianButtonState() ??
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
                    totalSteps: partyController.isParty.isTrue ? 5 : 4,
                    currentStep: partyController.currentStep.value),
                if (partyController.isParty.isTrue)
                  if (partyController.currentStep.value == 1)
                    const Expanded(
                        child: AddPartyDetailScreen(
                      showAppBar: false,
                    ))
                  else if (partyController.currentStep.value == 2)
                    const Expanded(
                        child: AddContactInfoScreen(
                      showAppBar: false,
                    ))
                  else if (partyController.currentStep.value == 3)
                    const Expanded(
                        child: AddPartyManifesto(
                      showAppBar: false,
                    ))
                  else if (partyController.currentStep.value == 4)
                    const Expanded(
                        child: UploadPartyImages(
                      showAppBar: false,
                    ))
                  else if (partyController.currentStep.value == 5)
                    const Expanded(
                        child: PartyVerifyDocument(
                      showAppBar: false,
                    ))
                  else
                    const SizedBox()
                else if (partyController.currentStep.value == 1)
                  const Expanded(
                      child: OrganizationDetailPage(
                    showAppBar: false,
                  ))
                else if (partyController.currentStep.value == 2)
                  const Expanded(
                      child: AddContactInfoScreen(
                    showAppBar: false,
                  ))
                else if (partyController.currentStep.value == 3)
                  const Expanded(
                      child: UploadPartyImages(
                    showAppBar: false,
                  ))
                else if (partyController.currentStep.value == 4)
                  const Expanded(
                      child: PartyVerifyDocument(
                    showAppBar: false,
                  ))
              ],
            ),
          ));
    });
  }
}
