import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_content.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticianEndorse extends StatelessWidget {
  const PoliticianEndorse({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return GetBuilder<StatesController>(builder: (stateController) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
            showBackButton: true,
            title: AppTexts.endorse,
            scrollUnderElevation: 2.0,
            centerTitle: false,
            actions: [
              UnconstrainedBox(
                child: MainButton(
                  title: AppTexts.submit,
                  isActive: true,
                  height: 37.h,
                  titleStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.white),
                  textColor: AppColors.background,
                  onTap: () {
                    if (stateController.statesFormKey.currentState!.validate()) {
                      stateController.statesFormKey.currentState!.save();
                      Get.find<CommonApiController>().endorseRequest(
                          PageTypeEnums.Page.name,
                          stateController.localEndorsementModel!.endorseAbleModel!.id!,
                          Get.find<UserController>().userModel.value.id!,
                          stateController.localEndorsementModel!.message!,
                          pageTypeEnums: stateController.localEndorsementModel?.pageTypeEnums);
                    }
                  },
                ),
              ),
              WidgetSpacer(
                width: 16.w,
              )
            ],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Form(
                key: stateController.statesFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    PoliticianProfileContents(
                        profileImage:
                            stateController.localEndorsementModel!.endorseAbleModel?.profileImage ??
                                "",
                        partyName:
                            stateController.localEndorsementModel!.endorseAbleModel!.partyName!,
                        politicianName:
                            stateController.localEndorsementModel!.endorseAbleModel!.displayName!,
                        position: Get.find<PoliticianController>()
                                .currentPositionStatus
                                .value
                                .position
                                ?.positionName ??
                            "",
                        positionDate: Get.find<PoliticianController>()
                                    .currentPositionStatus
                                    .value
                                    .position !=
                                null
                            ? "${Get.find<PoliticianController>().currentPositionStatus.value.startYear!} – ${checkForIsContinue(Get.find<PoliticianController>().currentPositionStatus.value.endYear ?? DateTime.now().year.toString())}"
                            : ""),
                    WidgetSpacer(
                      height: 24.h,
                    ),
                    CommonTextFieldNewWithLabel(
                        outerLabelText: AppTexts.endorseMessage,
                        hintText: "",
                        // isRequired: true,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                        onSaved: (value) {
                          stateController.localEndorsementModel?.message = value;
                          stateController.update();
                        },
                        validator: (value) {
                          return simpleValidator(value, null);
                        },
                        onChanged: (value) {
                          stateController.localEndorsementModel?.message = value;
                          stateController.update();
                        },
                        maxLines: 6,
                        minLines: 4,
                        filled: false),
                    // WidgetSpacer( ///TODO commenting who is endorsing for the time being
                    //   height: 16.h,
                    // ),
                    // Text(
                    //   AppTexts.whoIsEndorsing,
                    //   style: AppTextStyle.bodySmallMedium,
                    // ),
                    // ListView.builder(
                    //   itemCount: whoIsEndorsing.length,
                    //   shrinkWrap: true,
                    //   padding: EdgeInsets.zero,
                    //   physics: const NeverScrollableScrollPhysics(),
                    //   itemBuilder: (context, index) {
                    //     return Column(
                    //       children: [
                    //         Container(
                    //           margin: EdgeInsets.only(top: 8.h),
                    //           child: CommonRadioTile(
                    //             isImageRequired: false,
                    //             selectedValue: homeController
                    //                     .selectedEndorseType.value.isNotEmpty
                    //                 ? homeController.selectedEndorseType.value
                    //                 : "",
                    //             radioButtonValue: whoIsEndorsing[index],
                    //             onPressed: () {
                    //               homeController.updateSelectEndorsingType(
                    //                   whoIsEndorsing[index]);
                    //               homeController
                    //                   .updateEndorseSelectedIndex(index);
                    //
                    //               log(homeController.selectedEndorseIndex
                    //                   .toString());
                    //             },
                    //           ),
                    //         ),
                    //         if (index != 0 &&
                    //             index ==
                    //                 homeController.selectedEndorseIndex.value)
                    //           if (homeController.selectedEndorseType.value ==
                    //                   "My Page" ||
                    //               homeController.selectedEndorseType.value ==
                    //                   "My Parties" ||
                    //               homeController.selectedEndorseType.value ==
                    //                   "My Organizations")
                    //             Container(
                    //               margin: EdgeInsets.only(top: 8.h),
                    //               padding: EdgeInsets.symmetric(
                    //                   vertical: 12.h, horizontal: 16.w),
                    //               decoration: BoxDecoration(
                    //                   borderRadius:
                    //                       BorderRadius.circular(kBorderRadius8),
                    //                   border: Border.all(
                    //                       color: AppColors.generalTertiary)),
                    //               child: ListView.builder(
                    //                 itemCount: whoIsEndorsingGroups.length,
                    //                 shrinkWrap: true,
                    //                 padding: EdgeInsets.zero,
                    //                 itemBuilder: (context, index) {
                    //                   return Container(
                    //                     margin: EdgeInsets.only(top: 8.h),
                    //                     child: Column(
                    //                       children: [
                    //                         CommonRadioTile(
                    //                           isImageRequired: true,
                    //                           selectedValue: homeController
                    //                                   .selectedEndorseGroup
                    //                                   .value
                    //                                   .isNotEmpty
                    //                               ? homeController
                    //                                   .selectedEndorseGroup
                    //                                   .value
                    //                               : "",
                    //                           radioButtonValue:
                    //                               whoIsEndorsingGroups[index],
                    //                           onPressed: () {
                    //                             homeController
                    //                                 .updateSelectEndorsingTypeGroup(
                    //                                     whoIsEndorsingGroups[
                    //                                         index]);
                    //                           },
                    //                         ),
                    //                         if (index !=
                    //                             whoIsEndorsingGroups.length - 1)
                    //                           WidgetSpacer(
                    //                             height: 12.h,
                    //                           ),
                    //                         index !=
                    //                                 whoIsEndorsingGroups
                    //                                         .length -
                    //                                     1
                    //                             ? const CommonDivider()
                    //                             : const SizedBox(),
                    //                       ],
                    //                     ),
                    //                   );
                    //                 },
                    //               ),
                    //             )
                    //       ],
                    //     );
                    //   },
                    // ),
                    WidgetSpacer(
                      height: Platform.isIOS ? 40.h : 16.h,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      });
    });
  }
}
