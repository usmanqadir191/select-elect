import 'dart:developer';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/model/local/JobMd/create_job_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class CreateJob extends StatelessWidget {
  CreateJob({super.key});

  GlobalKey<FormState> formKey = GlobalKey();
  CreateJobModel jobModel = CreateJobModel();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Scaffold(
        backgroundColor: AppColors.white,
        appBar: customAppBar(),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: formKey,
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
                    hintText: "Title",
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      jobModel.jobTitle = value;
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
                        key,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.bodyNormalRegular,
                      ),
                    );
                  }).toList(),
                  onChanged: (dynamic value) {
                    log("--> key $value");
                    jobModel.category = value;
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
                    jobModel.jobType = value;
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
                        key,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyle.bodyNormalRegular,
                      ),
                    );
                  }).toList(),
                  onChanged: (dynamic value) {
                    log("key ${value.toLowerCase()}");
                    jobModel.salaryType = value;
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
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {
                            jobModel.minSalary = value;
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
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                          onSaved: (value) {
                            jobModel.maxSalary = value;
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
                    hintText: "e.g 20 Dec 2023",
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      jobModel.expiresAt = jobController.dateForApi;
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
                // CommonDropdownFormField(
                //   dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                //   label: AppTexts.expiresAt,
                //   hintText: Text(
                //     AppTexts.egData,
                //     style: AppTextStyle.bodyNormalRegular
                //         .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                //   ),
                //   isRequired: true,
                //   validator: (value) {
                //     return simpleValidator(value, null);
                //   },
                //   items: stats
                //       .map((String item) => DropdownMenuItem<String>(
                //             value: item,
                //             child: Text(
                //               item,
                //               style: AppTextStyle.bodyNormalRegular,
                //               // overflow: TextOverflow.ellipsis,
                //             ),
                //           ))
                //       .toList(),
                //   onChanged: (dynamic value) {
                //     jobModel.expiresAt = value;
                //   },
                // ),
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
                    //return simpleValidator(value, null);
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
                    for (int i = 0;
                        i < Get.find<AppConfigController>().states.length;
                        i++) {
                      if (Get.find<AppConfigController>().states[i].state ==
                          value.state.toString()) {
                        log(value.state.toString());
                        log(Get.find<AppConfigController>()
                            .states[i]
                            .stateCities
                            .toString());
                        jobController.cityList =
                            Get.find<AppConfigController>().states[i].stateCities ?? [];
                        jobController.cityList.addAll(
                            Get.find<AppConfigController>().states[i].stateCities ?? []);
                        jobController.update();
                        log(jobController.cityList.toString());
                      }
                    }
                    jobModel.states = value.id.toString();
                    jobController.update();
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.city,
                  hintText: Text(
                    AppTexts.egArizona,
                    style: AppTextStyle.bodyNormalRegular
                        .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  validator: (value) {
                    //return simpleValidator(value, null);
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
                    jobModel.city = "1";
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.email,
                    isRequired: true,
                    hintText: "e.g johndoe@gmail.com",
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      jobModel.email = value;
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
                      jobModel.jobDescription = value;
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
                      if (formKey.currentState!.validate()) {
                        formKey.currentState!.save();
                        await jobController.createJobRequest(
                          jobModel,
                          Get.find<PoliticianController>()
                                  .myProfileDetails
                                  ?.page
                                  ?.user
                                  ?.id
                                  .toString() ??
                              "",
                        );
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
