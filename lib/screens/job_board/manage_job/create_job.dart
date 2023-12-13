import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class CreateJob extends StatelessWidget {
  const CreateJob({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(onLeadingTap: () {
          jobController.clearJobCreationData();
          Get.back();
        }),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: jobController.createJobFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTexts.postJob,
                  style: AppTextStyle.headingsH5,
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.jobTitle,
                    isRequired: true,
                    hintText: AppTexts.titleHintText,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      jobController.localCreateJob.value.jobTitle = value;
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {},
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.category,
                  isRequired: true,
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  hintText: Text(
                    AppTexts.egMarketing,
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: Get.find<AppConfigController>().jobCategoryType.keys.map((key) {
                    return DropdownMenuItem<String>(
                      value:
                          Get.find<AppConfigController>().jobCategoryType[key].toString(),
                      child: Text(
                        // Get.find<AppConfigController>().jobCategoryType[key]!,
                        key.replaceAll("_", " ").toString().capitalize ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.bodyNormalRegular,
                      ),
                    );
                  }).toList(),
                  onChanged: (dynamic value) {
                    log("--> key $value");
                    jobController.localCreateJob.value.category = value;
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.jobType,
                  hintText: Text(
                    AppTexts.fullTime,
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  isRequired: true,
                  items: Get.find<AppConfigController>().jobTypes.keys.map((key) {
                    return DropdownMenuItem<String>(
                      value: Get.find<AppConfigController>().jobTypes[key].toString(),
                      child: Text(
                        key,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.bodyNormalRegular,
                      ),
                    );
                  }).toList(),
                  onChanged: (dynamic value) {
                    jobController.localCreateJob.value.jobType = value;
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.salaryType,
                  hintText: Text(
                    AppTexts.perYear,
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  isRequired: true,
                  items: Get.find<AppConfigController>().jobSalaryType.keys.map((key) {
                    return DropdownMenuItem<String>(
                      value:
                          Get.find<AppConfigController>().jobSalaryType[key].toString(),
                      child: Text(
                        key.replaceAll("_", " ").toString().capitalize ?? "",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.bodyNormalRegular,
                      ),
                    );
                  }).toList(),
                  onChanged: (dynamic value) {
                    log("key ${value.toLowerCase()}");
                    jobController.localCreateJob.value.salaryType = value;
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  children: [
                    Text(
                      AppTexts.salary,
                      style: AppTextStyle.bodySmallMedium,
                    ),
                    Text(
                      "*",
                      style: AppTextStyle.bodySmallMedium
                          .copyWith(color: AppColors.statesError500),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          outerLabelText: "",
                          isRequired: false,
                          hintText: AppTexts.min,
                          showLabel: false,
                          inputType: TextInputType.number,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {
                            jobController.localCreateJob.value.minSalary = value;
                          },
                          validator: (value) {
                            return simpleValidator(value, null);
                          },
                          onChanged: (value) {},
                          filled: false),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    Expanded(
                      child: CommonTextFieldNewWithLabel(
                          outerLabelText: AppTexts.city,
                          isRequired: false,
                          hintText: AppTexts.max,
                          showLabel: false,
                          inputType: TextInputType.number,
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {
                            jobController.localCreateJob.value.maxSalary = value;
                          },
                          validator: (value) {
                            return simpleValidator(value, null);
                          },
                          onChanged: (value) {},
                          filled: false),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    controller: jobController.jobExpiryAt,
                    outerLabelText: AppTexts.expiresAt,
                    isRequired: true,
                    readOnly: true,
                    onTap: () {
                      jobController.openCalender(context);
                    },
                    hintText: AppTexts.dateHintText,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      jobController.localCreateJob.value.expiresAt =
                          jobController.dateForApi;
                    },
                    suffixSvg: AppAssets.calender,
                    suffixOnTap: () {
                      jobController.openCalender(context);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {},
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.state,
                  hintText: Text(
                    AppTexts.egArizona,
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  validator: (value) {
                    return simpleValidator(value != null ? value.state : "", null);
                  },
                  isRequired: true,
                  items: Get.find<AppConfigController>()
                      .states
                      .map((GlobalStateModel item) => DropdownMenuItem<GlobalStateModel>(
                            value: item,
                            child: Text(
                              item.state!,
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  onChanged: (dynamic value) {
                    jobController.localCreateJob.value.states = value.id.toString();
                    jobController.update();
                    jobController.updateCityList(Get.find<AppConfigController>()
                        .getCityListFromStateId(value.state.toString()));
                    return null;
                    // for (int i = 0;
                    //     i < Get.find<AppConfigController>().states.length;
                    //     i++) {
                    //   if (Get.find<AppConfigController>().states[i].state ==
                    //       value.state.toString()) {
                    //     if (Get.find<AppConfigController>().states[i].stateCities !=
                    //             null &&
                    //         Get.find<AppConfigController>()
                    //             .states[i]
                    //             .stateCities!
                    //             .isNotEmpty) {
                    //       jobController.updateCityList(
                    //           Get.find<AppConfigController>().states[i].stateCities!);
                    //       // jobController.cityList =
                    //       //     Get.find<AppConfigController>().states[i].stateCities!;
                    //       // jobController.update();
                    //     } else {
                    //       log("hereee12");
                    //       jobController.updateCityList([]);
                    //       // jobController.cityList = [];
                    //       // jobController.update();
                    //     }
                    //   }
                    // }
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.city,
                  hintText: Text(
                    AppTexts.cityHintText,
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  validator: (value) {
                    return simpleValidator(value != null ? value.name : "", null);
                  },
                  isRequired: true,
                  items: jobController.cityList
                      .map((GlobalCityModel i) => DropdownMenuItem<GlobalCityModel>(
                            value: i,
                            child: Text(
                              i.name!,
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  onChanged: (dynamic value) {
                    log(value.id.toString());
                    jobController.localCreateJob.value.city = value.id.toString();
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.email,
                    isRequired: true,
                    hintText: AppTexts.emailHintText,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      jobController.localCreateJob.value.email = value;
                    },
                    validator: (value) {
                      return emailValidator(value, null);
                    },
                    onChanged: (value) {},
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.jobDescription,
                    isRequired: false,
                    hintText: AppTexts.writeHere,
                    maxLines: 4,
                    minLines: 4,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      jobController.localCreateJob.value.jobDescription = value;
                    },
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {},
                    filled: false),
                WidgetSpacer(
                  height: 24.h,
                ),
                SizedBox(
                  width: double.infinity,
                  child: MainButton(
                    title: AppTexts.post,
                    isActive: true,
                    textColor: AppColors.white,
                    onTap: () async {
                      if (jobController.createJobFormKey.currentState!.validate()) {
                        jobController.createJobFormKey.currentState!.save();
                        await jobController
                            .createJobRequest(jobController.localCreateJob.value);
                      }
                      // Get.toNamed(routePostSuccess);
                    },
                  ),
                ),
                WidgetSpacer(
                  height: Platform.isIOS ? 42.h : 24.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
