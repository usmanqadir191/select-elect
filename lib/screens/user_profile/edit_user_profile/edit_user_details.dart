import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class EditUserDetail extends StatelessWidget {
  const EditUserDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(),
      body: GetBuilder<UserController>(builder: (userController) {
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Form(
            key: userController.userDetailsKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.editDetails,
                  style: AppTextStyle.headingsH4.copyWith(fontSize: 32.sp),
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.firstName,
                    hintText: "",
                    initialText: userController.userLocalModel.value.firstName,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      userController.userLocalModel.value.firstName = value;
                      userController.update();
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      userController.userLocalModel.value.firstName = value;
                      userController.update();
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.lastName,
                    hintText: "",
                    initialText: userController.userLocalModel.value.lastName,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      userController.userLocalModel.value.lastName = value;
                      userController.update();
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      userController.userLocalModel.value.lastName = value;
                      userController.update();
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                GestureDetector(
                  onTap: () {
                    userController.openCalender(context);
                  },
                  child: CommonTextFieldNewWithLabel(
                      controller: userController.dobController,
                      outerLabelText: AppTexts.dateOfBirth,
                      hintText: "",
                      enabled: false,
                      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        userController.userLocalModel.value.dob = value;
                        userController.update();
                      },
                      suffixSvg: AppAssets.calender,
                      validator: (value) {
                        ///TODO fo edit user DOB
                        return null;
                        // return simpleValidator(value, null);
                      },
                      onChanged: (value) {
                        userController.userLocalModel.value.dob = value;
                        userController.update();
                      },
                      filled: false),
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.address,
                    hintText: "",
                    controller: userController.userLocalModel.value.addressController,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      userController.userLocalModel.value.address = value;
                      userController.update();
                    },
                    suffixSvg: AppAssets.marker,
                    suffixOnTap: () async {
                      userController.userLocalModel.value.address = await getCurrentPosition();
                      userController.userLocalModel.value.addressController = TextEditingController(
                          text: userController.userLocalModel.value.address ?? "");
                      userController.update();
                    },
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {
                      userController.userLocalModel.value.address = value;
                      userController.update();
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  label: AppTexts.partyAffiliation,
                  //padding: EdgeInsets.only(top: 12.h),
                  items: Get.find<AppConfigController>()
                      .partyAffiliations
                      .map((GlobalPartyLevelModel item) => DropdownMenuItem<GlobalPartyLevelModel>(
                            value: item,
                            child: Text(
                              item.name ?? "",
                              style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  value: userController.userLocalModel.value.partyAffiliation,
                  onChanged: (dynamic value) {
                    userController.userLocalModel.value.partyAffiliation = value;
                    userController.update();
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                PhoneFieldWidgets.phoneFieldLabel(labelText: AppTexts.gender),
                WidgetSpacer(
                  height: 8.h,
                ),
                CommonRadioTile(
                    selectedValue: userController.userLocalModel.value.gender ?? "",
                    radioButtonValue: AppTexts.male,
                    isImageRequired: false,
                    onPressed: () {
                      userController.userLocalModel.value.gender = AppTexts.male;
                      userController.update();
                    }),
                WidgetSpacer(
                  height: 12.h,
                ),
                CommonRadioTile(
                    selectedValue: userController.userLocalModel.value.gender ?? "",
                    radioButtonValue: AppTexts.female,
                    isImageRequired: false,
                    onPressed: () {
                      userController.userLocalModel.value.gender = AppTexts.female;
                      userController.update();
                    }),
                WidgetSpacer(
                  height: 12.h,
                ),
                CommonRadioTile(
                    selectedValue: userController.userLocalModel.value.gender ?? "",
                    radioButtonValue: AppTexts.other,
                    isImageRequired: false,
                    onPressed: () {
                      userController.userLocalModel.value.gender = AppTexts.other;
                      userController.update();
                    }),
                WidgetSpacer(
                  height: 24.h,
                ),
                SizedBox(
                  width: double.infinity,
                  child: MainButton(
                    title: AppTexts.update,
                    isActive: true,
                    titleStyle: AppTextStyle.bodyNormalBold
                        .copyWith(fontSize: 16.sp, color: AppColors.background),
                    onTap: () {
                      closeKeyBoard(context);
                      userController.userDetailsKey.currentState!.save();
                      userController.updateUserVoterProfile(userController.userLocalModel.value);
                    },
                  ),
                ),
                WidgetSpacer(
                  height: Platform.isIOS ? 42.h : 24.h,
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
