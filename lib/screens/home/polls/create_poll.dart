import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/news_feed_widgets/create_post_privacy_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class CreatePoll extends StatelessWidget {
  const CreatePoll({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(
            onLeadingTap: () {
              homeController.clearPollDataWhileGoingBack();
              Get.back();
            },
            showBackButton: true,
            centerTitle: false,
            title: AppTexts.createPoll,
            elevation: 5,
            actions: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 9.h),
                child: MainButton(
                    onTap: () async {
                      closeKeyBoard(context);
                      if (homeController.pollFormKey.currentState?.validate() ?? false) {
                        homeController.pollFormKey.currentState?.save();
                        if (homeController.checkPollOptionValidation() == true) {
                          homeController.createPostRequest(homeController.createPostModel.value);
                        }
                      }
                    },
                    padding: EdgeInsets.symmetric(vertical: 1.h, horizontal: 6.w),
                    textColor: AppColors.white,
                    isActive: true,
                    title: AppTexts.post),
              )
            ]),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: homeController.pollFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.pollTitle,
                    isRequired: true,
                    hintText: AppTexts.writeHere,
                    initialText: homeController.createPostModel.value.pollQuestion,
                    autoValidateMode: AutovalidateMode.onUserInteraction,
                    maxLength: 150,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      homeController.createPostModel.value.pollQuestion = value;
                      homeController.update();
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      homeController.createPostModel.value.pollQuestion = value;
                      homeController.update();
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          controller: homeController.pollExpireDate,
                          outerLabelText: AppTexts.expireDate,
                          isRequired: true,
                          readOnly: true,
                          hintText: "e.g 20 Dec 2023",
                          onTap: () {
                            homeController.openCalender(context);
                          },
                          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          suffixSvg: AppAssets.calender,
                          suffixOnTap: () {
                            homeController.openCalender(context);
                          },
                          validator: (value) {
                            return simpleValidator(value, null);
                          },
                          filled: false),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          controller: homeController.pollExpireTime,
                          outerLabelText: AppTexts.expireTime,
                          isRequired: true,
                          readOnly: true,
                          hintText: "e.g 9:30PM",
                          onTap: () {
                            homeController.openTimePicker(context);
                          },
                          contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {
                            homeController.update();
                          },
                          suffixSvg: AppAssets.clockSvg,
                          suffixOnTap: () {
                            homeController.openTimePicker(context);
                          },
                          validator: (value) {
                            return simpleValidator(value, null);
                          },
                          onChanged: (value) {
                            homeController.update();
                          },
                          filled: false),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.options,
                  style: AppTextStyle.bodySmallMedium,
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                ListView.builder(
                  itemCount: homeController.pollList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(bottom: 4.h),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: CommonTextFieldNewWithLabel(
                                outerLabelText: "",
                                controller: homeController.pollList[index].textEditingController,
                                isRequired: false,
                                showLabel: false,
                                autoValidateMode: AutovalidateMode.onUserInteraction,
                                maxLength: 30,
                                hintText: homeController.pollList[index].hintText,
                                contentPadding:
                                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                                onSaved: (value) {
                                  // jobModel.maxSalary = value;
                                },
                                validator: (value) {
                                  return simpleValidator(value, null);
                                },
                                onChanged: (value) {
                                  homeController.pollList[index].textEditingController?.text =
                                      value ?? "";
                                  homeController.update();
                                },
                                filled: false),
                          ),
                          WidgetSpacer(
                            width: 8.w,
                          ),
                          CommonIconButton(
                            fillColor: homeController.pollList.length == 2
                                ? AppColors.generalDisabled
                                : null,
                            svg: AppAssets.delete,
                            iconColor: homeController.pollList.length == 2
                                ? AppColors.generalOnDisabled
                                : null,
                            showBorder: false,
                            onTap: homeController.pollList.length == 2
                                ? () {}
                                : () {
                                    homeController.deletePollOption(index);
                                  },
                            padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 15.w),
                          ),
                        ],
                      ),
                    );
                  },
                ),
                if (homeController.pollList.length != 5)
                  SizedBox(
                    width: 180.w,
                    child: MainButtonWithIcon(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      title: AppTexts.addOptions,
                      textColor: AppColors.primary,
                      iconPath: AppAssets.addPrimary,
                      iconColor: AppColors.primary,
                      iconHeight: 16.h,
                      iconWidth: 16.h,
                      isBefore: true,
                      color: Colors.transparent,
                      onTap: () {
                        homeController.addNewPollOption();
                      },
                      isActive: true,
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                    ),
                  ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.privacy,
                  style: AppTextStyle.bodySmallMedium.copyWith(
                    fontSize: 14.sp,
                  ),
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                const CreatePostPrivacyWidget(),
                WidgetSpacer(
                  height: 30.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
